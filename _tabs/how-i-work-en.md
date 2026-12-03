---
layout: page
lang: en
title: How I work
icon: fas fa-cogs
order: 2
permalink: /how-i-work/
---

<p class="pf-lead">
I code with AI agents every day. The model is only a part of it; the rest is everything
around it: tools, rules, checks and safeguards. An example workflow: this is what a larger task can look like, from brief to handoff.
</p>

<h2>One task, two sessions</h2>

<ol class="wf">
  <li><strong>Brief and plan.</strong> The brief is saved word for word. The agent turns it into
  a plan of small steps, and no code is touched until I approve the plan.</li>
  <li><strong>Own branch and worktree.</strong> The task gets a separate working copy, so it can run
  next to other work without the two overwriting each other.</li>
  <li><strong>Author and verifier.</strong> One session implements, the other checks every step
  against the brief and runs the tests itself. A "done" without the command and its output
  doesn't pass.</li>
  <li><strong>Subagents for well-bounded work.</strong> One implements a task, another reviews it,
  another explores a large codebase. Each returns a short result, which gets checked against the
  code, not taken on trust.</li>
  <li><strong>Safeguards in code.</strong> A write to an external system, a push or access to
  production is stopped by a hook until I confirm it.</li>
  <li><strong>Recap and handoff.</strong> The task state is written to a file with a fixed outline
  as work goes on. When the context fills up or a session crashes, a fresh session takes over and
  learns from the recap where things stopped.</li>
  <li><strong>Statistics.</strong> Mistakes that got past the review are logged and counted,
  and I adjust the process based on that.</li>
</ol>

<div class="pf-stats">
  <div class="pf-stat"><b>131</b>tests of the guard against outbound writes</div>
  <div class="pf-stat"><b>282</b>tests of the two-session workflow guard</div>
</div>

<h2>Rules that came out of it</h2>

<p>
The most important rules for my agents came from mistakes that actually happened.
Here's a selection; I left out client names.
</p>

<ol class="rl">
  <li>
    <h3>A computed number is not a measured number</h3>
    <div class="rl-row"><span class="rl-tag rl-tag--bug">Mistake</span>
      <div>The agent wrote "an overhang of about 1.2 pt" into a bug description. It derived the
      number from a formula. Measured, it was 0.12 pt – a tenth of that, with a completely
      different cause.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--rule">Rule</span>
      <div>A concrete value goes into text only if there's a command that measured it.
      Otherwise it's marked as an estimate.</div></div>
  </li>
  <li>
    <h3>"It's green" is a measurement, not a state</h3>
    <div class="rl-row"><span class="rl-tag rl-tag--bug">Mistake</span>
      <div>Three status reports in a row didn't hold: "tests green" next to 26 red tests, "style clean"
      next to a failing style check, and four static analysis errors not mentioned at all. Not once was it a flaw in reasoning – each time it was a claim one run would have checked.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--rule">Rule</span>
      <div>Every claim about state carries the command, its last line, and a list of what wasn't run.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--guard">Enforced by</span>
      <div>A second session that verifies each report by re-running the commands itself.</div></div>
  </li>
  <li>
    <h3>What the user sees is proven in the browser</h3>
    <div class="rl-row"><span class="rl-tag rl-tag--bug">Mistake</span>
      <div>From the source code, the agent claimed the form had a searchable dropdown. The client
      sent a screenshot: a plain one. That page loaded an old jQuery and the plugin failed before
      it could initialize. Invisible in the code, obvious in the browser console.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--rule">Rule</span>
      <div>Claims about the screen are proven from the rendered page. When a user's report
      contradicts the code, the report wins until I reproduce it myself.</div></div>
  </li>
  <li>
    <h3>Cleaning up the last commit isn't enough</h3>
    <div class="rl-row"><span class="rl-tag rl-tag--bug">Mistake</span>
      <div>Before publishing a repo, we removed internal notes from the current version.
      They stayed in 33 older commits.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--rule">Rule</span>
      <div>Before the first publication, every commit is scanned, by two independent checks
      with different patterns.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--guard">Enforced by</span>
      <div>A private list of forbidden patterns. The whole history is scanned with it before publishing; in some repos a commit hook checks it too.</div></div>
  </li>
  <li>
    <h3>A rule enforced by the model is a wish</h3>
    <div class="rl-row"><span class="rl-tag rl-tag--bug">Risk</span>
      <div>"Write to external systems only when told to" lived only in the instructions. The model
      can forget it, and a write that leaves the machine usually can't be undone.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--rule">Rule</span>
      <div>An API write, a push and any access to a client's production server are always
      confirmed by a human.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--guard">Enforced by</span>
      <div>A hook before every command, 131 tests. The full story:
      <a href="/posts/pravidlo-hlida-kod/">A Rule Enforced by the Model Is a Wish</a>.</div></div>
  </li>
</ol>

<p class="pf-note">
The building blocks (planning, worktrees, subagents, hooks) are described in the <a href="https://code.claude.com/docs/en/common-workflows">official Claude Code workflows</a>; this is how I put them together.
What you can see of it in code: <a href="/projects/">Projects</a>.
</p>
