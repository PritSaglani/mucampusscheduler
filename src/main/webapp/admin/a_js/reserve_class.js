(function () {
    "use strict";

    // Re-load the page (through the servlet) when the day/date or time slot changes
    var form = document.getElementById("rcFilterForm");
    if (form) {
        form.addEventListener("change", function () { form.submit(); });
    }

    // Confirm popup for booking / deleting
    var modal = document.getElementById("rcModal");
    if (!modal) return;

    function open(btn) {
        var room = btn.getAttribute("data-room");
        var book = btn.getAttribute("data-mode") === "book";
        var kind = btn.getAttribute("data-kind");
        var by = btn.getAttribute("data-status") === "professor" ? "a professor" : "an admin";

        document.getElementById("rcModalTitle").textContent = book ? "Book " + room : "Delete booking for " + room;
        document.getElementById("rcModalText").textContent = book
            ? "Do you want to book this " + kind + "?"
            : "This " + kind + " is booked by " + by + ". Do you want to delete this booking?";

        var rows = [["Room", room], ["Floor", modal.dataset.floor], ["Type", modal.dataset.type],
                    [modal.dataset.whenLabel, modal.dataset.when], ["Time", modal.dataset.time]];
        var dl = document.getElementById("rcModalDetails");
        dl.innerHTML = "";
        rows.forEach(function (r) {
            var dt = document.createElement("dt"), dd = document.createElement("dd");
            dt.textContent = r[0]; dd.textContent = r[1];
            dl.appendChild(dt); dl.appendChild(dd);
        });

        document.getElementById("rcAction").value = book ? "book" : "delete";   // servlet reads this
        document.getElementById("rcRoomId").value = room;

        var ok = document.getElementById("rcModalConfirm");
        ok.textContent = book ? "Book Location" : "Delete booking";
        ok.className = "rc-btn" + (book ? "" : " rc-btn-danger");

        modal.classList.add("open");
        modal.setAttribute("aria-hidden", "false");
        ok.focus();
    }

    function close() {
        modal.classList.remove("open");
        modal.setAttribute("aria-hidden", "true");
    }

    document.querySelectorAll(".rc-room").forEach(function (b) {
        b.addEventListener("click", function () { open(b); });
    });
    modal.addEventListener("click", function (e) {
        if (e.target === modal || e.target.closest("[data-rc-close]")) close();
    });
    document.addEventListener("keydown", function (e) { if (e.key === "Escape") close(); });

    // Hide the success notice after a few seconds
    var toast = document.getElementById("rcToast");
    if (toast) setTimeout(function () { toast.classList.remove("show"); }, 3500);
})();
