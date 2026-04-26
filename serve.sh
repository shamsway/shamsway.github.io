#!/bin/bash
# Start Jekyll local dev server with drafts and future-dated posts visible
# Requires rbenv + ruby-build (run install.sh once to set up)

export PATH="$HOME/.rbenv/shims:/opt/homebrew/bin:$PATH"
bundle exec jekyll serve --drafts --future
