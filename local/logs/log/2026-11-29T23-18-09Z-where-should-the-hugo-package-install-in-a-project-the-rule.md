# Where should the Hugo package install in a project? The rule loader and the plugin assembler read only packages directly under slasher/system/. The Ruby package installs one level deeper, at slasher/system/ext/ruby-lang/. — slasher/system/ext/hugo/, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Where should the Hugo package install in a project? The rule loader and the plugin assembler read only packages directly under slasher/system/. The Ruby package installs one level deeper, at slasher/system/ext/ruby-lang/.

The options:

- **slasher/system/hugo/** — The loader and the plugin already find its rules and its /hugo command.
- **slasher/system/ext/hugo/** — Beside the Ruby package. The loader and the plugin assembler must be changed to read nested packages.

The operator's answer: **slasher/system/ext/hugo/**
