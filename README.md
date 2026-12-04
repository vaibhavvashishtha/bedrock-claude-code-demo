# Claude Code on Amazon Bedrock: a 5-minute instructor demo

A separate, optional demo. The class itself runs Claude Code through the Ubuntu lab's OpenRouter key; the lab
repos (`c1-spec-boundaries-lab`, `ls1-payments-lab`) stay that way. This demo shows that moving the same
Claude Code, on the same repo, to an enterprise cloud backend is a configuration change, not a rewrite.

**The point to land:** the assistant, the repo, CLAUDE.md, the hooks and the task cards don't change. Only
four environment variables do.

## What you need

| | Where |
|---|---|
| Ubuntu VM (web desktop) | Nuvepro: *Ubuntu with Claude Comp* → Start → Ubuntu VM → Web desktop |
| AWS lab running | Nuvepro: *AWS account with Claude* → Start. Keys are under **Access Details** (`accessId`, `accessKey`) |
| Anthropic use case submitted | Bedrock console → Model catalog. If a banner asks for use case details, submit them (once per account) |
| `claude-bedrock.sh` | This folder. Copy it to the VM, `chmod +x claude-bedrock.sh` |

## Before class (2 minutes)

1. Start the AWS lab. In the console (lab page → **Jump to Console** → **OPEN CONSOLE**), open
   **Bedrock → Playground**, choose **Anthropic → Claude Sonnet 4.6 → US Anthropic Claude Sonnet 4.6**, and
   send "Reply with exactly: Bedrock test OK". If it answers, the account is ready.
2. On the VM, in a new terminal tab, paste the keys (they stay in that tab only):
   ```bash
   read -rp  'accessId: '  AWS_ACCESS_KEY_ID
   read -rsp 'accessKey: ' AWS_SECRET_ACCESS_KEY; echo
   export AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY
   ```
   Do this before you share your screen: the accessId is visible while you paste it.

## The demo (5 minutes)

**1 · Today's setup.** In the c1 repo, run plain `claude`, then `/status`.
Point at the base URL `https://openrouter.ai/api`. `/exit`.

**2 · The whole switch.** Open `claude-bedrock.sh` and show the four lines that matter:

```bash
export CLAUDE_CODE_USE_BEDROCK=1
export AWS_REGION=us-east-1
export ANTHROPIC_MODEL=us.anthropic.claude-sonnet-4-6
unset ANTHROPIC_BASE_URL ANTHROPIC_AUTH_TOKEN ANTHROPIC_API_KEY
```

The rest pins the other model aliases to the same model and uses its own settings folder, so the
OpenRouter setup is untouched.

**3 · Same assistant, new backend.** In the same repo:

```bash
~/claude-bedrock.sh
```

Run `/status`: the provider is now **Amazon Bedrock**, region us-east-1, model
`us.anthropic.claude-sonnet-4-6`. Ask the same kind of question as in class, for example
"Read tasks/T-101.md and tell me which files I may change." Same answer, same CLAUDE.md, same hook.

To prove which backend answered, without the interactive screen:

```bash
~/claude-bedrock.sh -p 'Read tasks/T-101.md and list the files I may change.' --allowedTools Read Glob \
  --output-format json | node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{const r=JSON.parse(s);console.log(r.result);console.log("model:",Object.keys(r.modelUsage).join(", "))})'
```

It ends with `model: us.anthropic.claude-sonnet-4-6` (Bedrock). Plain `claude` shows `claude-sonnet-4-6` (OpenRouter).

Tested on the lab VM on 4 Dec 2026: the one-line prompt answered in about 7 s; the T-101 question listed
`src/onboarding/start.ts`, `src/onboarding/types.ts` and `tests/start.test.ts` in 2 turns; plain `claude`
still went through OpenRouter afterwards.

**4 · The enterprise story.** Back in the AWS console: billing, IAM permissions and the model catalog are
in the company's own cloud account. That is why companies pick this route.

**Say:** "Nothing about how you work changed. The task card, the scope check, the hook and CLAUDE.md are
the same. Where the model runs is a deployment decision, made with four environment variables."

## What can go wrong

| You see | Why, and what to do |
|---|---|
| `AccessDeniedException` … `global.anthropic…` or `bedrock:::foundation-model` | The lab only allows the **US** inference profile. Keep `ANTHROPIC_MODEL=us.anthropic.claude-sonnet-4-6` (the script does). |
| A 403 or "use case details" message | The account hasn't submitted Anthropic's use case form, or the lab was cleaned up since. Submit it again in the Bedrock console. |
| `Paste the lab accessId first` | The keys aren't in this terminal tab. Paste them again (Before class, step 2). |
| Credentials suddenly fail | The lab restarted with new keys. Copy them again from Access Details. |
| Lab gone or empty | **Stop cleans up the AWS account**, and it stops itself after 8 hours. Start it again, then redo Before class. |

## Limits of the AWS lab

- **Stop = cleanup.** Everything created in the account is deleted when the lab stops, including the use case
  submission, so check the playground after every start.
- **8-hour auto-stop**, and a **$10 budget** (the account is suspended above it). A demo uses cents.
- **Permissions:** Bedrock through the US inference profile works; the global profile, EC2 and Lightsail
  are blocked.
- **Keys:** shown on the lab page. Never commit them, paste them into a file, or show them on screen.
