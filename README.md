# UVM-Template-Pool

A small Python generator that creates ready-to-compile UVM verification environments for QuestaSim. Pick a template, give your project a name, and it writes a complete project folder with the environment, tests, and a Makefile.

## Templates

| # | Template | What it generates |
|---|----------|-------------------|
| 1 | **Basic** | One agent (driver, monitor, sequencer), scoreboard, coverage, environment, and test. No base library. |
| 2 | **Layered EXT** | A generic `uvm_ext` base library, one or more agents, reference model, scoreboard, virtual sequencer, tests, and a Makefile. |
| 3 | **Layered EXT + RAL** | Everything in template 2, plus a register bus agent (`RBUS`), a register model (`RAL`), a register-access virtual sequence and test. |

Templates 2 and 3 are generic. Agent names are chosen by you, so nothing in them is tied to a specific protocol.

## Requirements

- Python 3.8 or newer
- QuestaSim (or ModelSim) with UVM 1.1d or 1.2 available

## Usage

From the folder that contains `gen_uvm.py`:

```bash
python gen_uvm.py
```

On Windows, if `python` is not recognized, use `py gen_uvm.py`.

The generator asks for:

1. **Template**: `1`, `2`, or `3`.
2. **Project name**: starts with a letter, then letters, digits, or underscores.
3. **Agent names** (templates 2 and 3 only): defaults to the project name. Names that clash with template folders (`env`, `ext`, `ral`, `rbus`, `test`) or with each other are rejected.

The output goes to `<project>_uvm/` next to the script. If that folder already exists, the generator asks before overwriting it.

## Running a generated project

```bash
cd <project>_uvm
make help
make compile
make test TEST=<project>_test_random
make regress
```

The generated `Makefile` uses only `vlib`, `vlog`, `vsim`, and `vcover`. It does not call `.do` files.

## Repository layout

```
gen_uvm.py              Generator entry point (menu, prompts, file generation)
templates/
  1_basic/              Template 1 files
  2_layered_ext/        Template 2 files (EXT/, @A@/, ENV/, TEST/, Makefile.tpl)
  3_layered_ext_ral/    Template 3 files (adds RBUS/ and RAL/)
```

Each template folder contains a `_description.txt`. Its first line is the label shown in the menu.

## Placeholders

Template files use these tokens, which the generator replaces:

| Token | Replaced with |
|-------|---------------|
| `@@` | Project name |
| `@U@` | Project name in upper case |
| `@A@` | Agent name (one copy per agent, in file and folder names) |
| `@AU@` | Agent name in upper case |
| `//>>FOR_EACH_AGENT` ... `//<<END_FOR_EACH_AGENT` | Block repeated once per agent |

`Makefile.tpl` becomes `Makefile` in the generated project. The `.tpl` suffix is removed.

## Adding a template

1. Create a new folder under `templates/`, named with a number prefix, for example `4_my_template/`.
2. Add a `_description.txt` whose first line is the menu label.
3. Add the source files, using the placeholders above. Put per-agent files in a folder named `@A@/`.
4. Add a `Makefile.tpl` if the project should have a Makefile.
5. Run `python gen_uvm.py` and check that the new option appears in the menu.

## Notes

- The `EXT/` base library in template 2 comes from the CFS Aligner verification project.
- Generated projects are checked for syntax and naming with a static checker. Run them in QuestaSim before relying on them.

## Credits

Base library and course design by Cristian Florin Slav. Generator and templates by Ahmed Alaa.
