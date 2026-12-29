(function () {
  // Same as the main site: open links to other sites and PDFs in a new tab,
  // and tell screen reader users it will.
  document.querySelectorAll('a[href^="http"], a[href*=".pdf"]:not([download])').forEach(function (a) {
    a.target = "_blank";
    a.rel = "noopener noreferrer";
    var note = document.createElement("span");
    note.className = "sr-only";
    note.textContent = " (opens in a new tab)";
    a.appendChild(note);
  });
})();
