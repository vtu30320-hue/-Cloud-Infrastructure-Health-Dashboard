---
name: React Fast Refresh hook split
description: Exporting a component and a hook from the same file breaks Vite HMR, causing useContext to temporarily return null.
---

React Fast Refresh requires that a file exports ONLY React components OR non-components (hooks, utilities). Mixing them causes Vite to invalidate the entire module chain during HMR, temporarily unmounting providers before consumers re-render — resulting in `useContext` returning null and throwing errors like "useX must be used inside <Provider>".

**Why:** Fast Refresh can only hot-swap pure component files. Mixed files force a full module invalidation cascade.

**How to apply:** Always split context files:
- `src/contexts/foo-context.tsx` — exports only `FooProvider` (the component) and `FooContext` (the context object)
- `src/hooks/use-foo.ts` — exports only the `useFoo` hook, imports `FooContext` from the context file

This pattern eliminates the HMR crash entirely. A full server restart clears stale cached versions if HMR has already gone wrong.
