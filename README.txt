pltctl - plain text notes tool

Requirements
------------------------------------------------------
  bash, git, vim, rg (ripgrep), fzf, md5sum
  A git repository at ~/plt (override with PLT_DIR)

Usage
------------------------------------------------------
  pltctl new [folder] [-t template]
      Create a timestamped note in ~/plt/<folder> (default: notes)
      and open it in vim. Unchanged files are removed.
      Template: templates/<folder>.txt, else templates/default.txt.
      -t/--template picks templates/<name>.txt explicitly;
      a missing explicit template is an error.
  pltctl search [folder]
      Pick a note by title with fzf and open it in vim.
  pltctl pull
      git pull --ff-only in the plt repository.
  pltctl push [message]
      Commit all changes (default message: up) and push.

Environment
------------------------------------------------------
  PLT_DIR   Location of the plt repository (default: ~/plt)

Setup
------------------------------------------------------
  Put bin/ on PATH. Source completions/pltctl.bash for completion.
  Alias p=pltctl is assumed in examples.
