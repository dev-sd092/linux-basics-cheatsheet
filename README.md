# Demonstrating core Linux competencies required in modern DevOps workflows.
## Linux Basics Cheatsheet & Demo Scripts

Hands-on collection of safe, documented shell scripts demonstrating core Linux fundamentals required in DevOps:
- file & directory operations
- user & permission management (dry-run mode)
- package management (`apt`, `dnf`)
- log parsing using grep/sed/awk
- globbing & brace expansion

This repository acts as proof-of-work to showcase practical Linux ability for interviews and LinkedIn posts.

---

## 📌 Usage

Clone:

git clone https://github.com/<your-username>/linux-basics-cheatsheet.git
cd linux-basics-cheatsheet

Make scripts executable:
- chmod +x scripts/*.sh

Run any script in dry-run (default):
- ./scripts/file-ops.sh

To actually apply changes:
- ./scripts/file-ops.sh --apply

📂 Folder overview
|Folder|	Purpose|
|------|-----------|
|scripts/|	All Linux demo scripts (safe & documented)|
|examples/|	Logs, sample files, outputs, directory structures|
|.github/workflows/|	ShellCheck CI for clean shell scripting|

🛡️ Safety notes
- All scripts default to DRY-RUN.
- user-management.sh and package-management.sh only modify system when --apply is used.
- Use a VM or container for real tests.

## **LICENSE**

MIT License

Copyright (c) 2025, Sanket Desai
Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files...
