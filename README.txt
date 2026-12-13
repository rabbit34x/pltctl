pltctl - plain text notes tool

Requirements
------------------------------------------------------
  bash, git, vim, rg (ripgrep), fzf, md5sum
  A git repository at ~/plt (override with PLT_DIR)

Usage
------------------------------------------------------
  $ pltctl new [folder] [-t template]
      Create a timestamped note in ~/plt/<folder> (default: notes)
      and open it in vim. Unchanged files are removed.
      Template: templates/<folder>.txt, else templates/default.txt.
      -t/--template picks templates/<name>.txt explicitly;
      a missing explicit template is an error.
  $ pltctl search [folder]
      Pick a note by title with fzf and open it in vim.
  Note header fields: date, title, tags, status (draft|done).
      The index shows 📝 for draft and 📄 for done.
  $ pltctl index
      Regenerate README.md in the plt repository root.
      Also runs automatically on push.
  $ pltctl pull
      git pull --ff-only in the plt repository.
  $ pltctl push [message]
      Commit all changes (default message: up) and push.

Environment
------------------------------------------------------
  PLT_DIR   Location of the plt repository (default: ~/plt)

Setup
------------------------------------------------------
  Put bin/ on PATH. Source completions/pltctl.bash for completion.
  Alias p=pltctl is assumed in examples.

Getting Started
------------------------------------------------------
  1. Create your notes repository (keep it private if you like):
       $ mkdir ~/plt && cd ~/plt
       $ git init -b main
       $ mkdir notes
       $ touch notes/.gitkeep
       $ git add -A && git commit -m init
     Folders are created on demand: pltctl new <folder> makes
     ~/plt/<folder> if it does not exist yet.
     To sync between machines, add a remote:
       $ git remote add origin <your-repository-url>
       $ git push -u origin main
  2. Install pltctl:
       $ cd ~
       $ git clone https://github.com/rabbit34x/pltctl
       $ export PATH="$HOME/pltctl/bin:$PATH"
       $ source ~/pltctl/completions/pltctl.bash
  3. Write your first note:
       $ pltctl new
       $ pltctl push
