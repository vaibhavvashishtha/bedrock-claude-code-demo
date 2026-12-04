Update the upGrad AI-Native Full-Stack course materials to add an optional instructor demo: **Claude Code on
Amazon Bedrock**. If the `upgrad-session-prep` skill is available, use it.

## Inputs

- Deck: [PASTE DECK LINK OR PATH]
- Instructor notes / run sheet: [PASTE LINK OR PATH]
- Learner lab guides: [PASTE LINKS OR PATHS]
- The demo kit, which is the source of truth for every fact below: `~/Repositories/bedrock-claude-code-demo/`
  (`README.md` is the runbook, `claude-bedrock.sh` is the launcher). Read both before changing anything.

## The message

The class runs Claude Code through the Ubuntu lab's OpenRouter key. Bedrock is a separate, five-minute demo
showing that moving the same Claude Code, on the same repo, to a company's own cloud account is a
configuration change. The repo, CLAUDE.md, hooks, task cards and scope checks don't change. Only four
environment variables do.

## Rules

- Learner materials stay on the OpenRouter path. Don't add Bedrock or AWS setup steps to the learner lab
  guides or to the lab repos (`c1-spec-boundaries-lab`, `ls1-payments-lab`). Those repos must not mention
  Bedrock or AWS at all.
- Bedrock goes only into the deck (a short demo section), the instructor notes, and the demo kit.
- Never put access keys, account IDs or screenshots showing keys into any material.
- Match the deck's existing layout, fonts, colours and tone. Keep slide text short; detail goes in the
  speaker notes.

## Deck changes

Add three slides right after the section where Claude Code gets connected (find it; tell me where you put
them):

1. **"Same Claude Code, your cloud"**: a simple diagram. Claude Code in the repo (CLAUDE.md, hooks, task
   cards) on the left, two backends on the right: OpenRouter (this class) and Amazon Bedrock (a company's own
   cloud account). Caption: "Where the model runs is a deployment decision."
2. **"The whole switch"**: these four lines as code, nothing else on the slide:
   ```bash
   export CLAUDE_CODE_USE_BEDROCK=1
   export AWS_REGION=us-east-1
   export ANTHROPIC_MODEL=us.anthropic.claude-sonnet-4-6
   unset ANTHROPIC_BASE_URL ANTHROPIC_AUTH_TOKEN ANTHROPIC_API_KEY
   ```
   Then `/status` shows Amazon Bedrock as the provider.
3. **"Why companies choose it, and what to watch"**: two columns.
   - Why: billing, IAM permissions and audit stay in the company's own cloud account; data stays with that
     provider; there's a model catalog.
   - Watch: Anthropic asks for use case details once per account before the first call; permissions may
     allow only some inference profiles (in our lab, US works and global is denied); pin every model alias
     to an allowed model.

Speaker notes for each slide: what to say (two or three sentences), what to click, and timing (5 minutes
for all three, including the live demo).

## Instructor notes changes

Add a "Bedrock demo (optional, 5 min)" section with:

- Before class: start the AWS lab; check the Bedrock playground with US Anthropic Claude Sonnet 4.6; paste
  the keys into a VM terminal tab before sharing the screen.
- The four demo steps from the kit's README: plain `claude` + `/status` (OpenRouter), show the launcher,
  `~/claude-bedrock.sh` + `/status` (Bedrock), and the same task-card question in the same repo.
- The fallbacks table from the kit (AccessDenied on the global profile, use case form, missing keys, new keys
  after a restart, lab cleaned up).
- The lab's limits: Stop cleans up the AWS account, including the use case submission; it auto-stops after
  8 hours; there's a $10 budget.
- A fallback for when the AWS lab is unavailable: show the three slides and the playground screenshot
  instead of running it live.

## When you finish

Don't share or publish anything. Give me:

1. Every slide added or changed (number and title) and every section added to the notes.
2. Anything you had to guess, for example where in the deck the setup section is.
3. Any place where the materials contradict the demo kit.
