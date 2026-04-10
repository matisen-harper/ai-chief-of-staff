<!--
=======================================================
COS Repo PR Template
=======================================================
Answer the 4 questions below before requesting review.
This template exists to catch three common mistakes:

  1. Pushing something that works for one user but breaks
     other agents' /gm auto-update
  2. Pushing Cameron-specific (or any user-specific) strings
     that should have been generalized to YOUR_* placeholders
  3. Accidentally committing secrets, API keys, or tokens

Before you open the PR, run locally:
  ./scripts/validate-template.sh

If that passes, fill this out and request review.
=======================================================
-->

## 1. What problem does this solve?

<!-- Be specific. One or two sentences. Link to the real-world failure
or frustration that triggered this change. -->

## 2. Why is this universal and not user-specific?

<!-- Would a new COS user benefit from this? Or is it only useful for
the contributor's specific workflow? If the answer is "only for me",
this probably doesn't belong in the shared repo. Keep it local. -->

## 3. What did you generalize? What placeholders did you add?

<!-- List every Cameron-specific / Einstein-specific / Mike-specific
string you replaced with a YOUR_* placeholder. If the answer is
"nothing", double-check — almost every template from a real user
needs at least some generalization. -->

## 4. What could break for other users?

<!-- Be honest. If this touches /gm, /wrap, or any auto-updated template,
other agents will pull this change during their next morning briefing.
What's the worst-case blast radius if you're wrong? -->

---

## Validation checklist

- [ ] Ran `./scripts/validate-template.sh` locally and it passed
- [ ] CHANGELOG.md updated with a new version entry
- [ ] No secrets, API keys, or tokens in the diff
- [ ] No personal names (replaced with placeholders or anonymized)
- [ ] No specific board IDs, Slack channel IDs, or internal URLs
- [ ] Tested the change against my own agent (not just written in theory)

---

## Deployment impact

<!-- Mark one: -->
- [ ] **Breaking** — existing agents will need manual migration
- [ ] **Non-breaking but noticeable** — agents will prompt user about the change
- [ ] **Transparent** — agents auto-pick-up the change with no user-facing difference
