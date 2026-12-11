#!/usr/bin/env bash

mkdir -v ${PWD}/media
mkdir -v ${PWD}/state

for template in ${PWD}/env/*.example.env; do
  target="${template/.example/}"

  if [ ! -f "$target" ]; then
    cp "$template" "$target"
    echo "Copied $template to $target"
  else
    echo "Skipped copying $template to $target (already exists)"
  fi
done
