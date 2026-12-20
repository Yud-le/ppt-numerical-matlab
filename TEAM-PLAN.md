# Team Plan

## Project summary

This project builds a MATLAB App Designer application for numerical methods. The app has six tabs: Root Finding, Interpolation, Regression, Derivative, Integral, and Group Introduction. Assignment brief: [DoAnPPT_Matlab 2023.pdf](docs/DoAnPPT_Matlab%202023.pdf).

## Deliverables and grading

The app is 70% of the grade. The Word report is 30%.

| Deliverable | Grading |
| --- | --- |
| MATLAB App Designer app | 25 rubric items at 0.4 points each. Each method must live in its own function (rubric item 25). All six tabs must work. |
| Word report | 10 points total, as listed below. |

| Report section | Points |
| --- | --- |
| Cover, topic introduction, and member list | 1.0 |
| Algorithm write-up for each method | 2.5 |
| App usage description | 1.5 |
| Results and tests for each method | 2.0 |
| Limitations and proposed fixes | 1.0 |
| GitHub usage | 1.0 |
| Group evaluation: task assignment, individual work, self-scores, and group self-assessment totaling 100% | 1.0 |

## Work split

All members write the algorithm and results text for their own methods. All members also write the app usage text for their own tabs. Member A coordinates the team. Member A has 3 methods, Member B has 5, Member C has 3, and Member D has 4. Member A has fewer methods and carries coordination, the cover, the GitHub usage section, and the group evaluation lead. Loads are approximately equal. Replace the placeholder names before submission.

| Member | Owned tabs and app work | Report sections | Coordination and other work |
| --- | --- | --- | --- |
| Member A (coordinator) | Root Finding tab: bisection, fixed-point iteration, Newton, and the function plot. Group Introduction tab. | Algorithm and results for 3 methods; app usage for both tabs; cover, topic introduction, member list; GitHub usage; leads group evaluation with all members. | Sets up the repo skeleton and test runner. Integrates contributions. Reviews and merges PRs. |
| Member B | Interpolation tab: Newton polynomial and Lagrange polynomial, each with prediction. Derivative tab: forward, backward, and central approximations from x,y data and from a function. | Algorithm and results for 5 methods; app usage for both tabs. | None. |
| Member C | Regression tab: linear, hàm mũ (y = a·b^x), and mũ e (y = a·e^(bx)). | Algorithm and results for 3 methods; app usage for Regression; Limitations and proposed fixes. | None. |
| Member D | Integral tab: trapezoidal from data, trapezoidal from a function, Simpson 1/3, and Simpson 3/8. | Algorithm and results for 4 methods; app usage for Integral. | None. |

## Milestones

No dates are planned. The milestones run in order.

| Milestone | Lead | Done when |
| --- | --- | --- |
| M1: Central codebase and tab recipes ready | Member A integrates. All members contribute. | `src/` has one function per method. `app/callbacks/` has callback code for all tabs. `app/TAB_RECIPES.md` gives the layout, component names, types, and positions for each tab. `tests/run_tests.m` has one assert per method, and all tests pass on `main`. |
| M2: Each member assembles the owned tabs and passes tests | All members | Each owned tab is built in the `.mlapp` with the recipe layout and pasted callbacks. The member tests the tab in App Designer, runs `tests/run_tests.m`, and pastes the output in the tab PR. The coordinator merges each tab PR. |
| M3: Integrated `.mlapp` | Member A | All six tabs are in the single `app/*.mlapp` file on `main`. `tests/run_tests.m` passes. A manual test of every tab works. |
| M4: Report sections merged | All members write. Member A merges. | The report draft has the cover, topic introduction, member list, algorithm and results sections, app usage, limitations, and GitHub usage. Members confirm their sections. |
| M5: Group evaluation complete | Member A leads. All members confirm. | The evaluation lists task division, individual work, self-scores for all 4 members, and the group self-assessment totaling 100%. All members agree to the scores. Member A adds the section to the report. |

## Git workflow

1. Work in the public GitHub repository `ppt-numerical-matlab`. The `main` branch is protected by convention. Do not push directly to `main`.
2. Pull the latest `main` before making a branch. Use one branch per tab, for example `feat/root-finding-tab` or `feat/integral-tab`. Use `docs/<section>` for report-only work.
3. Use `feat:` for new functions, callbacks, or tabs, `fix:` for corrections, and `docs:` for report or Markdown changes.
4. Open a pull request (PR) when the tab or section is ready. Paste the `tests/run_tests.m` output in the PR description.
5. Member A reviews each PR and merges it into `main` after the tests pass. Other members do not merge their own PRs.
6. Only one open PR edits the `.mlapp` file at a time. Git cannot merge two edits to this file. Pull `main` before each edit, and commit the `.mlapp` in the same branch. Wait for the coordinator to merge the open PR before the next member edits the file.
7. If Git reports a conflict on the `.mlapp` file, do not merge it by hand. Ask the coordinator to keep the merged version. Then repeat your UI edits on a new branch from `main`.

## Test protocol

Run this command from the repository root in a terminal with MATLAB on PATH:

```bash
matlab -batch "run('tests/run_tests.m')"
```

The script adds the `src/` folders to the MATLAB path. Each assert covers one method.

- If all asserts pass, paste the command output in the PR description.
- If an assert fails, fix the method on the same branch. Run the command again and paste the new output.
- Do not request a merge while any test fails.
- The script does not test App Designer controls. Test the owned tab in App Designer before the PR.

## Planned repository layout

```text
ppt-numerical-matlab/
├── src/
│   ├── rootFinding/      # bisection, fixed-point iteration, Newton
│   ├── interpolation/    # Newton and Lagrange polynomials
│   ├── regression/       # linear, hàm mũ, mũ e
│   ├── derivative/       # forward, backward, central approximations
│   └── integral/         # trapezoidal from data and function, Simpson 1/3 and 3/8
├── app/
│   ├── TAB_RECIPES.md    # per-tab layout, component names, callbacks
│   ├── callbacks/        # callback code per tab, ready to paste
│   └── *.mlapp           # the App Designer file
├── tests/
│   └── run_tests.m       # one assert per method
├── report/               # Word drafts for report sections and the final report
├── docs/
│   └── DoAnPPT_Matlab 2023.pdf
├── TEAM-PLAN.md
└── README.md
```
