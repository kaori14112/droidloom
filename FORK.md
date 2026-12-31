# About this fork

This is a fork of [Droidloom](https://github.com/denialwm/droidloom) by Doctor Logix, under the same
licence, GPL-3.0-or-later. It adds what a multi-instance Android emulator needs. Please report problems
with this fork here, not to Droidloom.

## Branches

- `main` is an exact copy of Droidloom's `main`. Never commit to it.
- `emulab` is the default branch: Droidloom plus our changes.

## Keeping up with Droidloom

```sh
tools/fork/sync-upstream.sh          # merge Droidloom's newest release into emulab, locally
```

The script stops at a conflict and never pushes. Before pushing a merge: build it, start two phones and
run a game on both. Use the Android image of the same Droidloom release, because the programs on the PC
and inside Android must speak the same protocol version.

## Rules for changes here

1. Prefer a setting, or a separate program that uses the control socket or ADB, over a change to the engine.
2. If the engine must change, put new code in new files and keep the lines touched in Droidloom's files few.
3. Do not reformat, rename or move Droidloom's files.
4. Give each change its own commit, and list it below.

## Our changes to Droidloom's files

None yet.
