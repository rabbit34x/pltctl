#!/bin/bash

FILE="$HOME/plt/notebook/"

rg --with-filename '^title:' "$FILE" |
  fzf |
  cut -d: -f1 |
  xargs -r vim

