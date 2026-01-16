#!/bin/bash
# AI DevOps Workflow Framework - Quick Install
# Usage: curl -sL https://raw.githubusercontent.com/madevara24/ai-devops-workflow-framework/master/install.sh | bash

set -e

REPO="madevara24/ai-devops-workflow-framework"
TMP_DIR=$(mktemp -d)

echo "Installing AI Workflow template..."

curl -sL "https://github.com/$REPO/archive/master.zip" -o "$TMP_DIR/template.zip"
unzip -q "$TMP_DIR/template.zip" -d "$TMP_DIR"

cp -r "$TMP_DIR"/ai-devops-workflow-framework-master/template/* .
cp -r "$TMP_DIR"/ai-devops-workflow-framework-master/template/.beads .

rm -rf "$TMP_DIR"

echo "Done! Run /beads:init in your AI session to get started."
