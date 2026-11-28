(() => {
  const button = document.querySelector("#theme-toggle");
  const html = document.documentElement;
  const system = matchMedia("(prefers-color-scheme: dark)");
  let choice;
  try { choice = localStorage.getItem("site-appearance"); } catch {}
  if (choice !== "dark" && choice !== "light") choice = null;
  function update() {
    if (choice) html.dataset.mode = choice;
    else delete html.dataset.mode;
    button.setAttribute("aria-pressed", String((choice || (system.matches ? "dark" : "light")) === "dark"));
  }
  button.hidden = false;
  button.addEventListener("click", () => {
    choice = (choice || (system.matches ? "dark" : "light")) === "dark" ? "light" : "dark";
    try { localStorage.setItem("site-appearance", choice); } catch {}
    update();
  });
  system.addEventListener("change", update);
  update();
})();
