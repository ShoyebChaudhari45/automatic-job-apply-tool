// Light / dark theme: follows the system until the user picks one, then remembers it on this browser.
(function () {
  const KEY = "fp-theme";
  const root = document.documentElement;
  let saved = null;
  try { saved = localStorage.getItem(KEY); } catch (e) { /* storage blocked: follow the system */ }
  if (saved === "light" || saved === "dark") root.dataset.theme = saved;

  const sun = '<svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="4"/><path d="M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4"/></svg>';
  const moon = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M21 12.8A9 9 0 1 1 11.2 3a7 7 0 0 0 9.8 9.8z"/></svg>';

  const isDark = () => root.dataset.theme
    ? root.dataset.theme === "dark"
    : matchMedia("(prefers-color-scheme: dark)").matches;

  function paint(btn) {
    const dark = isDark();
    btn.innerHTML = dark ? sun : moon;
    btn.setAttribute("aria-label", dark ? "Switch to light theme" : "Switch to dark theme");
    btn.title = btn.getAttribute("aria-label");
  }

  document.addEventListener("DOMContentLoaded", () => {
    let btn = document.getElementById("themeBtn");
    if (!btn) {
      btn = document.createElement("button");
      btn.id = "themeBtn";
      btn.className = "theme-btn theme-float";
      document.body.appendChild(btn);
    }
    btn.type = "button";
    paint(btn);
    btn.addEventListener("click", () => {
      const next = isDark() ? "light" : "dark";
      root.dataset.theme = next;
      try { localStorage.setItem(KEY, next); } catch (e) { /* not remembered */ }
      paint(btn);
    });
    matchMedia("(prefers-color-scheme: dark)").addEventListener("change", () => paint(btn));
  });
})();
