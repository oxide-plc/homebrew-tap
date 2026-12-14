# OxidePLC Homebrew tap

The project-owned tap for the experimental [OxidePLC compiler](https://github.com/oxide-plc/oxide-plc).

```sh
brew install oxide-plc/tap/oxideplc
oxideplc --version
```

Use the fully qualified tap/formula name to select this project's formula.
This does not reserve a short name in homebrew-core. The executable is `oxideplc`,
not the unrelated `oxidec` tool. This tap is owned by the `oxide-plc` organization.

The formula builds the version pinned in [Formula/oxideplc.rb](Formula/oxideplc.rb)
from source, using an immutable source commit and SHA-256 archive checksum. It installs the direct compiler only;
`cargo oxideplc` and the VS Code extension are separate tools. A Rust build
dependency is installed by Homebrew. No prebuilt bottles, code-signing or
notarization are supplied. The workflow tests macOS installation and smoke checks;
inspect its result before treating an individual commit as verified. Linux
Homebrew installation is not yet independently validated.

Experimental source generation only: TIA import/compilation, PLCSIM and hardware
compatibility remain unvalidated. No safety certification or production-readiness
claim. See the [language subset](https://github.com/oxide-plc/oxide-plc/blob/main/docs/language-subset.md)
and [safety boundaries](https://github.com/oxide-plc/oxide-plc/blob/main/docs/safety.md).

Release-update automation is tracked in the main project's
[Homebrew workflow PR](https://github.com/oxide-plc/oxide-plc/pull/4).
Formula/source updates must review the source commit, version, checksum, package
contents and installation/negative-input checks. The macOS installation check must
pass before merging; release publication alone does not update the formula. No unreviewed mutable `main` or
`latest` source is used by this formula. Apache-2.0; see LICENSE and NOTICE.
