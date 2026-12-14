#!/bin/bash
# Build docs/ the way GitHub Pages does, into ~/projects/personal/subsites-preview/Digitype (served by subsites-preview.service).
cd "$(dirname "$0")" || exit 1
OUT=~/projects/personal/subsites-preview/Digitype; mkdir -p "$OUT" ~/.cache/ghpages-bundle
docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp -e BUNDLE_PATH=/bundle -e BUNDLE_GEMFILE=/bundle/Gemfile -e PAGES_REPO_NWO=dairyking98/Digitype \
  -v "$PWD/docs":/site:ro -v "$OUT":/out -v ~/.cache/ghpages-bundle:/bundle -w /bundle ruby:3.3.5 \
  sh -c 'printf "source \"https://rubygems.org\"\ngem \"github-pages\"\ngem \"webrick\"\n" > Gemfile; bundle install --quiet && bundle exec github-pages build -s /site -d /out || bundle exec jekyll build -s /site -d /out --disable-disk-cache'
