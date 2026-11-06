(function () {
    "use strict";

    var modal = document.getElementById("brModal");
    if (!modal) return;

    var confirmBtn = document.getElementById("brConfirm");

    function open(btn) {
        var row = btn.closest("tr");
        var approve = btn.getAttribute("data-action") === "approve";
        var who = row.dataset.prof ? row.dataset.prof + " (" + row.dataset.per + ")" : row.dataset.per;

        document.getElementById("brModalTitle").textContent = approve ? "Approve this request?" : "Cancel this request?";
        document.getElementById("brModalText").textContent = approve
            ? "The hall will be booked for the professor."
            : "The request will be deleted and cannot be undone.";

        var rows = [["Auditorium", row.dataset.hall], ["Professor", who],
                    ["Date", row.dataset.datelabel], ["Time", row.dataset.slotlabel]];
        var dl = document.getElementById("brModalDetails");
        dl.innerHTML = "";
        rows.forEach(function (r) {
            var dt = document.createElement("dt"), dd = document.createElement("dd");
            dt.textContent = r[0]; dd.textContent = r[1];
            dl.appendChild(dt); dl.appendChild(dd);
        });

        // values the servlet reads
        document.getElementById("brAction").value = approve ? "approve" : "cancel";
        document.getElementById("brPer").value = row.dataset.per;
        document.getElementById("brAud").value = row.dataset.aud;
        document.getElementById("brDate").value = row.dataset.date;
        document.getElementById("brSlot").value = row.dataset.slot;

        confirmBtn.textContent = approve ? "Yes, approve" : "Yes, cancel request";
        confirmBtn.className = "br-btn " + (approve ? "br-approve" : "br-cancel");
        confirmBtn.disabled = false;

        modal.classList.add("open");
        modal.setAttribute("aria-hidden", "false");
        confirmBtn.focus();
    }

    function close() {
        modal.classList.remove("open");
        modal.setAttribute("aria-hidden", "true");
    }

    document.querySelectorAll(".br-actions .br-btn").forEach(function (b) {
        b.addEventListener("click", function () { open(b); });
    });
    modal.addEventListener("click", function (e) {
        if (e.target === modal || e.target.closest("[data-br-close]")) close();
    });
    document.addEventListener("keydown", function (e) { if (e.key === "Escape") close(); });

    // stop a double click from sending twice
    document.getElementById("brForm").addEventListener("submit", function () {
        confirmBtn.disabled = true;
    });

    // hide the notice after a few seconds
    var notice = document.querySelector(".br-notice");
    if (notice) setTimeout(function () { notice.style.display = "none"; }, 5000);
})();
