---
layout: page
lang: en
title: Projects
icon: fas fa-code-branch
order: 1
permalink: /projects/
---

<p class="pf-lead">
The projects here come in pairs: one task, two solutions. Where it was possible, the difference is measured.
</p>

<h2>One shop, two backends</h2>

<div class="pf-pair">
  <div class="pf-card">
    <div class="pf-kicker">PHP · Laravel 13 · Livewire · Filament</div>
    <h3><a href="https://github.com/jantydlacka/laravel-shop">laravel-shop</a></h3>
    <p>A small shop: guest checkout, orders, an admin for order states.</p>
    <ul>
      <li>money in whole hellers (Czech cents), never a float</li>
      <li>stock taken under a row lock</li>
      <li>a JSON API for a separate client</li>
    </ul>
  </div>
  <div class="pf-bridge" aria-hidden="true"><span>⇄</span></div>
  <div class="pf-card">
    <div class="pf-kicker">Node.js · TypeScript · Fastify · Kysely</div>
    <h3><a href="https://github.com/jantydlacka/node-shop">node-shop</a></h3>
    <p>The same JSON API again, in another language. Same status codes, bodies and messages; 46 edge-case differences are documented and checked.</p>
    <ul>
      <li>OpenAPI generated from the schemas</li>
      <li>mutation testing of the order domain</li>
      <li>compared with Laravel in a single command</li>
    </ul>
  </div>
</div>

<pre class="pf-out"><span class="m"># node-shop: the same requests to both servers, answers compared</span>
<span class="p">$</span> npm run parity
probes=537 differences=46 expected=46 unexpected=0 missing=0 mismatched=0 server_errors=0 <span class="ok">PASS</span></pre>

<div class="pf-stats">
  <div class="pf-stat"><b>10 → 1</b>laravel-shop: 10 processes buy the last piece at once, exactly 1 order is created</div>
  <div class="pf-stat"><b>89.25 %</b>node-shop: mutation score of the order domain</div>
</div>

<p class="pf-note">
None of the differences was unexpected.
Both backends serve the same client,
<a href="https://github.com/jantydlacka/shop-react">shop-react</a> (React, TypeScript) –
<a href="https://jantydlacka.github.io/shop-react/">try the demo</a>; edge cases such as a price
change or a sold-out item can be triggered with a button.
</p>

<h2>One CMS, two frameworks</h2>

<div class="pf-pair">
  <div class="pf-card">
    <div class="pf-kicker">PHP 8.3 · Nette 3.3 · MySQL</div>
    <h3><a href="https://github.com/jantydlacka/cms-lite-nette">cms-lite-nette</a></h3>
    <p>Pages, news and components in Markdown, with an administration for editors.</p>
    <ul>
      <li>ports and adapters: the domain doesn't know the database</li>
      <li>unit, integration and Playwright tests</li>
      <li>97 % test coverage</li>
    </ul>
  </div>
  <div class="pf-bridge" aria-hidden="true"><span>⇄</span></div>
  <div class="pf-card">
    <div class="pf-kicker">PHP 8.4 · Symfony 8.1 · PostgreSQL 18</div>
    <h3><a href="https://github.com/jantydlacka/symfony-cms">symfony-cms</a></h3>
    <p>A CMS again, this time strictly following Symfony best practices.</p>
    <ul>
      <li>FrankenPHP + Caddy in Docker</li>
      <li>PHPStan at level max</li>
      <li>PHPUnit in transactions, Playwright</li>
    </ul>
  </div>
</div>

<p class="pf-note">
The same domain built twice shows which parts of the design are mine and which come from the framework.
</p>

<h2>One task, two models</h2>

<div class="pf-pair">
  <div class="pf-card">
    <div class="pf-kicker">LLM · cheaper</div>
    <h3>Claude Haiku</h3>
    <p>Pull six fields from a document into JSON: contracts, statements, scans.</p>
  </div>
  <div class="pf-bridge" aria-hidden="true"><span>⇄</span></div>
  <div class="pf-card">
    <div class="pf-kicker">LLM · pricier</div>
    <h3>Claude Sonnet</h3>
    <p>The same 20 documents, the same two prompts, graded field by field.</p>
  </div>
</div>

<div class="pf-stats">
  <div class="pf-stat"><b>79/80</b>cases passed – a draw, the set is too easy to decide</div>
  <div class="pf-stat"><b>≈ 16×</b>pricier Sonnet; the price list says 20×, but Haiku thinks more</div>
  <div class="pf-stat"><b>$0.47</b>for the whole run, with a cap checked before every call</div>
</div>

<p class="pf-note">
Tool: <a href="https://github.com/jantydlacka/doc-extraction-eval">doc-extraction-eval</a> (Python).
The analysis: <a href="/posts/eval-haiku-vs-sonnet/">Haiku or Sonnet? Don't Guess, Measure</a>.
</p>

<h2>And one tool solo</h2>

<div class="pf-card pf-solo">
  <div class="pf-kicker">Bash · Linux</div>
  <h3><a href="https://github.com/jantydlacka/mdbrowse">mdbrowse</a></h3>
  <p>Double-click a <code>.md</code> file and it opens in the browser, rendered like on GitHub.
  One bash script, no dependencies, nothing over the network. Untrusted HTML in a document is sanitized before it's shown.</p>
</div>

<p class="pf-note">
How I work on these projects with AI agents, and what keeps them in check: <a href="/how-i-work/">How I work</a>.
</p>
