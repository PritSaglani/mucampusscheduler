(function () {
    "use strict";

    // Reload the page (through the servlet) when the date or time slot changes
    var form = document.getElementById("vcFilterForm");
    if (form) {
        form.addEventListener("change", function () { form.submit(); });
    }
})();
