# Review guidelines

What failure means here: merging to `main` is production. Block on anything that could cause a production outage, data loss (deleting or resizing a PVC/PV, removing a manifest while `prune: true` deletes the live resource, deleting a namespace or CloudNativePG `Cluster`/`Database`), secret exposure (Secret/SOPS handling or `.sops.yaml`), or a manifest that does not render.

- Every behavior claim needs file+line evidence (`path:line`). Check claims against the manifests rather than assuming Flux behavior; say when something is unconfirmed.
- Flag patterns, not one-offs: repeated placement, limit, or secret mistakes across apps or components. An isolated oddity may be deliberate — check the vault's "Why / history".
- Skip generated files and what CI already checks (`yamllint`, `flate test`, rendered diff). Do not re-report CI results, and do not treat a plain `kustomize build` as validation.
- Cap nits at five; block on production risk, not style.
- Do not change CI, Renovate automerge, or PR rules in a review — hand those to the owner.
- Apply the authority gate: externally observable changes (ingress hosts/ports, storage classes, PVC sizing, security contexts, replicas, limits, secret handling, namespace layout, chart pins) need a settled convention or vault page.
- CI only proves manifests render. For risky changes, ask what confirms a clean live reconcile.
