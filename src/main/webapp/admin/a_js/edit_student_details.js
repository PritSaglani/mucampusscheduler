/* ===================================================
   edit_student_details.js
   Page-specific: form validation (adapted from
   register_student.js) + the delete-confirmation modal.
   Sidebar/dropdown behaviour live in sidebar.js / dropdown.js
=================================================== */

document.addEventListener("DOMContentLoaded", function () {

    /* ============ FORM VALIDATION ============ */

    var form = document.getElementById("editStudentForm");

    if (form) {
        var successBox = document.getElementById("formSuccess");

        // Each rule returns an error message string, or "" if valid.
        // Enrollment Number has no rule here - it is a locked, non-editable
        // field on this page (submitted separately as a hidden input).
        var rules = {
            firstName: function (v) { return v.trim().length === 0 ? "First name is required." : ""; },
            middleName: function () { return ""; },
            lastName: function (v) { return v.trim().length === 0 ? "Last name is required." : ""; },

            grNo: function (v) {
                if (v.trim().length === 0) return "GR number is required.";
                if (!/^\d+$/.test(v)) return "GR number must contain digits only.";
                if (v.length !== 6) return "GR number must be exactly 6 digits.";
                return "";
            },

            stream: function (v) { return v ? "" : "Please select a stream."; },
            studentClass: function (v) { return v.trim().length === 0 ? "Class is required." : ""; },
            batch: function (v) { return v.trim().length === 0 ? "Batch is required." : ""; },

            mobileNo: function (v) {
                if (v.trim().length === 0) return "Mobile number is required.";
                if (!/^\d+$/.test(v)) return "Mobile number must contain digits only.";
                if (v.length !== 10) return "Mobile number must be exactly 10 digits.";
                return "";
            },

            personalMail: function (v) {
                if (v.trim().length === 0) return "Personal email is required.";
                if (!/^[a-zA-Z0-9._%+-]+@gmail\.com$/.test(v)) return "Personal email must be a valid @gmail.com address.";
                return "";
            },

            universityMail: function (v) {
                if (v.trim().length === 0) return "University email is required.";
                if (!/^[a-zA-Z0-9._%+-]+@marwadiuniversity\.ac\.in$/.test(v)) return "University email must be a valid @marwadiuniversity.ac.in address.";
                return "";
            },

            dob: function (v) { return v ? "" : "Date of birth is required."; },
            bloodGroup: function (v) { return v ? "" : "Please select a blood group."; },
            country: function (v) { return v.trim().length === 0 ? "Country is required." : ""; },
            state: function (v) { return v.trim().length === 0 ? "State is required." : ""; },
            city: function (v) { return v.trim().length === 0 ? "City is required." : ""; },

            fatherNo: function (v) {
                if (v.trim().length === 0) return "Father's number is required.";
                if (!/^\d+$/.test(v)) return "Father's number must contain digits only.";
                if (v.length !== 10) return "Father's number must be exactly 10 digits.";
                return "";
            },

            fatherOccupation: function (v) { return v.trim().length === 0 ? "Father's occupation is required." : ""; },
            motherName: function (v) { return v.trim().length === 0 ? "Mother's name is required." : ""; },

            // Optional here: the admin can leave this blank to keep the
            // student's existing password, so an empty value is valid.
            studentPassword: function (v) {
                if (v.trim().length === 0) return "";
                if (v.trim().length < 6) return "Password must be at least 6 characters.";
                return "";
            }
        };

        // Fields restricted to numeric-only live typing
        var numericFields = ["grNo", "mobileNo", "fatherNo"];
        numericFields.forEach(function (id) {
            var input = document.getElementById(id);
            if (input) {
                input.addEventListener("input", function () {
                    input.value = input.value.replace(/\D/g, "");
                });
            }
        });

        function validateField(name, value) {
            var rule = rules[name];
            if (!rule) return true;

            var message = rule(value);
            var errorEl = document.getElementById("err-" + name);
            var inputEl = document.getElementById(name);

            if (message) {
                if (errorEl) errorEl.textContent = message;
                if (inputEl) {
                    inputEl.classList.add("invalid");
                    inputEl.classList.remove("valid");
                }
                return false;
            } else {
                if (errorEl) errorEl.textContent = "";
                if (inputEl) {
                    inputEl.classList.remove("invalid");
                    inputEl.classList.add("valid");
                }
                return true;
            }
        }

        function validateGender() {
            var checked = form.querySelector('input[name="gender"]:checked');
            var errorEl = document.getElementById("err-gender");
            if (!checked) {
                if (errorEl) errorEl.textContent = "Please select a gender.";
                return false;
            }
            if (errorEl) errorEl.textContent = "";
            return true;
        }

        Object.keys(rules).forEach(function (name) {
            var input = document.getElementById(name);
            if (!input) return;
            var eventType = (input.tagName === "SELECT" || input.type === "date") ? "change" : "blur";
            input.addEventListener(eventType, function () { validateField(name, input.value); });
        });

        form.querySelectorAll('input[name="gender"]').forEach(function (radio) {
            radio.addEventListener("change", validateGender);
        });

        form.addEventListener("submit", function (e) {
            if (successBox) successBox.classList.remove("show");

            var isValid = true;

            Object.keys(rules).forEach(function (name) {
                var input = document.getElementById(name);
                if (!input) return;
                var ok = validateField(name, input.value);
                if (!ok) isValid = false;
            });

            var genderOk = validateGender();
            if (!genderOk) isValid = false;

            if (!isValid) {
                e.preventDefault();
                var firstInvalid = form.querySelector(".invalid");
                if (firstInvalid) {
                    firstInvalid.scrollIntoView({ behavior: "smooth", block: "center" });
                    firstInvalid.focus();
                }
            }
            // If valid, the form submits normally to the server (action attribute)
        });
    }

    /* ============ DELETE CONFIRMATION MODAL ============
       Buttons that open a modal carry: data-open-modal="<modal id>"
       Elements inside a modal that close it carry: data-close-modal
    */

    function openModal(modal) {
        modal.classList.add("show");
        modal.setAttribute("aria-hidden", "false");
    }

    function closeModal(modal) {
        modal.classList.remove("show");
        modal.setAttribute("aria-hidden", "true");
    }

    // Open
    document.querySelectorAll("[data-open-modal]").forEach(function (btn) {
        btn.addEventListener("click", function () {
            var modal = document.getElementById(btn.getAttribute("data-open-modal"));
            if (modal) openModal(modal);
        });
    });

    // Close (close buttons + clicking the dark overlay)
    document.querySelectorAll(".modal-overlay").forEach(function (overlay) {
        overlay.addEventListener("click", function (e) {
            if (e.target === overlay) closeModal(overlay);
        });
        overlay.querySelectorAll("[data-close-modal]").forEach(function (btn) {
            btn.addEventListener("click", function () { closeModal(overlay); });
        });
    });

    // Close on Escape
    document.addEventListener("keydown", function (e) {
        if (e.key !== "Escape") return;
        document.querySelectorAll(".modal-overlay.show").forEach(function (overlay) {
            closeModal(overlay);
        });
    });
});
