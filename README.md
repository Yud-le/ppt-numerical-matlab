# Numerical Methods MATLAB App

MATLAB App Designer application for the Numerical Methods course project. The app has six tabs: Root Finding, Interpolation, Regression, Derivative, Integral, and Group Introduction.

## Open the app

Open the `.mlapp` file in `app/` in MATLAB R2021a or later. Press Run.

## Run the tests

Run this command in a terminal at the repository root:

```bash
matlab -batch "run('tests/run_tests.m')"
```

The script runs one assert per method.

## Repository layout

| Path | Contents |
| --- | --- |
| `src/` | One MATLAB function per method, grouped by tab. |
| `app/` | Tab layout recipes, callback code, and the `.mlapp` file. |
| `tests/` | `run_tests.m`, with one assert per method. |
| `report/` | Word drafts for the report. |
| `docs/` | Assignment PDF. |
| `TEAM-PLAN.md` | Work split, milestones, Git workflow, and test protocol. |

## Team

| Member | Owned tabs | Report focus |
| --- | --- | --- |
| Member A (coordinator) | Root Finding, Group Introduction | Cover, topic introduction, member list; Root Finding algorithms and results; GitHub usage; group evaluation lead |
| Member B | Interpolation, Derivative | Algorithms and results for both tabs |
| Member C | Regression | Algorithms and results; limitations and proposed fixes |
| Member D | Integral | Algorithms and results for the tab |

All members write the app usage description for their own tabs. Replace the placeholder member names before submission.

See [TEAM-PLAN.md](TEAM-PLAN.md) for the full work split, milestones, Git workflow, and test protocol.
