/**
 * View navigation — hash routes: #projects, #about (home = no hash)
 */

const ROUTES = ["home", "projects", "about"];

function showView(name) {
  const route = ROUTES.includes(name) ? name : "home";
  document.documentElement.dataset.route = route;

  ROUTES.forEach((id) => {
    const el = document.getElementById(id);
    if (!el) return;
    const isActive = id === route;
    el.classList.toggle("view--active", isActive);
    el.setAttribute("aria-hidden", isActive ? "false" : "true");
  });
}

function routeFromHash() {
  const hash = window.location.hash.replace("#", "");
  return ROUTES.includes(hash) ? hash : "home";
}

document.addEventListener("click", (event) => {
  const trigger = event.target.closest("[data-nav]");
  if (!trigger) return;

  const target = trigger.dataset.nav;
  if (!ROUTES.includes(target)) return;

  event.preventDefault();

  const nextHash = target === "home" ? "" : `#${target}`;
  if (window.location.hash !== nextHash) {
    window.location.hash = nextHash;
  } else {
    showView(target);
  }
});

window.addEventListener("hashchange", () => {
  showView(routeFromHash());
});

showView(routeFromHash());
