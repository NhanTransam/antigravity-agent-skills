"""
Headless Blender script: cleans transforms/orphans, exports glTF 2.0 (.glb),
and optionally renders a 3/4 verification preview PNG.

Usage:
  blender --background input.blend --python export_clean_glb.py -- output.glb [preview.png]
"""
import sys
import bpy


def parse_args():
    argv = sys.argv
    if "--" not in argv:
        raise SystemExit("Usage: blender -b file.blend -P export_clean_glb.py -- out.glb [preview.png]")
    args = argv[argv.index("--") + 1 :]
    out_glb = args[0]
    preview_png = args[1] if len(args) > 1 else None
    return out_glb, preview_png


def clean_scene():
    bpy.ops.object.select_all(action="DESELECT")
    for obj in bpy.data.objects:
        if obj.type == "MESH":
            obj.select_set(True)
            bpy.context.view_layer.objects.active = obj
            bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
            obj.select_set(False)
    bpy.ops.outliner.orphans_purge(do_local_ids=True, do_linked_ids=True, do_recursive=True)


def export_glb(filepath):
    bpy.ops.export_scene.gltf(
        filepath=filepath,
        export_format="GLB",
        export_yup=True,
        export_apply=True,
        export_texcoords=True,
        export_normals=True,
        export_materials="EXPORT",
        export_draco_mesh_compression_enable=False,
    )
    print(f"[OK] Exported clean GLB: {filepath}")


def render_preview(filepath):
    scene = bpy.context.scene
    scene.render.engine = "BLENDER_EEVEE_NEXT" if "BLENDER_EEVEE_NEXT" in dir(bpy.types) else "BLENDER_EEVEE"
    scene.render.resolution_x = 1024
    scene.render.resolution_y = 1024
    scene.render.filepath = filepath
    if not scene.camera:
        cam_data = bpy.data.cameras.new("PreviewCam")
        cam_obj = bpy.data.objects.new("PreviewCam", cam_data)
        scene.collection.objects.link(cam_obj)
        cam_obj.location = (3.0, -3.0, 2.2)
        cam_obj.rotation_euler = (1.1, 0.0, 0.785)
        scene.camera = cam_obj
    bpy.ops.render.render(write_still=True)
    print(f"[OK] Rendered preview: {filepath}")


if __name__ == "__main__":
    glb_path, png_path = parse_args()
    clean_scene()
    export_glb(glb_path)
    if png_path:
        render_preview(png_path)
