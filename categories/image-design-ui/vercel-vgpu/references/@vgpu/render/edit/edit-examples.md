# @vgpu/render/edit — Examples

Representative usage patterns for the API summarized in `edit.docs.md` (same directory). All imports are from `@vgpu/render/edit`.

## Create, select, edit, bake

```ts
import { EditableMesh, extrude, inset } from "@vgpu/render/edit";

const mesh = EditableMesh.fromArrays({
  positions: new Float32Array([0, 0, 0, 1, 0, 0, 0, 1, 0]),
  indices: new Uint32Array([0, 1, 2]), // optional; defaults to sequential
});
const faceCount: number = mesh.faceCount;
const boundsMin = mesh.bounds.min;

// Inset, then extrude the returned inset faces for a raised panel.
const insetResult = inset(mesh, mesh.faces.all(), { thickness: 0.2, depth: 0.05 });
const raised = extrude(insetResult.mesh, insetResult.insetFaces, { distance: 0.2 });

// const renderMesh = raised.mesh.toRenderMesh({ device });
```

## Convert a render mesh, keeping diagnostics

```ts
import { toEditable, toEditableWithDiagnostics } from "@vgpu/render/edit";

const renderMeshLike = {
  vertexBuffer: {},
  vertexCount: 3,
  attributes: { stride: 12, position: { offset: 0, format: "float32x3" as const } },
  bbox: { min: new Float32Array([0, 0, 0]), max: new Float32Array([1, 1, 1]) },
} as unknown as Parameters<typeof toEditable>[0];

const { mesh, warnings } = toEditableWithDiagnostics(renderMeshLike, { creaseAngle: Math.PI / 4 });
const warningCodes = warnings.map((warning) => warning.code);
const editable = toEditable(renderMeshLike);
```

## Selections and views

```ts
import { EditableMesh, type ElementSelection, type ScoredSelection } from "@vgpu/render/edit";

const mesh = EditableMesh.fromArrays({
  positions: new Float32Array([0, 0, 0, 2, 0, 0, 0, 1, 0]),
});

const oneFace: ElementSelection = mesh.faces.byIndex([0]);
const longEdges = mesh.edges.where((edge) => edge.length > 0.5);
const sharpEdges = mesh.edges.where((edge) => edge.isSharp); // or mesh.hardEdges
const boundaryVertices = mesh.vertices.where((vertex) => vertex.isBoundary);
const upwardFaces = mesh.faces.where((face) => face.normal[2] > 0);

const scored: ScoredSelection = mesh.edges.scoreBy((edge) => edge.length);
const longestEdge = scored.top();
```

## Ordered boundary loops (bridge / fillHole / gridFill)


```ts
import { EditableMesh, bridge, fillHole, gridFill, type ElementSelection } from "@vgpu/render/edit";

const twoTriangles = EditableMesh.fromArrays({
  positions: new Float32Array([0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 1, 0, 1, 0, 1, 1]),
  indices: new Uint32Array([0, 1, 2, 3, 4, 5]),
});
const twoLoops: ElementSelection = { domain: "edge", indices: [0, 1, 2, 3, 4, 5], count: 6, ordered: true };
const bridged = bridge(twoTriangles, twoLoops, { twist: 0 });

const triangle = EditableMesh.fromArrays({
  positions: new Float32Array([0, 0, 0, 1, 0, 0, 0, 1, 0]),
});
const boundary: ElementSelection = { domain: "edge", indices: [0, 1, 2], count: 3, ordered: true };
const filled = fillHole(triangle, boundary);
const gridFilled = gridFill(triangle, boundary, { spanMode: "auto" });
```

## Other operators

```ts
import {
  EditableMesh, bevel, subdivideEdges, subdivideFaces, loopCut,
  dissolveVertices, dissolveEdges, dissolveFaces,
  mergeByDistance, healManifold, recomputeNormals,
} from "@vgpu/render/edit";

const mesh = EditableMesh.fromArrays({
  positions: new Float32Array([0, 0, 0, 1, 0, 0, 0, 1, 0]),
});

const beveled = bevel(mesh, mesh.edges.byIndex([0]), { offset: 0.05 });
const edgeSplit = subdivideEdges(mesh, mesh.edges.byIndex([0]), { cuts: 2 });
const faceSplit = subdivideFaces(mesh, mesh.faces.all(), { cuts: 1 });
const cut = loopCut(mesh, 0, { slide: 0.25 });
const noVertex = dissolveVertices(mesh, mesh.vertices.byIndex([0]));
const noEdge = dissolveEdges(mesh, mesh.edges.byIndex([0]));
const noFaces = dissolveFaces(mesh, mesh.faces.all());
const withDuplicate = EditableMesh.fromArrays({
  positions: new Float32Array([0, 0, 0, 1, 0, 0, 0, 1, 0]),
  indices: new Uint32Array([0, 1, 2, 0, 1, 2]),
});
const healed = healManifold(withDuplicate); // duplicate face removed; see healed.report
const normals = recomputeNormals(mesh, { weighting: "area" });

const nearDuplicates = EditableMesh.fromArrays({
  positions: new Float32Array([0, 0, 0, 0.00001, 0, 0, 0, 1, 0]),
});
const merged = mergeByDistance(nearDuplicates, { threshold: 0.001 });
// merged.mergeMap: old vertex index -> new vertex index (-1 if unused)
```

## Errors and warnings

```ts
import { MeshEditError, MeshEditWarning } from "@vgpu/render/edit";

try {
  // operator call
} catch (error) {
  if (error instanceof MeshEditError) {
    // branch on error.code, e.g. "WRONG_DOMAIN" | "EMPTY_SELECTION" | "NOT_ORDERED"
    console.warn(error.code, error.suggestion);
  }
}

const warning = new MeshEditWarning("GRID_FILL_TRIANGULATED", "Triangle-only output was used.");
const reason: string = warning.reason;
```
