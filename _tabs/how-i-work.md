---
layout: page
lang: cs
title: Jak pracuju
icon: fas fa-cogs
order: 2
---

<p class="pf-lead">
S AI agenty programuju každý den. Model je jen část, zbytek je všechno kolem něj:
nástroje, pravidla, kontroly a pojistky. Ukázkový workflow: takhle může vypadat
větší úkol od zadání po předávku.
</p>

<h2>Jeden úkol, dvě session</h2>

<ol class="wf">
  <li><strong>Zadání a plán.</strong> Zadání se uloží doslova. Agent z něj sestaví plán
  po malých krocích a do kódu se sahá, až když plán schválím.</li>
  <li><strong>Vlastní větev a worktree.</strong> Úkol dostane samostatnou pracovní kopii,
  takže může běžet vedle jiné práce a nic si nepřepisují.</li>
  <li><strong>Autor a ověřovatel.</strong> Jedna session implementuje, druhá každý krok kontroluje
  proti zadání a testy spouští sama. Hlášení „hotovo“ bez příkazu a jeho výstupu neprojde.</li>
  <li><strong>Subagenti na ohraničenou práci.</strong> Jeden task implementuje, jiný ho recenzuje,
  další prochází velký kód. Každý vrací krátký výsledek a ten se ověřuje proti kódu, ne přebírá.</li>
  <li><strong>Pojistky v kódu.</strong> Zápis do cizího systému, push a přístup na produkci
  zastaví hook a čeká na moje potvrzení.</li>
  <li><strong>Rekapitulace a předávka.</strong> Stav úkolu se průběžně zapisuje do souboru
  s pevnou osnovou. Když se kontext zaplní nebo session spadne, práci převezme čerstvá session
  a z rekapitulace ví, kde se skončilo.</li>
  <li><strong>Statistika.</strong> Chyby, které kontrola propustila, jdou do statistiky
  a podle ní upravuju postup.</li>
</ol>

<div class="pf-stats">
  <div class="pf-stat"><b>131</b>testů pojistky proti zápisům ven</div>
  <div class="pf-stat"><b>282</b>testů hlídače spolupráce dvou session</div>
</div>

<h2>Pravidla, která z toho vzešla</h2>

<p>
Nejdůležitější pravidla pro agenty vznikla z chyb, které se opravdu staly. Tady je výběr,
jména klientů jsem vynechal.
</p>

<ol class="rl">
  <li>
    <h3>Spočítané číslo není změřené číslo</h3>
    <div class="rl-row"><span class="rl-tag rl-tag--bug">Chyba</span>
      <div>Agent napsal do popisu chyby „přesah asi 1,2 pt“. Číslo si odvodil ze vzorce.
      Změřené vyšlo 0,12 pt – desetkrát míň a s úplně jinou příčinou.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--rule">Pravidlo</span>
      <div>Konkrétní hodnota smí do textu, jen když k ní existuje příkaz, který ji změřil.
      Jinak dostane značku odhadu.</div></div>
  </li>
  <li>
    <h3>„Je to zelené“ je měření, ne stav</h3>
    <div class="rl-row"><span class="rl-tag rl-tag--bug">Chyba</span>
      <div>Třikrát po sobě odešlo hlášení o stavu, které neplatilo: „testy zelené“ vedle 26 červených
      testů, „styl čistý“ vedle padající kontroly stylu a mlčky čtyři chyby statické analýzy. Ani jednou nešlo o chybu v úvaze – vždy o tvrzení, které stačilo jedním spuštěním ověřit.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--rule">Pravidlo</span>
      <div>Každý výrok o stavu nese příkaz, jeho poslední řádek a seznam toho, co se nespustilo.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--guard">Hlídá</span>
      <div>Druhá session, která hlášení ověřuje vlastním spuštěním.</div></div>
  </li>
  <li>
    <h3>Co vidí uživatel, dokládá prohlížeč</h3>
    <div class="rl-row"><span class="rl-tag rl-tag--bug">Chyba</span>
      <div>Agent podle zdrojáku tvrdil, že formulář má roletku s hledáním. Klient poslal screenshot: obyčejná
      roletka. Na té stránce se načítala stará verze jQuery a plugin spadl dřív, než začal.
      V kódu to vidět nebylo, v konzoli prohlížeče hned.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--rule">Pravidlo</span>
      <div>Tvrzení o obrazovce se dokládá z vykreslené stránky. Když hlášení uživatele odporuje
      kódu, platí hlášení, dokud ho sám nezreprodukuju.</div></div>
  </li>
  <li>
    <h3>Úklid jen v posledním commitu nestačí</h3>
    <div class="rl-row"><span class="rl-tag rl-tag--bug">Chyba</span>
      <div>Před zveřejněním repa jsme interní poznámky uklidili z aktuální verze.
      Ve 33 starších commitech zůstaly.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--rule">Pravidlo</span>
      <div>Před prvním zveřejněním se prochází každý commit, dvěma nezávislými kontrolami
      s různými vzory.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--guard">Hlídá</span>
      <div>Soukromý seznam zakázaných vzorů. Před zveřejněním se jím projde celá historie, v části rep ho hlídá i commit hook.</div></div>
  </li>
  <li>
    <h3>Pravidlo, které hlídá model, je přání</h3>
    <div class="rl-row"><span class="rl-tag rl-tag--bug">Riziko</span>
      <div>„Do cizích systémů zapisuj jen na pokyn“ stálo jen v instrukcích. Model na to může
      zapomenout a zápis ven většinou nejde vzít zpět.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--rule">Pravidlo</span>
      <div>Zápis přes API, push a jakýkoli přístup na produkci klienta vždy potvrzuje člověk.</div></div>
    <div class="rl-row"><span class="rl-tag rl-tag--guard">Hlídá</span>
      <div>Hook před každým příkazem, 131 testů. Celý příběh:
      <a href="/posts/pravidlo-hlida-kod/">Pravidlo, které hlídá model, je přání</a>.</div></div>
  </li>
</ol>

<p class="pf-note">
Stavební kameny (plán, worktree, subagenti, hooky) popisují <a href="https://code.claude.com/docs/en/common-workflows">oficiální workflow Claude Code</a>; tohle je jejich poskládání.
Co z toho je vidět v kódu: <a href="/projects/">Projekty</a>.
</p>
