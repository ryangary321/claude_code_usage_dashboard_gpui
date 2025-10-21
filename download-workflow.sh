#!/bin/bash

# Quick script to download the workflow file from GitHub

echo "Downloading Zillow FSBO Workflow..."

# Replace with your actual GitHub raw URL after pushing
GITHUB_RAW_URL="https://raw.githubusercontent.com/ryangary321/claude_code_usage_dashboard_gpui/claude/zillow-fsbo-workflow-011CULVvoFrJUVPtJGw8mGMV/zillow-fsbo-workflow.json"

# Download the file
curl -o zillow-fsbo-workflow.json "$GITHUB_RAW_URL"

echo "✅ Downloaded to: zillow-fsbo-workflow.json"
echo ""
echo "Next steps:"
echo "1. Open n8n (https://n8n.cloud or http://localhost:5678)"
echo "2. Click 'Workflows' → 'Import from File'"
echo "3. Select the zillow-fsbo-workflow.json file"
echo "4. Configure your credentials (see ZILLOW_FSBO_SETUP_GUIDE.md)"
echo ""
echo "Happy automating!"
