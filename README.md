# sig-verify-container

Signed OCI container image release demo (GHCR + Cosign + SLSA Provenance).

## Defense Model
- **Environment Gate (`release`)**: Blocks build, push, and OIDC signing until a human reviewer approves the deployment.
- **Digest Signing**: Signs the immutable `sha256` digest rather than a mutable tag.
- **Strict Verification**: `./verify.sh v0.1.0` pins the exact GitHub repository and workflow (`release.yml`). Any image pushed directly with a compromised PAT or from another workflow/branch will fail verification.
