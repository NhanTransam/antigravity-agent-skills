#!/usr/bin/env node
/**
 * Lightweight local codebase dependency graph builder (inspired by Graphify).
 * Scans JS/TS/JSX/TSX/Vue/Svelte files + SQL/Prisma schemas and outputs
 * codebase-graph.json + CODEBASE_MAP.md in the target directory.
 */
import fs from "node:fs";
import path from "node:path";

const rootDir = path.resolve(process.argv[2] || ".");
const IGNORE_DIRS = new Set([
  "node_modules", ".next", ".git", "dist", "build", ".turbo", ".vercel", "coverage", ".cache"
]);
const CODE_EXTS = new Set([".ts", ".tsx", ".js", ".jsx", ".mjs", ".cjs", ".vue", ".svelte"]);
const SCHEMA_EXTS = new Set([".sql", ".prisma"]);

const files = [];
function walk(dir) {
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    if (IGNORE_DIRS.has(entry.name)) continue;
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) walk(full);
    else files.push(full);
  }
}

walk(rootDir);

const rel = (p) => path.relative(rootDir, p).split(path.sep).join("/");
const codeFiles = files.filter((f) => CODE_EXTS.has(path.extname(f)));
const schemaFiles = files.filter((f) => SCHEMA_EXTS.has(path.extname(f)));

const nodes = new Map();
const edges = [];
const inboundCount = new Map();

const importRe = /(?:import\s+[\s\S]*?from\s+|export\s+[\s\S]*?from\s+|require\s*\(\s*)["']([^"']+)["']/g;
const fetchApiRe = /fetch\(\s*[`"'](\/api\/[^`"']+)[`"']/g;

function resolveLocal(fromFile, spec) {
  if (!spec.startsWith(".") && !spec.startsWith("@/")) return null;
  const base = spec.startsWith("@/")
    ? path.join(rootDir, fs.existsSync(path.join(rootDir, "src")) ? "src" : "", spec.slice(2))
    : path.resolve(path.dirname(fromFile), spec);

  const candidates = [
    base,
    ...Array.from(CODE_EXTS, (e) => base + e),
    ...Array.from(CODE_EXTS, (e) => path.join(base, "index" + e)),
  ];
  for (const c of candidates) {
    if (fs.existsSync(c) && fs.statSync(c).isFile()) return rel(c);
  }
  return null;
}

for (const f of codeFiles) {
  const r = rel(f);
  const content = fs.readFileSync(f, "utf8");
  const isClient = /^["']use client["']/m.test(content);
  const isRoute = /(^|\/)(page|layout|route)\.(t|j)sx?$/.test(r);
  nodes.set(r, { id: r, type: isRoute ? "route" : "module", isClient, lines: content.split("\n").length });
  if (!inboundCount.has(r)) inboundCount.set(r, 0);

  for (const m of content.matchAll(importRe)) {
    const target = resolveLocal(f, m[1]);
    if (target) {
      edges.push({ from: r, to: target, kind: "import", tag: "EXTRACTED" });
      inboundCount.set(target, (inboundCount.get(target) || 0) + 1);
    }
  }
  for (const m of content.matchAll(fetchApiRe)) {
    edges.push({ from: r, to: m[1], kind: "api-call", tag: "INFERRED" });
  }
}

for (const f of schemaFiles) {
  const r = rel(f);
  nodes.set(r, { id: r, type: "schema", lines: fs.readFileSync(f, "utf8").split("\n").length });
}

const hubs = [...inboundCount.entries()]
  .filter(([, count]) => count > 0)
  .sort((a, b) => b[1] - a[1])
  .slice(0, 15);

const routes = [...nodes.values()].filter((n) => n.type === "route").map((n) => n.id).sort();
const graph = {
  generatedAt: new Date().toISOString(),
  summary: { totalNodes: nodes.size, totalEdges: edges.length, routes: routes.length, schemas: schemaFiles.length },
  hubs: hubs.map(([file, dependents]) => ({ file, dependents })),
  routes,
  schemas: schemaFiles.map(rel),
  nodes: [...nodes.values()],
  edges,
};

fs.writeFileSync(path.join(rootDir, "codebase-graph.json"), JSON.stringify(graph, null, 2));

const md = [
  "# Codebase Architecture Map",
  "",
  `- **Modules & Schemas:** ${nodes.size}`,
  `- **Dependency Edges:** ${edges.length}`,
  `- **Routes / Layouts:** ${routes.length}`,
  `- **Schema Files:** ${schemaFiles.length}`,
  "",
  "## High-Impact Hub Modules (Most Imported)",
  ...(hubs.length ? hubs.map(([f, c]) => `- \`${f}\` — ${c} dependents \`[EXTRACTED]\``) : ["- (none detected)"]),
  "",
  "## Routes & Entrypoints",
  ...(routes.length ? routes.map((r) => `- \`${r}\``) : ["- (none detected)"]),
  "",
  "## Database / Schema Files",
  ...(schemaFiles.length ? schemaFiles.map((s) => `- \`${rel(s)}\``) : ["- (none detected)"]),
  "",
].join("\n");

fs.writeFileSync(path.join(rootDir, "CODEBASE_MAP.md"), md);
console.log(`Generated codebase-graph.json and CODEBASE_MAP.md (${nodes.size} nodes, ${edges.length} edges).`);
