(function () {
    "use strict";

    // Request sent: show the alert once, then clean the address bar so a refresh does not repeat it
    var params = new URLSearchParams(window.location.search);
    if (params.get("sent") === "1") {
        params.delete("sent");
        history.replaceState(null, "", window.location.pathname + "?" + params.toString());
        alert("Request has been sent successfully!");
    }

    // Reload the page (through the servlet) when the date or time slot changes
    var filterForm = document.getElementById("auFilterForm");
    if (filterForm) {
        filterForm.addEventListener("change", function () { filterForm.submit(); });
    }

    // Request popup
    var modal = document.getElementById("auModal");
    if (!modal) return;

    var reason = document.getElementById("auReason");
    var error = document.getElementById("auModalError");

    function open(btn) {
        var id = btn.getAttribute("data-id");
        var name = btn.getAttribute("data-name");

        document.getElementById("auModalTitle").textContent = "Request " + name + " (" + id + ")";

        var rows = [["Location", name + " (" + id + ")"], ["Date", modal.dataset.when], ["Time", modal.dataset.time]];
        var dl = document.getElementById("auModalDetails");
        dl.innerHTML = "";
        rows.forEach(function (r) {
            var dt = document.createElement("dt"), dd = document.createElement("dd");
            dt.textContent = r[0]; dd.textContent = r[1];
            dl.appendChild(dt); dl.appendChild(dd);
        });

        document.getElementById("auAudId").value = id;     // servlet reads this
        reason.value = "";
        error.hidden = true;

        modal.classList.add("open");
        modal.setAttribute("aria-hidden", "false");
        reason.focus();
    }

    function close() {
        modal.classList.remove("open");
        modal.setAttribute("aria-hidden", "true");
    }

    document.querySelectorAll(".au-room.free").forEach(function (b) {
        b.addEventListener("click", function () { open(b); });
    });
    modal.addEventListener("click", function (e) {
        if (e.target === modal || e.target.closest("[data-au-close]")) close();
    });
    document.addEventListener("keydown", function (e) { if (e.key === "Escape") close(); });

    // the reason must not be empty; stop a double click from sending twice
    document.getElementById("auRequestForm").addEventListener("submit", function (e) {
        if (reason.value.trim() === "") {
            e.preventDefault();
            error.hidden = false;
            reason.focus();
            return;
        }
        document.getElementById("auSend").disabled = true;
    });
})();
