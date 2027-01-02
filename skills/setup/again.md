# Setup has run before

Follow the steps in [SKILL.md](./SKILL.md), with these changes.

- **Branch**: carry on with the newest setup branch when it has `docs/agents/backlog.md`, and its newest pull request is open or it never had one. Merge `origin/<default>` into it. Otherwise start a new one from `origin/<default>`, adding a number when the name is taken.
- **Open pull request**: when the branch you carry on with has one, update that one and its description instead of opening another.
- **Status**: `docs/agents/backlog.md` on your branch holds earlier answers. Without it, an older version ran, so ask about what you cannot find. Past sessions "none", and protection "declined" unless GitHub is now to merge, count as **Set**, so do not plan that protection again. A tool that is "not set up yet" counts as **Partly set**: go straight to asking whether it is set up.
- **Changing an answer**: when the person asks to change a row, ask its question as if it were not set.
- **Left over**: once the earlier setup's pull request has merged, add to the plan whatever it lists for after the merge and nobody has done. While it is open, that list is already approved and still waits for the merge, so do not plan it again.
- **Ending**, when an earlier setup has merged: leave out the line about installing the plugin, and **Then try it**.

When there is nothing to ask or plan, end your turn after the table with the **Setup is ready to review** message if its pull request is still open, and otherwise with this:

> **This project is set up.** Would you like to change anything?

When the plan needs no pull request, leave out its first two headings, and put **Now** in place of **After the merge**. Do it once the person approves, and post the **All done** message.

Before the last message of any run, switch back to the branch the person was on.
