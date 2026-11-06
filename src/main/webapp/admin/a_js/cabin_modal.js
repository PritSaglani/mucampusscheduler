document.addEventListener("DOMContentLoaded", function () {

    function openModal(modal) {
        modal.classList.add("is-open");
        modal.setAttribute("aria-hidden", "false");
        document.body.style.overflow = "hidden";
    }

    function closeModal(modal) {
        modal.classList.remove("is-open");
        modal.setAttribute("aria-hidden", "true");
        document.body.style.overflow = "";
    }

    // Open triggers
    document.querySelectorAll("[data-open-modal]").forEach(function (trigger) {
        trigger.addEventListener("click", function () {
            var modalId = trigger.getAttribute("data-open-modal");
            var modal = document.getElementById(modalId);
            if (!modal) return;

            // Edit modal: prefill faculty name + current location
            if (modalId === "editCabinModal") {
                var name = trigger.getAttribute("data-faculty-name") || "";
                var loc  = trigger.getAttribute("data-cabin-location") || "";
                document.getElementById("editFacultyName").value = name;
                document.getElementById("editCabinLocation").value = loc;
            }

            // Delete modal: prefill faculty name + confirmation text
            if (modalId === "deleteCabinModal") {
                var delName = trigger.getAttribute("data-faculty-name") || "";
                document.getElementById("deleteFacultyName").value = delName;
                document.getElementById("deleteFacultyNameDisplay").textContent = delName;
            }

            openModal(modal);
        });
    });

    // Close triggers (X button, cancel button)
    document.querySelectorAll("[data-close-modal]").forEach(function (btn) {
        btn.addEventListener("click", function () {
            var modal = btn.closest(".cabin-modal-overlay");
            if (modal) closeModal(modal);
        });
    });

    // Click on backdrop closes modal
    document.querySelectorAll(".cabin-modal-overlay").forEach(function (overlay) {
        overlay.addEventListener("click", function (e) {
            if (e.target === overlay) closeModal(overlay);
        });
    });

    // Escape key closes any open modal
    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape") {
            document.querySelectorAll(".cabin-modal-overlay.is-open").forEach(closeModal);
        }
    });

});
