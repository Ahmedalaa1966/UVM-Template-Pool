# gen_uvm.py
# Generates a UVM verification environment from one of the templates in the
# "templates" folder next to this script.
#
# Each folder in "templates" is one template. To add your own template, add a
# folder (e.g. "4_my_template") with a "_description.txt" file and the files to
# generate. These placeholders are replaced in the file names and contents:
#
#   @@    project name               (e.g. fifo)
#   @U@   project name, upper case   (e.g. FIFO)
#   @A@   agent name                 (e.g. rx)
#   @AU@  agent name, upper case     (e.g. RX)
#
# Agents (only asked for if the template uses @A@):
#   - a folder or file whose name contains @A@ is created once per agent
#   - any other line containing @A@ / @AU@ is repeated once per agent
#   - the lines between //>>FOR_EACH_AGENT and //<<END_FOR_EACH_AGENT are
#     repeated, as a block, once per agent
#
# A ".tpl" at the end of a template file name is removed (Makefile.tpl -> Makefile).

import os
import re
import sys

SCRIPT_DIR    = os.path.dirname(os.path.abspath(__file__))
TEMPLATES_DIR = os.path.join(SCRIPT_DIR, "templates")
DESCRIPTION   = "_description.txt"
TPL_SUFFIX    = ".tpl"
BLOCK_START   = "//>>FOR_EACH_AGENT"
BLOCK_END     = "//<<END_FOR_EACH_AGENT"
AGENT_TOKENS  = ("@A@", "@AU@")
NAME_RULE     = re.compile(r"^[A-Za-z][A-Za-z0-9_]*$")


# ---------------------------------------------------------------
# Templates
# ---------------------------------------------------------------

def list_templates():
    """Return [(folder, description)] for every template, sorted by folder name."""
    if not os.path.isdir(TEMPLATES_DIR):
        print("No 'templates' folder found next to gen_uvm.py: " + TEMPLATES_DIR)
        sys.exit(1)

    templates = []
    for folder in sorted(os.listdir(TEMPLATES_DIR)):
        path = os.path.join(TEMPLATES_DIR, folder)
        if not os.path.isdir(path):
            continue
        description = folder
        desc_file = os.path.join(path, DESCRIPTION)
        if os.path.isfile(desc_file):
            with open(desc_file) as f:
                description = f.readline().strip() or folder
        templates.append((folder, description))

    if not templates:
        print("The 'templates' folder is empty.")
        sys.exit(1)
    return templates


def template_files(template):
    """Return the paths, relative to the template folder, of all its files."""
    root  = os.path.join(TEMPLATES_DIR, template)
    files = []
    for folder, _, names in os.walk(root):
        for name in names:
            if name == DESCRIPTION:
                continue
            files.append(os.path.relpath(os.path.join(folder, name), root))
    return sorted(files)


def uses_agents(template):
    """True if any file name or content of the template contains an agent placeholder."""
    root = os.path.join(TEMPLATES_DIR, template)
    for rel in template_files(template):
        if "@A@" in rel:
            return True
        with open(os.path.join(root, rel)) as f:
            text = f.read()
        if any(token in text for token in AGENT_TOKENS):
            return True
    return False


# ---------------------------------------------------------------
# Placeholder replacement
# ---------------------------------------------------------------

def replace_project(text, project):
    return text.replace("@U@", project.upper()).replace("@@", project)


def replace_agent(text, agent):
    return text.replace("@AU@", agent.upper()).replace("@A@", agent)


def expand_agents(text, agents):
    """Repeat the agent lines and blocks once per agent."""
    out   = []
    block = None
    for line in text.split("\n"):
        stripped = line.strip()
        if stripped == BLOCK_START:
            block = []
        elif stripped == BLOCK_END:
            for agent in agents:
                out.extend(replace_agent(l, agent) for l in block)
            block = None
        elif block is not None:
            block.append(line)
        elif any(token in line for token in AGENT_TOKENS):
            out.extend(replace_agent(line, agent) for agent in agents)
        else:
            out.append(line)

    if block is not None:
        raise ValueError(BLOCK_START + " without " + BLOCK_END)
    return "\n".join(out)


# ---------------------------------------------------------------
# Questions
# ---------------------------------------------------------------

def ask_template(templates):
    print("Available templates:")
    for idx, (_, description) in enumerate(templates, 1):
        print("  {}) {}".format(idx, description))

    while True:
        answer = input("Choose a template [1-{}]: ".format(len(templates))).strip()
        if answer.isdigit() and 1 <= int(answer) <= len(templates):
            return templates[int(answer) - 1][0]
        print("Please enter a number between 1 and {}.".format(len(templates)))


def ask_name(question):
    while True:
        name = input(question).strip()
        if NAME_RULE.match(name):
            return name
        print("Use letters, digits and '_' only, starting with a letter (it becomes a SystemVerilog name).")


def reserved_names(template):
    """Folder names of the template that an agent must not take (EXT, ENV, ...)."""
    names = set()
    for rel in template_files(template):
        parts = rel.split(os.sep)
        for part in parts[:-1]:
            if "@A@" not in part:
                names.add(part.lower())
    return names


def ask_agents(default, reserved):
    while True:
        answer = input("Enter the agent names, separated by commas [{}]: ".format(",".join(default))).strip()
        agents = [a.strip() for a in answer.split(",") if a.strip()] if answer else list(default)
        bad    = [a for a in agents if not NAME_RULE.match(a)]
        if bad:
            print("Invalid agent name(s): " + ", ".join(bad))
        elif any(a.lower() in reserved for a in agents):
            print("These names are used by the template folders: " + ", ".join(sorted(reserved)))
        elif len(set(a.lower() for a in agents)) != len(agents):
            print("The agent names must be different.")
        else:
            return agents


def ask_yes_no(question):
    while True:
        answer = input(question + " [y/n]: ").strip().lower()
        if answer in ("y", "yes"):
            return True
        if answer in ("n", "no"):
            return False


# ---------------------------------------------------------------
# Generation
# ---------------------------------------------------------------

def generate(template, project, agents, out_dir):
    root    = os.path.join(TEMPLATES_DIR, template)
    created = []

    for rel in template_files(template):
        with open(os.path.join(root, rel)) as f:
            text = f.read()

        # one copy per agent for the files/folders named with @A@, one copy otherwise
        copies = [(agent, replace_agent(text, agent), replace_agent(rel, agent)) for agent in agents] \
                 if "@A@" in rel else [(None, expand_agents(text, agents), rel)]

        for _, out_text, out_rel in copies:
            out_rel  = replace_project(out_rel, project)
            if out_rel.endswith(TPL_SUFFIX):
                out_rel = out_rel[:-len(TPL_SUFFIX)]
            out_path = os.path.join(out_dir, out_rel)
            os.makedirs(os.path.dirname(out_path), exist_ok=True)
            with open(out_path, "w") as f:
                f.write(replace_project(out_text, project))
            created.append(out_rel)

    return created


def main():
    templates = list_templates()
    template  = ask_template(templates)
    project   = ask_name("Enter the project name: ")
    agents    = ask_agents([project], reserved_names(template)) if uses_agents(template) else []

    out_dir = project + "_uvm"
    if os.path.exists(out_dir) and os.listdir(out_dir):
        if not ask_yes_no("The folder '{}' already exists. Overwrite its files?".format(out_dir)):
            print("Nothing generated.")
            return

    for rel in generate(template, project, agents, out_dir):
        print("created " + os.path.join(out_dir, rel))
    print("Done. Files are in the folder: " + out_dir)


if __name__ == "__main__":
    main()
