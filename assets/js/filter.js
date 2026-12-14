(function () {
  "use strict";
  var grid = document.getElementById("app-grid");
  if (!grid) return;
  var cards = Array.prototype.slice.call(grid.querySelectorAll(".app-card"));
  var els = {
    q: document.getElementById("q"),
    category: document.getElementById("category"),
    age: document.getElementById("age"),
    pricing: document.getElementById("pricing"),
    sort: document.getElementById("sort"),
    clear: document.getElementById("clear"),
    count: document.getElementById("result-count"),
    empty: document.getElementById("empty-state")
  };
  var priceRank = { free: 0, 'in-app-purchase': 1, paid: 2, subscription: 3, netflix: 3 };

  function has(list, value) { return ("," + list + ",").indexOf("," + value + ",") !== -1; }

  function apply() {
    var q = els.q.value.trim().toLowerCase();
    var tokens = q ? q.split(/\s+/) : [];
    var cat = els.category.value, age = els.age.value, pricing = els.pricing.value;
    var visible = [];
    cards.forEach(function (card) {
      var ok = true;
      if (tokens.length) {
        // Every word of the query must appear somewhere in the searchable text.
        var haystack = card.dataset.title + " " + card.dataset.search;
        ok = tokens.every(function (t) { return haystack.indexOf(t) !== -1; });
      }
      if (ok && cat && !has(card.dataset.categories, cat)) ok = false;
      if (ok && age && !has(card.dataset.ageGroups, age)) ok = false;
      if (ok && pricing && card.dataset.pricing !== pricing) ok = false;
      card.hidden = !ok;
      if (ok) visible.push(card);
    });
    sortCards(visible, tokens);
    els.count.textContent = "Showing " + visible.length + " of " + cards.length + " apps";
    els.empty.hidden = visible.length !== 0;
    syncUrl(q, cat, age, pricing, els.sort.value);
  }

  function titleScore(card, tokens) {
    return tokens.reduce(function (score, t) {
      return score + (card.dataset.title.indexOf(t) !== -1 ? 1 : 0);
    }, 0);
  }

  function sortCards(visible, tokens) {
    var mode = els.sort.value;
    var sorted = visible.slice().sort(function (a, b) {
      // While searching, apps whose title matches come first (a title match
      // beats an app that merely mentions the word in its description).
      if (tokens && tokens.length) {
        var byTitle = titleScore(b, tokens) - titleScore(a, tokens);
        if (byTitle) return byTitle;
        return (b.dataset.featured - a.dataset.featured) || a.dataset.title.localeCompare(b.dataset.title);
      }
      if (mode === "title-asc") return a.dataset.title.localeCompare(b.dataset.title);
      if (mode === "title-desc") return b.dataset.title.localeCompare(a.dataset.title);
      if (mode === "newest") return b.dataset.date.localeCompare(a.dataset.date);
      if (mode === "youngest") return (+a.dataset.ageMin) - (+b.dataset.ageMin) || a.dataset.title.localeCompare(b.dataset.title);
      if (mode === "price") return (priceRank[a.dataset.pricing] - priceRank[b.dataset.pricing]) || a.dataset.title.localeCompare(b.dataset.title);
      // featured drops first, then title
      return (b.dataset.featured - a.dataset.featured) || a.dataset.title.localeCompare(b.dataset.title);
    });
    sorted.forEach(function (c) { grid.appendChild(c); });
  }

  function syncUrl(q, cat, age, pricing, sort) {
    var params = new URLSearchParams();
    if (q) params.set("q", q);
    if (cat) params.set("category", cat);
    if (age) params.set("age", age);
    if (pricing) params.set("pricing", pricing);
    if (sort && sort !== "featured") params.set("sort", sort);
    var qs = params.toString();
    history.replaceState(null, "", location.pathname + (qs ? "?" + qs : ""));
  }

  function fromUrl() {
    var p = new URLSearchParams(location.search);
    if (p.get("q")) els.q.value = p.get("q");
    ["category", "age", "pricing", "sort"].forEach(function (k) {
      var v = p.get(k);
      if (v && els[k]) els[k].value = v;
    });
  }

  [els.q, els.category, els.age, els.pricing, els.sort].forEach(function (el) {
    el.addEventListener("input", apply);
    el.addEventListener("change", apply);
  });
  els.clear.addEventListener("click", function () {
    els.q.value = ""; els.category.value = ""; els.age.value = ""; els.pricing.value = ""; els.sort.value = "featured";
    apply(); els.q.focus();
  });

  fromUrl();
  apply();
})();
