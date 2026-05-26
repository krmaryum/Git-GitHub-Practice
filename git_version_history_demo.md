# Git Version History Demo — Time Travel Between Commits

# Overview

This demo shows how Git stores every commit as a snapshot and allows developers to move between different versions of a project anytime.

In this workflow:
- a markdown file is created
- 5 commits are added
- all commits are preserved
- any previous version can be opened using commit hashes

This demonstrates one of Git’s most powerful features:

```text
Version control and project history navigation
```

---

# Objectives

After completing this demo, you will understand:

- how Git stores commit history
- how to create multiple project versions
- how to move between commits
- how to view older file versions
- how to return to the latest project state
- how Git enables software time travel

---

# Step 1 — Create Demo File

Command:

```bash
touch demo.md
```

Purpose:
- create markdown file for version tracking

---

# Step 2 — Create Version 1
Commit 1

```bash
echo "Version 1" >> demo.md
git add demo.md
git commit -m "version 1"
```

Purpose:
- create first project snapshot

---

# Step 3 — Create Version 2

Commit 2

```bash
echo "Version 2" >> demo.md
git add demo.md
git commit -m "version 2"
```

Purpose:
- add second project state

---

# Step 4 — Create Version 3

Commit 3
```bash
echo "Version 3" >> demo.md
git add demo.md
git commit -m "version 3"
```

Purpose:
- add third version of file

---

# Step 5 — Create Version 4
Commit 4
```bash
echo "Version 4" >> demo.md
git add demo.md
git commit -m "version 4"
```

Purpose:
- create fourth snapshot

---

# Step 6 — Create Version 5
Commit 5
```bash
echo "Version 5" >> demo.md
git add demo.md
git commit -m "version 5"
```

Purpose:
- create latest version

---

# Step 7 — View Commit History

```bash
git log --oneline
```

Example Output:

```text
3d73c51 (HEAD -> main) V-5
59e9c71 V-4
44b374d V-3
97cbff4 V-2
ec03ceb V-1
```

Purpose:
- display commit history
- retrieve commit hashes

---

# Step 8 — Open Version 3

Command:

```bash
git checkout 44b374d
```
means:
```text
Move Git to the snapshot stored in commit 44b374d
```

Here:
```text
44b374d
```

is a commit hash (commit ID).

Every Git commit has a unique hash like:
```text
7389c91
7109f3b
64c0336
```


# What Happens Internally?

When you run:
```bash
git checkout 44b374d
```
Git:

1. moves HEAD to that commit

2. restores all files exactly as they were at that time

3. lets you inspect old project versions

Now check file contents:

```bash
cat demo.md
```

Expected Output:

```text
Version 1
Version 2
Version 3
```

Observation:
- Git restored project exactly as it existed during commit 3.

---

# Step 9 — Open Version 4

Command:

```bash
git checkout 97cbff4
```

Now check file:

```bash
cat demo.md
```

Expected Output:

```text
Version 1
Version 2
Version 3
Version 4
```

Observation:
- project moved to version 4 snapshot

---

# Step 10 — Return to Latest Version

Command:

```bash
git checkout main
```

Now check file again:

```bash
cat demo.md
```

Expected Output:

```text
Version 1
Version 2
Version 3
Version 4
Version 5
```

Observation:
- returned to latest project state

---

# Important Git Concept

Git stores every commit as a snapshot.

This means:
- old versions are never lost
- developers can inspect previous states anytime
- projects can be restored or rolled back safely

This is why Git is called a:

```text
Version Control System
```

---

# What Happens During Checkout?

When running:

```bash
git checkout <commit-hash>
```

Git:
- moves HEAD to selected commit
- restores files from that commit snapshot
- allows viewing historical project versions

This is commonly called:

```text
Detached HEAD state
```

because HEAD is no longer attached to a branch.

---

# Returning to Normal Branch

To return to latest development state:

```bash
git checkout main
```

This reconnects HEAD to the main branch.

---

# Real-World Use Cases

This workflow is useful for:
- debugging older versions
- investigating bugs
- restoring lost code
- comparing project states
- rollback demonstrations
- software release tracking

---

# Important Commands Practiced

| Command | Purpose |
|---|---|
| git log --oneline | view commit history |
| git checkout <hash> | move to previous version |
| git checkout main | return to latest branch |
| git commit | create project snapshots |
| cat demo.md | view file contents |

---

# Final Understanding

This demo demonstrated:

- Git version tracking
- commit history navigation
- restoring previous project states
- viewing historical snapshots
- detached HEAD state
- returning to latest branch safely

Git allows developers to move through project history like software time travel.

---

# Conclusion

This demo successfully demonstrated how Git preserves every project version and allows developers to access any previous state using commit hashes.
