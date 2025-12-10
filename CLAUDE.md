# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Purpose

This repository is a collection of hooks and skills for Claude Code. It serves as a toolkit to enhance Claude Code's capabilities with reusable automation patterns.

## Structure

- **Hooks/**: Claude Code hooks that trigger on specific events (e.g., permission prompts, stop events). These use PowerShell speech synthesis for audio notifications.
- **Skills/**: Reusable skill definitions that can be activated by Claude Code. Skills are organized by domain (e.g., `git/`).

## Skills Architecture

Skills are defined in `SKILL.md` files with YAML frontmatter:
- `name`: Skill identifier
- `description`: Trigger phrases and purpose

The skill body contains detailed workflow instructions in markdown format with step-by-step procedures.

### Available Skills

- **push-to-remote**: Automates git commit and push workflow with Conventional Commits format. Protects `main` and `develop` branches from direct pushes. Requires user approval before pushing.

## Git Workflow Conventions

When using the push-to-remote skill:
- Commit messages follow Conventional Commits: `<type>(<scope>): <description>`
- Valid types: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`, `style`, `perf`
- Direct pushes to `main` or `develop` are blocked
- All commit messages must be in English
