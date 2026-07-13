/**
 * About Me scroll arrow — Phase 5
 */

(function () {
  const ROUTE_ABOUT = "about";
  const BOTTOM_THRESHOLD = 50;

  const about = document.getElementById("about");
  const scrollHint = about?.querySelector(".scroll-hint");
  const scrollStopper = document.getElementById("about-scroll-stopper");

  let isAtBottom = false;

  function isAboutActive() {
    return document.documentElement.dataset.route === ROUTE_ABOUT;
  }

  function checkAtBottom() {
    if (scrollStopper) {
      const rect = scrollStopper.getBoundingClientRect();
      return rect.top <= window.innerHeight + BOTTOM_THRESHOLD;
    }

    if (!about) return false;
    const rect = about.getBoundingClientRect();
    return rect.bottom <= window.innerHeight + BOTTOM_THRESHOLD;
  }

  function setArrowDirection(atBottom) {
    if (!scrollHint) return;

    isAtBottom = atBottom;
    scrollHint.classList.toggle("scroll-hint--up", atBottom);
    scrollHint.setAttribute("aria-label", atBottom ? "Scroll up" : "Scroll down");
  }

  function updateArrowState() {
    if (!scrollHint || !isAboutActive()) return;
    setArrowDirection(checkAtBottom());
  }

  function scrollAboutUp() {
    if (!about) return;
    window.scrollTo({ top: about.offsetTop, behavior: "smooth" });
  }

  function scrollAboutDown() {
    if (scrollStopper) {
      scrollStopper.scrollIntoView({ behavior: "smooth", block: "end" });
      return;
    }

    window.scrollBy({ top: window.innerHeight * 0.85, behavior: "smooth" });
  }

  function onScrollHintClick() {
    if (isAtBottom) scrollAboutUp();
    else scrollAboutDown();
  }

  function resetAboutScroll() {
    window.scrollTo(0, 0);
    setArrowDirection(false);
  }

  scrollHint?.addEventListener("click", onScrollHintClick);

  window.addEventListener("scroll", updateArrowState, { passive: true });
  window.addEventListener("resize", updateArrowState);

  window.addEventListener("hashchange", () => {
    const hash = window.location.hash.replace("#", "");
    if (hash !== ROUTE_ABOUT) resetAboutScroll();
    else {
      setArrowDirection(false);
      updateArrowState();
    }
  });

  if (isAboutActive()) updateArrowState();
})();
