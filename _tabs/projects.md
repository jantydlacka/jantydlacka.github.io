---
layout: page
lang: cs
title: Projekty
icon: fas fa-code-branch
order: 1
---

<p class="pf-lead">
Projekty tu stojí ve dvojicích: stejný úkol, dvě řešení. Kde to šlo, je rozdíl změřený.
</p>

<h2>Jeden e-shop, dva backendy</h2>

<div class="pf-pair">
  <div class="pf-card">
    <div class="pf-kicker">PHP · Laravel 13 · Livewire · Filament</div>
    <h3><a href="https://github.com/jantydlacka/laravel-shop">laravel-shop</a></h3>
    <p>Malý e-shop: košík bez registrace, objednávky, administrace stavů.</p>
    <ul>
      <li>peníze v celých haléřích, nikdy float</li>
      <li>sklad pod zámkem řádku</li>
      <li>JSON API pro samostatného klienta</li>
    </ul>
  </div>
  <div class="pf-bridge" aria-hidden="true"><span>⇄</span></div>
  <div class="pf-card">
    <div class="pf-kicker">Node.js · TypeScript · Fastify · Kysely</div>
    <h3><a href="https://github.com/jantydlacka/node-shop">node-shop</a></h3>
    <p>Totéž JSON API znovu, v jiném jazyce. Stejné kódy, těla i hlášky; 46 okrajových rozdílů je popsaných a hlídaných.</p>
    <ul>
      <li>OpenAPI generované ze schémat</li>
      <li>mutační testy domény objednávek</li>
      <li>srovnání s Laravelem jedním příkazem</li>
    </ul>
  </div>
</div>

<pre class="pf-out"><span class="m"># node-shop: stejné požadavky na oba servery, porovnání odpovědí</span>
<span class="p">$</span> npm run parity
probes=537 differences=46 expected=46 unexpected=0 missing=0 mismatched=0 server_errors=0 <span class="ok">PASS</span></pre>

<div class="pf-stats">
  <div class="pf-stat"><b>10 → 1</b>laravel-shop: 10 procesů kupuje poslední kus naráz, vznikne právě 1 objednávka</div>
  <div class="pf-stat"><b>89,25 %</b>node-shop: mutation score domény objednávek</div>
</div>

<p class="pf-note">
Nečekaný rozdíl nebyl žádný.
Nad oběma backendy běží stejný klient
<a href="https://github.com/jantydlacka/shop-react">shop-react</a> (React, TypeScript) –
<a href="https://jantydlacka.github.io/shop-react/">vyzkoušejte demo</a>, okrajové případy
jako změna ceny nebo vyprodaný kus se v něm dají vyvolat tlačítkem.
</p>

<h2>Jeden CMS, dva frameworky</h2>

<div class="pf-pair">
  <div class="pf-card">
    <div class="pf-kicker">PHP 8.3 · Nette 3.3 · MySQL</div>
    <h3><a href="https://github.com/jantydlacka/cms-lite-nette">cms-lite-nette</a></h3>
    <p>Stránky, novinky a komponenty v Markdownu, administrace pro editory.</p>
    <ul>
      <li>porty a adaptéry: doména nezná databázi</li>
      <li>testy jednotkové, integrační i Playwright</li>
      <li>pokrytí testy 97 %</li>
    </ul>
  </div>
  <div class="pf-bridge" aria-hidden="true"><span>⇄</span></div>
  <div class="pf-card">
    <div class="pf-kicker">PHP 8.4 · Symfony 8.1 · PostgreSQL 18</div>
    <h3><a href="https://github.com/jantydlacka/symfony-cms">symfony-cms</a></h3>
    <p>CMS znovu, tentokrát přesně podle Symfony best practices.</p>
    <ul>
      <li>FrankenPHP + Caddy v Dockeru</li>
      <li>PHPStan na úrovni max</li>
      <li>PHPUnit v transakcích, Playwright</li>
    </ul>
  </div>
</div>

<p class="pf-note">
Stejná doména dvakrát ukáže, co je v návrhu moje a co diktuje framework.
</p>

<h2>Jeden úkol, dva modely</h2>

<div class="pf-pair">
  <div class="pf-card">
    <div class="pf-kicker">LLM · levnější</div>
    <h3>Claude Haiku</h3>
    <p>Vytáhnout šest údajů z dokumentu do JSONu: smlouvy, výpisy, skeny.</p>
  </div>
  <div class="pf-bridge" aria-hidden="true"><span>⇄</span></div>
  <div class="pf-card">
    <div class="pf-kicker">LLM · dražší</div>
    <h3>Claude Sonnet</h3>
    <p>Stejných 20 dokumentů, stejné dva prompty, hodnocení pole po poli.</p>
  </div>
</div>

<div class="pf-stats">
  <div class="pf-stat"><b>79/80</b>případů prošlo – remíza, sada je na rozhodnutí moc snadná</div>
  <div class="pf-stat"><b>≈ 16×</b>dražší Sonnet; ceník říká 20×, jenže Haiku víc přemýšlí</div>
  <div class="pf-stat"><b>0,47 $</b>za celý běh, strop se kontroluje před každým voláním</div>
</div>

<p class="pf-note">
Nástroj: <a href="https://github.com/jantydlacka/doc-extraction-eval">doc-extraction-eval</a> (Python).
Rozbor výsledku: <a href="/posts/eval-haiku-vs-sonnet/">Haiku, nebo Sonnet? Neodhaduj to, změř to</a>.
</p>

<h2>A jeden nástroj sólo</h2>

<div class="pf-card pf-solo">
  <div class="pf-kicker">Bash · Linux</div>
  <h3><a href="https://github.com/jantydlacka/mdbrowse">mdbrowse</a></h3>
  <p>Dvojklik na <code>.md</code> a soubor se otevře v prohlížeči, vykreslený jako na GitHubu.
  Jeden bashový skript, žádné závislosti, nic po síti. Cizí HTML v dokumentu před zobrazením vyčistí.</p>
</div>

<p class="pf-note">
Jak s těmi projekty pracuju s AI agenty a co je hlídá: <a href="/how-i-work/">Jak pracuju</a>.
</p>
