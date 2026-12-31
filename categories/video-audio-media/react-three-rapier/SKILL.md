---
name: react-three-rapier
description: 3D physics for React Three Fiber via the Rapier WASM engine (@react-three/rapier). Use when adding gravity, collisions, rigid bodies, colliders, joints, sensors, or character physics to an R3F scene; when debugging physics behavior, collision events, or collider shapes; or when working with <Physics>, <RigidBody>, colliders, or Rapier hooks in React.
---

# react-three-rapier

`@react-three/rapier` (also called `r3/rapier`) is a wrapper around the
[Rapier](https://rapier.rs/) WASM physics engine, designed to slot into a
React Three Fiber pipeline with a small, declarative API. You wrap meshes in
`<RigidBody>` inside a `<Physics>` world; colliders are generated
automatically or declared by hand.

Source of truth for this skill: the official repo
[pmndrs/react-three-rapier](https://github.com/pmndrs/react-three-rapier)
(package README, v2.2.0) and the
[API docs](https://pmndrs.github.io/react-three-rapier/).

## Install / setup

```bash
npm install @react-three/rapier
```

Version compatibility (from the README and `package.json`):

- **v2** requires `@react-three/fiber` v9, React 19, `three >= 0.159`.
- If you are on React 18 / R3F v8, use `@react-three/rapier` **v1**.

`<Physics>` lazily initializes Rapier, so it **must be wrapped in
`<Suspense>`**.

```tsx
import { Canvas } from "@react-three/fiber";
import { Physics, RigidBody, CuboidCollider } from "@react-three/rapier";

const App = () => (
  <Canvas>
    <Suspense>
      <Physics debug>
        <RigidBody colliders="hull" restitution={2}>
          <Torus />
        </RigidBody>

        {/* A standalone collider acts as a fixed floor */}
        <CuboidCollider position={[0, -2, 0]} args={[20, 0.5, 20]} />
      </Physics>
    </Suspense>
  </Canvas>
);
```

## Core concepts

- **`<Physics>`** — the root of the physics world. Creates and steps the
  world. Key props: `gravity` (default `[0, -9.81, 0]`), `debug` (renders
  live collider wireframes from the engine's debug buffer),
  `timeStep` (default fixed 60 fps; see below), `interpolation`,
  `colliders` (global default auto-collider mode), `updateLoop`.
- **`<RigidBody>`** — wraps one or more meshes and puts them in the
  simulation. `type` is one of `"fixed"`, `"dynamic"` (default),
  `"kinematicPosition"`, `"kinematicVelocity"`.
- **Colliders** — the shapes that actually collide. A rigid body without a
  collider is not affected by contacts. Bodies generate colliders
  automatically by default (see below), or you declare them by hand for
  compound shapes.
- **Sensors** — colliders with the `sensor` prop: they detect overlap
  (intersection events) but generate no contact points or forces.

## Automatic colliders

`RigidBody` generates colliders for all meshes it contains by default.
Control it with the `colliders` prop on `<RigidBody>` (or globally on
`<Physics>`):

| Value      | Collider created                                        |
| ---------- | ------------------------------------------------------- |
| `"cuboid"` | `CuboidCollider` from the mesh bounding box              |
| `"ball"`   | `BallCollider` from the mesh bounding sphere             |
| `"trimesh"`| `TrimeshCollider` from the mesh geometry                |
| `"hull"`   | `ConvexHullCollider` from the mesh geometry              |
| `false`    | No auto-generation                                      |

```tsx
<Physics colliders={false}>
  <RigidBody colliders="cuboid"><Box /></RigidBody>
  <RigidBody position={[0, 10, 0]} colliders="ball"><Sphere /></RigidBody>
</Physics>
```

Use `includeInvisible` on a `RigidBody` to include invisible meshes in
auto-collider generation.

## Collider components

All take an `args` prop with shape dimensions, plus `position` / `rotation`
relative to the parent body. `CuboidCollider` args are **half-extents**
(`args={[20, 0.5, 20]}` is a 40 x 1 x 40 box).

- `BallCollider` — `args={[radius]}`
- `CapsuleCollider` — `args={[halfHeight, radius]}`
- `CuboidCollider` / `RoundCuboidCollider` — `args={[hx, hy, hz]}` (round
  variant adds a border radius)
- `CylinderCollider` / `RoundCylinderCollider` — `args={[halfHeight, radius]}`
- `ConeCollider` / `RoundConeCollider` — `args={[halfHeight, radius]}`
- `ConvexHullCollider` — `args={[vertices]}`
- `TrimeshCollider` — `args={[vertices, indices]}`
- `HeightfieldCollider` — `args={[nsubdivs, heights, scale]}`
- `MeshCollider` — wraps a mesh and generates a collider from its geometry:
  `<MeshCollider type="trimesh">` or `type="hull"`
- `AnyCollider` — low-level escape hatch

Multiple colliders inside one `RigidBody` form a compound shape:

```tsx
<RigidBody position={[0, 10, 0]}>
  <Sphere />
  <BallCollider args={[0.5]} />
  <BallCollider args={[0.5]} position={[1, 0, 0]} />
</RigidBody>
```

Common collider props: `friction`, `restitution` (bounciness), `density`,
`sensor`, `collisionGroups`, `solverGroups`, `contactSkin`.

## RigidBody props and the imperative API

Useful props: `type`, `position`, `rotation`, `linearVelocity`,
`angularVelocity`, `linearDamping`, `angularDamping`, `gravityScale`,
`canSleep`, `ccd` (continuous collision detection, for fast-moving bodies),
`lockedTranslations`, `lockedRotations`, `enabledRotations`,
`colliders`, `friction`, `restitution`, `density`, `mass`, `name`.

Access the underlying Rapier body through a ref for impulses, forces, and
direct reads. The library exports `RapierRigidBody` and `RapierCollider`
as aliases for Rapier's objects:

```tsx
import { RigidBody, RapierRigidBody } from "@react-three/rapier";

const rigidBody = useRef<RapierRigidBody>(null);

useEffect(() => {
  const body = rigidBody.current;
  if (!body) return;
  body.applyImpulse({ x: 0, y: 10, z: 0 }, true);      // one-off push
  body.addForce({ x: 0, y: 10, z: 0 }, true);          // continuous force
  body.applyTorqueImpulse({ x: 0, y: 10, z: 0 }, true);
  body.addTorque({ x: 0, y: 10, z: 0 }, true);
}, []);
```

The second boolean argument (`wakeUp`) wakes the body if it is asleep.
Rapier returns its own vector/quaternion types, which are not Three.js
types — convert with the helpers `vec3`, `quat`, `euler`:

```tsx
import { vec3, quat } from "@react-three/rapier";

const position = vec3(rigidBody.current.translation());
const rotation = quat(rigidBody.current.rotation());
// Setting values accepts Three.js types directly:
rigidBody.current.setTranslation(position, true);
rigidBody.current.setAngvel({ x: 0, y: 2, z: 0 }, true);
```

Full method list: [Rapier RigidBody API](https://rapier.rs/javascript3d/classes/RigidBody.html).

## Collision and intersection events

Subscribe on `<RigidBody>` or on individual colliders:

```tsx
<RigidBody
  colliders="hull"
  onCollisionEnter={({ manifold, target, other }) => {
    console.log("Collision at", manifold.solverContactPoint(0));
    console.log(other.rigidBodyObject?.name);
  }}
  onCollisionExit={() => {}}
  onSleep={() => {}}
  onWake={() => {}}
>
  <Sphere />
</RigidBody>
```

Payload: `target` and `other` are `CollisionTarget`s with `rigidBody`,
`rigidBodyObject` (the Three `Object3D`), `collider`, `colliderObject`.
`onCollisionEnter` also provides `manifold` (the contact manifold) and
`flipped`. `onContactForce` fires with `totalForce`,
`totalForceMagnitude`, `maxForceDirection`, `maxForceMagnitude`.

Sensors use intersection events instead of collision events:

```tsx
<CuboidCollider
  args={[5, 5, 1]}
  sensor
  onIntersectionEnter={() => console.log("Goal!")}
  onIntersectionExit={() => {}}
/>
```

### Collision groups

`collisionGroups` / `solverGroups` are bitmasks. Use the
`interactionGroups` helper (groups are numbers 0–15): the first argument
is the group(s) the collider belongs to, the second is the group(s) it
interacts with (omitted = all groups).

```tsx
import { interactionGroups } from "@react-three/rapier";

<CapsuleCollider collisionGroups={interactionGroups(0, [0, 1, 2])} />
<CapsuleCollider collisionGroups={interactionGroups([0, 5], 7)} />
```

**Both** colliders must match each other's groups for a collision to occur
— a one-way match is ignored. By default, colliders are in all groups and
interact with all groups.

## Time step

Default: fixed 60 fps simulation.

```tsx
<Physics timeStep={1 / 30}>{/* ... */}</Physics>
<Physics timeStep="vary">{/* ... */}</Physics> {/* frame-delta step; can be unstable and is non-deterministic */}
```

## Joints

Joints are hooks that connect two `RigidBody` refs. Each returns a ref to
the raw joint instance.

| Hook | Behavior |
| ---- | -------- |
| `useFixedJoint(bodyA, bodyB, [posA, quatA, posB, quatB])` | Bodies fixed together |
| `useSphericalJoint(bodyA, bodyB, [posA, posB])` | Ball-and-socket (arms, chains) |
| `useRevoluteJoint(bodyA, bodyB, [posA, posB, axis])` | Hinge (doors, wheels); axis cannot be `[0, 0, 0]` |
| `usePrismaticJoint(bodyA, bodyB, [posA, posB, axis])` | Sliding along one axis (pistons) |
| `useRopeJoint(bodyA, bodyB, [posA, posB, maxDistance])` | Limits max distance |
| `useSpringJoint(bodyA, bodyB, [posA, posB, restLength, stiffness, damping])` | Spring force |

Positions/quaternions are in each body's local space. Motors can be driven
from the joint ref, e.g. `joint.current.configureMotorVelocity(10, 2)` on a
revolute joint.

## Instanced meshes

Wrap exactly one `Three.InstancedMesh` in `<InstancedRigidBodies>`; each
instance gets its own `RigidBody`. Pass per-instance props via `instances`
(same as `RigidBodyProps` plus a `key`), and compound colliders via
`colliderNodes`. The ref is an array of `RapierRigidBody`, indexed per
instance.

```tsx
<InstancedRigidBodies ref={rigidBodies} instances={instances} colliders="ball">
  <instancedMesh args={[undefined, undefined, COUNT]} count={COUNT} />
</InstancedRigidBodies>
```

## Hooks for advanced use

- `useRapier()` — access to `world`, the raw `rapier` module, `step()`
  (manual stepping), `setWorld`, and more. Must be used inside `<Physics>`.
- `useBeforePhysicsStep(cb)` / `useAfterPhysicsStep(cb)` — run code around
  each physics step.
- `useFilterContactPair(cb)` / `useFilterIntersectionPair(cb)` — filter
  collision/intersection pairs during the step (e.g. one-way platforms).
  Contact callbacks return `SolverFlags.COMPUTE_IMPULSE` (1), `SolverFlags.EMPTY`
  (0), or `null` (defer); intersection callbacks return `true`/`false`.
  The collider needs `setActiveHooks(rapier.ActiveHooks.FILTER_CONTACT_PAIRS)`
  enabled. **Do not read rigid-body properties (e.g. `translation()`,
  `linvel()`) inside a filter callback** — Rust aliasing errors. Cache the
  state first with `useBeforePhysicsStep`.

## Snapshots

Serialize the world with `world.takeSnapshot()` (`Uint8Array`) and restore
with `setWorld(rapier.World.restoreSnapshot(snapshot))`. Only works if the
snapshotted world is identical to the restored one — if objects or their
creation order vary, rigid bodies will scramble.

## On-demand rendering

With `<Canvas frameloop="demand">`, set `<Physics updateLoop="independent">`
so physics runs in its own `requestAnimationFrame` loop and invalidates the
canvas only when bodies are active.

## Common patterns

- **Floor / walls:** a `type="fixed"` `RigidBody`, or a standalone collider
  (colliders outside a `RigidBody` are fixed).
- **Character controller:** `type="kinematicPosition"` body with a
  `CapsuleCollider`, moved with `setNextKinematicTranslation()` each frame.
- **Picking up / throwing:** move a kinematic body, or apply impulses to a
  dynamic body; never set a dynamic body's position every frame.
- **Debug visuals:** `<Physics debug>` shows every collider as a wireframe —
  the fastest way to check auto-generated collider shapes.

## Common pitfalls

- **No `<Suspense>` around `<Physics>`** — Rapier initializes lazily and
  the world will fail to mount.
- **v1 vs v2** — v2 needs React 19 + R3F v9; on React 18 / R3F v8 you must
  use v1.
- **Moving dynamic bodies by setting position** — use impulses/forces, or
  make the body kinematic. Teleporting a dynamic body fights the solver.
- **Trimesh on a dynamic body** — trimesh colliders are meant for static
  terrain; use `"hull"` (convex hull) or primitive colliders for moving
  objects.
- **Center of gravity** — build rigid bodies so the center of gravity is at
  the object's center, or interpolation during simulation can behave
  unexpectedly.
- **Simulated vs. actual collider shape** — always check with
  `<Physics debug>`; auto-generated colliders follow bounding boxes/spheres,
  which can be much bigger than the visible mesh.
- **Reading body state in filter hooks** — cache with
  `useBeforePhysicsStep` first (see Hooks above).
- **Collision groups are two-way** — both colliders must accept each
  other, or no event fires.
- **RigidBodies inside transformed groups work** — the simulation runs in
  world space and is transformed back to local space, so nesting inside
  rotated/scaled groups behaves as expected.

## Links

- Docs site: https://react-three-rapier.pmnd.rs
- API docs: https://pmndrs.github.io/react-three-rapier/
- Repo: https://github.com/pmndrs/react-three-rapier
- Rapier user guides (JS): https://rapier.rs/docs/user_guides/javascript/
- Rapier JS API: https://rapier.rs/javascript3d/
