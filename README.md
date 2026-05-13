# README.md

# Engineer Lab - Terminal-First Linux & Bash Engineering

## Overview

This repository documents my self-taught journey learning Linux, Bash scripting,
Git workflow, and engineering fundamentals through a terminal-first approach.

The repository started as simple command-line practice and gradually envolved into
a structured learning lab focused on:

- log processing
- command-line automation
- UNIX pipeline exploration
- defensive scripting
- iterative problem solving

Instead of depending heavily on GUI tools, I chose to work directly from the
terminal to better understand how systems behave and how engineers interact
with real environtments.

This repository intentionally preserves both:

- successful improvements
- early mistakes and experimental stages

The goal is not to present a "perfect" repository, but to document real engineering 
progression over time.

---

## Focus Areas

### Linux & Terminal

- filesystem navigation
- file permissions & ownership
- stdout vs stderr handling
- shell environment usage
- process awareness
- CLI-based workflow

### Bash Scripting

- argument validation
- loops & conditional branching
- shell arithmetic
- command substitution
- multi-file processing
- safe glob handling (`nullglob`)
- pipeline-based data processing

### Engineering Workflow

- git-based version control
- iterative debugging
- incremental improvement
- terminal-first development
- repository organization
- structured commit history

---

## Key Scripts

### `count_keyword.sh`

Dynamic keyword analyzer for multiple log files.

Features:

- accepts keyword input from user
- processes multiple `.log` files
- argument validation
- reusable CLI behavior
- safe file handling

Example:

./count_keyword.sh testlogs/ ERROR
./count_keyword.sh testlogs/ WARN
./count_keyword.sh testlogs/ IN

Why it matters:

This script became an important turning point in my learning process because it was
the first time I built a reusable CLI tool that could process dynamic input instead of
relying on static hardcoded behavior.

### `log_stats.sh`

Log statistics analyzer for warning distribution.

Features:

- total warning counter
- highest warning tracker
- multi-file processing
- stderr redirection handling

Example:

./log_stats.sh testlogs/

Example output:

TOTAL WARN: 3217
MOST WARN FILE: app4.log (1031)
LEAST WARN FILE: app1.log (198)

Concepts used:

- accumulator pattern
- max/min tracking
- shell arithmetic
- conditional branching
- command substitution

### `top_error_keyword.sh`

Simple frequency analysis tool for extracting dominant error keywords from log files.

Focus:

- text processing
- aggregation 
- sorting pipelines
- stream-based processing

---

## UNIX Pipeline Exploration

Several scripts and experiments in this repository explore the UNIX pipeline
philosophy for processing log data efficiently.

Example: 

grep -hEo "ERROR|WARN|INFO" testlogs/*.log | sort | uniq -c | sort -nr

Concepts explored:

- filtering
- sorting
- aggregation
- frequency analysis
- stream-based processing

This repository helped me understand how small command-line tools can be 
combined into flexible data-processing workflows.

---

## Engineering Approach

This repository intentionally keeps:

- early-stage experiments
- iterative improvements
- imperfect implementations
- trial-and-error learning process

Rather than rewriting history, I chose to preserve the progression to better document:

- how problems were approached
- how scripts evolved over time
- how repository structure gradually improved

Additional notes: `docs/evolution.md`

---

## Repository Structure

experiments/    -> learning experiments and CLI tools
scripts/        -> more stable utility scripts
logs/           -> sample logs
docs/           -> engineering evolution notes

---

## Current Goal

Current learning focus:

- strengthening Linux & Bash fundamentals
- improving engineering workflow dicipline
- preparing for backend engineering internship opportunities
- building stronger foundations before moving deeper into backend 
  systems and backend developement

---
