(function () {
    "use strict";

    // Reload the page (through the servlet) when the date or time slot changes
    var form = document.getElementById("vcFilterForm");
    if (form) {
        form.addEventListener("change", function () { form.submit(); });
    }

    // Confirm popup for booking
    var modal = document.getElementById("vcModal");
    if (!modal) return;

    function open(btn) {
        var room = btn.getAttribute("data-room");
        var kind = btn.getAttribute("data-kind");

        document.getElementById("vcModalTitle").textContent = "Book " + room;
        document.getElementById("vcModalText").textContent = "Do you want to book this " + kind + "?";

        var rows = [["Location", room], ["Floor", modal.dataset.floor],
                    ["Date", modal.dataset.when], ["Time", modal.dataset.time]];
        var dl = document.getElementById("vcModalDetails");
        dl.innerHTML = "";
        rows.forEach(function (r) {
            var dt = document.createElement("dt"), dd = document.createElement("dd");
            dt.textContent = r[0]; dd.textContent = r[1];
            dl.appendChild(dt); dl.appendChild(dd);
        });

        document.getElementById("vcRoomId").value = room;     // servlet reads this

        modal.classList.add("open");
        modal.setAttribute("aria-hidden", "false");
        document.getElementById("vcModalConfirm").focus();
    }

    function close() {
        modal.classList.remove("open");
        modal.setAttribute("aria-hidden", "true");
    }

    document.querySelectorAll(".vc-room.free").forEach(function (b) {
        b.addEventListener("click", function () { open(b); });
    });
    modal.addEventListener("click", function (e) {
        if (e.target === modal || e.target.closest("[data-vc-close]")) close();
    });
    document.addEventListener("keydown", function (e) { if (e.key === "Escape") close(); });

    // stop a double click from booking twice
    modal.querySelector("form").addEventListener("submit", function () {
        document.getElementById("vcModalConfirm").disabled = true;
    });
})();
