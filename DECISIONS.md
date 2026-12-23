# Design decisions

The main design choices behind Slurmsight, and the reasons for them. New decisions go at the bottom. If a decision changes, the old one stays and says which decision replaced it.

## 1. Check the log even when Slurm says COMPLETED

Date: 2026-12-23

**Decision:** Slurmsight never stops at Slurm's job state. For every job, it:

1. checks the state and exit code with `sacct`
2. reads the job's Slurm log
3. reads the job's other logs if they are needed
4. reports the errors it finds, even if the state is `COMPLETED`

**Why:** Someone who runs Slurmsight on a completed job probably wants to know more than "the last line returned exit code 0". If the tool only repeats what `sacct` says, it isn't useful. What matters is whether the program did what the user wanted.

**What we saw:** We ran a job that called a command that doesn't exist, followed by an `echo`. The command failed with exit code 127, but the `echo` worked, so the script returned 0. Slurm marked the job `COMPLETED`, and only the log showed `command not found`. The test case is in `zoo/02_silent_failure`.

**Open question:** A healthy log can also contain the word "error", for example `Finished with 0 errors`. How do we avoid false alarms? One option is to match exact phrases such as `: command not found` instead of single words. To be decided when we build the detectors.
