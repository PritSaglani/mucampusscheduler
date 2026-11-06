(function () {
    "use strict";

    // Reload the page (through the servlet) when the date or time slot changes
    var filterForm = document.getElementById("aaFilterForm");
    if (filterForm) {
        filterForm.addEventListener("change", function () { filterForm.submit(); });
    }

    var modal = document.getElementById("aaModal");
    if (!modal) return;

    var reason = document.getElementById("aaReason");
    var reasonBox = document.getElementById("aaReasonBox");
    var error = document.getElementById("aaModalError");
    var confirmBtn = document.getElementById("aaConfirm");
    var mode = "book";

    function open(btn) {
        var id = btn.getAttribute("data-id");
        var name = btn.getAttribute("data-name");
        var by = btn.getAttribute("data-by");
        mode = btn.getAttribute("data-mode");
        var book = mode === "book";

        document.getElementById("aaModalTitle").textContent = (book ? "Book " : "Delete booking for ") + name + " (" + id + ")";
        document.getElementById("aaModalText").textContent = book
            ? "Write the reason and book this hall."
            : "This hall is booked by " + (by === "professor" ? "a professor" : "an admin") + ". Do you want to delete this booking?";

        var rows = [["Location", name + " (" + id + ")"], ["Date", modal.dataset.when], ["Time", modal.dataset.time]];
        var dl = document.getElementById("aaModalDetails");
        dl.innerHTML = "";
        rows.forEach(function (r) {
            var dt = document.createElement("dt"), dd = document.createElement("dd");
            dt.textContent = r[0]; dd.textContent = r[1];
            dl.appendChild(dt); dl.appendChild(dd);
        });

        document.getElementById("aaAction").value = mode;      // servlet reads this
        document.getElementById("aaAudId").value = id;         // and this

        reasonBox.style.display = book ? "block" : "none";     // the reason is only needed to book
        reason.disabled = !book;
        reason.value = "";
        error.hidden = true;

        confirmBtn.textContent = book ? "Book Auditorium" : "Delete booking";
        confirmBtn.className = "aa-btn" + (book ? "" : " aa-btn-danger");
        confirmBtn.disabled = false;

        modal.classList.add("open");
        modal.setAttribute("aria-hidden", "false");
        if (book) { reason.focus(); } else { confirmBtn.focus(); }
    }

    function close() {
        modal.classList.remove("open");
        modal.setAttribute("aria-hidden", "true");
    }

    document.querySelectorAll(".aa-room").forEach(function (b) {
        b.addEventListener("click", function () { open(b); });
    });
    modal.addEventListener("click", function (e) {
        if (e.target === modal || e.target.closest("[data-aa-close]")) close();
    });
    document.addEventListener("keydown", function (e) { if (e.key === "Escape") close(); });

    // booking needs a reason; stop a double click from sending twice
    document.getElementById("aaForm").addEventListener("submit", function (e) {
        if (mode === "book" && reason.value.trim() === "") {
            e.preventDefault();
            error.hidden = false;
            reason.focus();
            return;
        }
        confirmBtn.disabled = true;
    });
})();
