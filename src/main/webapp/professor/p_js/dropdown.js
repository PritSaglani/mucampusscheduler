/* ============================================================
   MU Campus Scheduler - profile dropdown behaviour
   Place at: WebContent/js/dropdown.js
   Needs markup with: .profile-menu > .profile-trigger + .profile-list
   ============================================================ */

document.addEventListener("DOMContentLoaded", function () {

    var menu    = document.querySelector(".profile-menu");
    var trigger = document.querySelector(".profile-trigger");

    if (!menu || !trigger) {
        return; // dropdown not present on this page
    }

    function openMenu() {
        menu.classList.add("open");
        trigger.setAttribute("aria-expanded", "true");
    }

    function closeMenu() {
        menu.classList.remove("open");
        trigger.setAttribute("aria-expanded", "false");
    }

    // Toggle on click
    trigger.addEventListener("click", function (e) {
        e.stopPropagation();
        if (menu.classList.contains("open")) {
            closeMenu();
        } else {
            openMenu();
        }
    });

    // Close when clicking anywhere outside
    document.addEventListener("click", function (e) {
        if (!menu.contains(e.target)) {
            closeMenu();
        }
    });

    // Close on Escape and return focus to the trigger
    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape" && menu.classList.contains("open")) {
            closeMenu();
            trigger.focus();
        }
    });

    // Confirm before logging out
    var logout = menu.querySelector(".logout");
    if (logout) {
        logout.addEventListener("click", function (e) {
            if (!confirm("Log out of MU Campus Scheduler?")) {
                e.preventDefault();
            }
        });
    }
});
