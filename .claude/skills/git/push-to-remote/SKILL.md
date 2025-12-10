---
name: push-to-remote
description: "Generates well-structured commits following Conventional Commits format, analyzes staged changes, and pushes to remote after user approval. Triggers on 'push to remote', 'commit and push', or similar requests."
---

# Push to Remote - Smart Git Commit & Push

## Overview

This skill automates the git commit and push workflow by:
- Analyzing all staged files to generate meaningful commit messages
- Following Conventional Commits specification (without emoji)
- Requesting user approval before pushing
- Protecting main and develop branches from direct pushes

## When to Use This Skill

Activate this skill when the user says:
- "push to remote"
- "commit and push"
- "push my changes"
- "push to origin"
- "git push"

## Workflow

### Step 1: Check Protected Branches

First, verify the current branch is not protected:

```bash
current_branch=$(git branch --show-current)
```

**If branch is `main` or `develop`:**
- STOP immediately
- Inform user: "⛔ Direct push to `{branch}` is blocked. Please create a feature branch first."
- Suggest: `git checkout -b feature/your-feature-name`
- Do NOT proceed further

### Step 2: Check Staging Area

Verify there are staged files:

```bash
git diff --cached --name-only
```

**If staging area is empty:**
- Warn user: "⚠️ No files in staging area."
- Show unstaged changes: `git status --short`
- Ask user: "Would you like me to stage all changes with `git add .`?"
- Wait for user confirmation before proceeding
- If user declines, stop the workflow

### Step 3: Analyze Staged Changes

Gather information about staged files:

```bash
# List all staged files with status
git diff --cached --name-status

# Get the full diff for analysis
git diff --cached
```

### Step 4: Detect Commit Type

Analyze the diff to automatically determine the commit type:

| Type | Detection Criteria |
|------|-------------------|
| `feat` | New files, new functions/classes, new features, new endpoints |
| `fix` | Bug fixes, error corrections, patches, fixing broken tests |
| `refactor` | Code restructuring without behavior change, renaming, moving files |
| `docs` | Changes only in .md, README, comments, documentation files |
| `test` | Changes in test files, new tests, test configuration |
| `chore` | Dependencies, config files, build scripts, CI/CD, .gitignore |
| `style` | Formatting, whitespace, linting fixes (no logic changes) |
| `perf` | Performance improvements, optimization |

**Detection priority:**
1. If ALL changes are in documentation files → `docs`
2. If ALL changes are in test files → `test`
3. If changes are only config/build files → `chore`
4. If new files with significant code → `feat`
5. If changes contain "fix", "bug", "error" context → `fix`
6. If restructuring without new functionality → `refactor`
7. Default: `feat` for new code, `chore` for others

### Step 5: Generate Commit Message

Create a commit message following this structure:

```
<type>(<scope>): <short description>

<detailed body>
```

**Rules for the title (first line):**
- Type: lowercase (feat, fix, docs, etc.)
- Scope: optional, indicates affected area (e.g., api, ui, auth, pipeline)
- Description: imperative mood, lowercase, no period, max 72 characters
- Example: `feat(api): add user authentication endpoint`

**Rules for the body:**
- Blank line after title
- Explain WHAT changed and WHY (not how)
- List key changes with bullet points if multiple files
- Wrap at 72 characters
- Use present tense: "add" not "added"

**Example commit message:**
```
feat(auth): add JWT token refresh mechanism

Implement automatic token refresh to improve user session management.

Changes:
- Add refresh token endpoint in auth controller
- Implement token rotation logic in auth service
- Add refresh token storage in user model
- Update auth middleware to handle expired tokens
```

### Step 6: Present Summary to User

Before committing, display a clear summary:

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📋 COMMIT SUMMARY
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🌿 Branch: {current_branch}
🎯 Remote: origin/{current_branch}

📝 Commit Message:
───────────────────
{generated_commit_message}
───────────────────

📁 Files to be committed ({count} files):
  M  src/auth/controller.py
  A  src/auth/refresh.py
  M  src/models/user.py
  D  src/old_auth.py

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Legend:
- `A` = Added (new file)
- `M` = Modified
- `D` = Deleted
- `R` = Renamed

### Step 7: Request User Approval

Ask user explicitly:

"Do you approve this commit message and want to push to remote?"
- **Options:** Yes / No / Edit message

**If user wants to edit:**
- Ask for the corrected message
- Update and show new summary
- Ask for approval again

**If user declines:**
- Stop workflow
- Inform user no changes were made

### Step 8: Execute Commit and Push

Only after explicit approval:

```bash
# Commit with the approved message
git commit -m "<title>" -m "<body>"

# Push to remote
git push origin {current_branch}
```

### Step 9: Confirm Success

After successful push, display:

```
✅ Successfully pushed to origin/{branch}

Commit: {short_hash}
Author: {author}
Date: {date}
```

## Error Handling

| Error | Action |
|-------|--------|
| No upstream branch | Run `git push -u origin {branch}` |
| Push rejected (behind remote) | Suggest `git pull --rebase` first |
| Authentication failed | Inform user to check credentials |
| Network error | Suggest retry |

## Important Notes

- NEVER push without explicit user approval
- NEVER push to main or develop branches directly
- ALWAYS show the complete commit message before committing
- ALWAYS wait for user confirmation at each decision point
- If uncertain about commit type, ask the user

## Language

All commit messages must be written in **English**.
