// ===================================================
// dropdown.js
// Handles: admin dropdown open/close toggle
// Include on every page, after dropdown.jsp markup.
// ===================================================

document.addEventListener("DOMContentLoaded", function () {
  var adminInfo = document.getElementById("adminInfo");
  var adminDropdown = document.getElementById("adminDropdown");

  function openAdminDropdown() {
    adminDropdown.classList.add("show");
    adminInfo.classList.add("active");
  }

  function closeAdminDropdown() {
    adminDropdown.classList.remove("show");
    adminInfo.classList.remove("active");
  }

  if (adminInfo && adminDropdown) {
    adminInfo.addEventListener("click", function (e) {
      if (adminDropdown.contains(e.target)) {
        return;
      }
      if (adminDropdown.classList.contains("show")) {
        closeAdminDropdown();
      } else {
        openAdminDropdown();
      }
    });

    adminDropdown.addEventListener("click", function (e) {
      e.stopPropagation();
    });

    document.addEventListener("click", function (e) {
      if (!adminInfo.contains(e.target)) {
        closeAdminDropdown();
      }
    });
  }
});
