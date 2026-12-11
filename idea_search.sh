#!/bin/bash

FILE="$HOME/plt/idea/"

rg --with-filename '^title:' "$FILE" |
  fzf |
  cut -d: -f1 |
  xargs -r vim

