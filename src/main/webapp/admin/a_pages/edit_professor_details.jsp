<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    String activePage = "change_professor";
    String ctx    = request.getContextPath();

    // All of these are expected to be set as request attributes by the
    // servlet that fetched this professor's record from the database and
    // forwarded to this page. Backend wiring is handled separately.
    String facultyId        = (String) request.getAttribute("facultyId");
    String firstName        = (String) request.getAttribute("firstName");
    String middleName       = (String) request.getAttribute("middleName");
    String lastName         = (String) request.getAttribute("lastName");
    String gender            = (String) request.getAttribute("gender");
    String dob                = (String) request.getAttribute("dob");
    String bloodGroup         = (String) request.getAttribute("bloodGroup");
    String department         = (String) request.getAttribute("department");
    String facultyRole         = (String) request.getAttribute("facultyRole");
    String qualification        = (String) request.getAttribute("qualification");
    String experience            = (String) request.getAttribute("experience");
    String joiningDate            = (String) request.getAttribute("joiningDate");
    String cabinLocation           = (String) request.getAttribute("cabinLocation");
    String contactNo                = (String) request.getAttribute("contactNo");
    String personalMail              = (String) request.getAttribute("personalMail");
    String professionalMail           = (String) request.getAttribute("professionalMail");
    String country                     = (String) request.getAttribute("country");
    String state                        = (String) request.getAttribute("state");
    String city                          = (String) request.getAttribute("city");
    String password                          = (String) request.getAttribute("password");


%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Change Professor Details | MU Campus Scheduler</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <!-- Shared component styles -->
    <link rel="stylesheet" href="<%= ctx %>/base.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/sidebar.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/dropdown.css">
    <!-- Reuse the same form-card / field-grid styles as the registration form -->
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/register_professor.css">
    <!-- Page-specific additions: locked field, danger zone, delete modal -->
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/edit_professor_details.css">

    <!-- Shared component scripts -->
    <script src="<%= ctx %>/admin/a_js/sidebar.js"></script>
    <script src="<%= ctx %>/admin/a_js/dropdown.js"></script>
    <!-- Page-specific script: modal open/close -->
    <script src="<%= ctx %>/admin/a_js/edit_professor_details.js"></script>
</head>

<body>

    <div class="layout">

        <%@ include file="/admin/a_pages/sidebar.jsp" %>

        <div class="main">

            <%@ include file="/admin/a_pages/dropdown.jsp" %>

            <!-- Page content -->
            <div class="page-content">
                <h1 class="welcome-title">Change Professor Details</h1>
                <p class="welcome-subtitle">Update this professor's details below. Faculty ID cannot be changed.</p>
                <hr class="divider">

                <form id="editProfessorForm" action="<%= ctx %>/update_professor" method="post" autocomplete="off" novalidate>

                    <input type="hidden" name="facultyId" value="<%= facultyId %>">

                    <!-- SECTION 1 : Personal Details -->
                    <section class="form-card blue">
                        <div class="form-card-head">
                            <span class="card-icon"><i class="fa-solid fa-id-badge"></i></span>
                            <div>
                                <h2>Personal Details</h2>
                                <p>Basic identity information of the professor.</p>
                            </div>
                        </div>

                        <div class="field-grid">
                            <div class="field">
                                <label for="firstName">First Name</label>
                                <input type="text" id="firstName" name="firstName" value="<%= firstName %>" required>
                                <span class="error" id="err-firstName"></span>
                            </div>

                            <div class="field">
                                <label for="middleName">Middle Name</label>
                                <input type="text" id="middleName" name="middleName" value="<%= middleName %>" required>
                                <span class="error" id="err-middleName"></span>
                            </div>

                            <div class="field">
                                <label for="lastName">Last Name</label>
                                <input type="text" id="lastName" name="lastName" value="<%= lastName %>" required>
                                <span class="error" id="err-lastName"></span>
                            </div>

                            <div class="field">
                                <label>Gender</label>
                                <div class="radio-row">
                                    <label class="radio"><input type="radio" name="gender" value="Male" <%= "Male".equals(gender) ? "checked" : "" %> required> Male</label>
                                    <label class="radio"><input type="radio" name="gender" value="Female" <%= "Female".equals(gender) ? "checked" : "" %>> Female</label>
                                    <label class="radio"><input type="radio" name="gender" value="Other" <%= "Other".equals(gender) ? "checked" : "" %>> Other</label>
                                </div>
                                <span class="error" id="err-gender"></span>
                            </div>

                            <div class="field">
                                <label for="dob">Date of Birth</label>
                                <input type="date" id="dob" name="dob" value="<%= dob %>" required>
                                <span class="error" id="err-dob"></span>
                            </div>
                        
                            <div class="field">
                                <label for="bloodGroup">Blood Group</label>
                                <select id="bloodGroup" name="bloodGroup" required>
                                    <option value="" disabled>Select blood group</option>
                                    <option <%= "A+".equals(bloodGroup) ? "selected" : "" %>>A+</option>
                                    <option <%= "A-".equals(bloodGroup) ? "selected" : "" %>>A-</option>
                                    <option <%= "B+".equals(bloodGroup) ? "selected" : "" %>>B+</option>
                                    <option <%= "B-".equals(bloodGroup) ? "selected" : "" %>>B-</option>
                                    <option <%= "AB+".equals(bloodGroup) ? "selected" : "" %>>AB+</option>
                                    <option <%= "AB-".equals(bloodGroup) ? "selected" : "" %>>AB-</option>
                                    <option <%= "O+".equals(bloodGroup) ? "selected" : "" %>>O+</option>
                                    <option <%= "O-".equals(bloodGroup) ? "selected" : "" %>>O-</option>
                                </select>
                                <span class="error" id="err-bloodGroup"></span>
                            </div>
                        </div>
                    </section>

                    <!-- SECTION 2 : Professional Details -->
                    <section class="form-card purple">
                        <div class="form-card-head">
                            <span class="card-icon"><i class="fa-solid fa-chalkboard-user"></i></span>
                            <div>
                                <h2>Professional Details</h2>
                                <p>Faculty identification and role information.</p>
                            </div>
                        </div>

                        <div class="field-grid">
                            <div class="field">
                                <label for="facultyIdDisplay">Faculty ID</label>
                                <input type="text" id="facultyIdDisplay" value="<%= facultyId %>" readonly class="locked-field">
                                <span class="hint">Faculty ID cannot be changed.</span>
                            </div>

                            <div class="field">
                                <label for="department">Department</label>
                                <select id="department" name="department" required>
                                    <option value="" disabled>Select department</option>
                                    <option value="Computer Engineering" <%= "Computer Engineering".equals(department) ? "selected" : "" %>>Computer Engineering</option>
                                    <option value="Information & Communication Technology" <%= "Information & Communication Technology".equals(department) ? "selected" : "" %>>Information & Communication Technology</option>
                                    <option value="Mechanical Engineering" <%= "Mechanical Engineering".equals(department) ? "selected" : "" %>>Mechanical Engineering</option>
                                    <option value="Civil Engineering" <%= "Civil Engineering".equals(department) ? "selected" : "" %>>Civil Engineering</option>
                                    <option value="Electrical Engineering" <%= "Electrical Engineering".equals(department) ? "selected" : "" %>>Electrical Engineering</option>
                                    <option value="Electronics & Communication" <%= "Electronics & Communication".equals(department) ? "selected" : "" %>>Electronics & Communication</option>
                                    <option value="Pharmacy" <%= "Pharmacy".equals(department) ? "selected" : "" %>>Pharmacy</option>
                                    <option value="Agriculture" <%= "Agriculture".equals(department) ? "selected" : "" %>>Agriculture</option>
                                </select>
                                <span class="error" id="err-department"></span>
                            </div>

                            <div class="field">
                                <label for="facultyRole">Faculty Role</label>
                                <select id="facultyRole" name="facultyRole" required>
                                    <option value="" disabled>Select role</option>
                                    <option value="Assistant Professor" <%= "Assistant Professor".equals(facultyRole) ? "selected" : "" %>>Assistant Professor</option>
                                    <option value="Associate Professor" <%= "Associate Professor".equals(facultyRole) ? "selected" : "" %>>Associate Professor</option>
                                    <option value="Professor" <%= "Professor".equals(facultyRole) ? "selected" : "" %>>Professor</option>
                                    <option value="Head of Department" <%= "Head of Department".equals(facultyRole) ? "selected" : "" %>>Head of Department</option>
                                    <option value="Visiting Faculty" <%= "Visiting Faculty".equals(facultyRole) ? "selected" : "" %>>Visiting Faculty</option>
                                    <option value="Lab Incharge" <%= "Lab Incharge".equals(facultyRole) ? "selected" : "" %>>Lab Incharge</option>
                                    <option value="Lab Assistant" <%= "Lab Assistant".equals(facultyRole) ? "selected" : "" %>>Lab Assistant</option>
                                </select>
                                <span class="error" id="err-facultyRole"></span>
                            </div>

                            <div class="field">
                                <label for="qualification">Qualification</label>
                                <input type="text" id="qualification" name="qualification" value="<%= qualification %>" required>
                                <span class="error" id="err-qualification"></span>
                            </div>

                            <div class="field">
                                <label for="experience">Experience (Years)</label>
                                <input type="text" id="experience" name="experience" value="<%= experience %>" inputmode="numeric" maxlength="2" required>
                                <span class="hint">Numbers only, max 2 digits</span>
                                <span class="error" id="err-experience"></span>
                            </div>

                            <div class="field">
                                <label for="joiningDate">Joining Date</label>
                                <input type="date" id="joiningDate" name="joiningDate" value="<%= joiningDate %>" required>
                                <span class="error" id="err-joiningDate"></span>
                            </div>

                            <div class="field">
                                <label for="cabinLocation">Cabin Location (in college)</label>
                                <input type="text" id="cabinLocation" name="cabinLocation" value="<%= cabinLocation %>" required>
                                <span class="error" id="err-cabinLocation"></span>
                            </div>
                        </div>
                    </section>

                    <!-- SECTION 3 : Contact Details -->
                    <section class="form-card green">
                        <div class="form-card-head">
                            <span class="card-icon"><i class="fa-solid fa-phone"></i></span>
                            <div>
                                <h2>Contact Details</h2>
                                <p>How the professor can be reached.</p>
                            </div>
                        </div>

                        <div class="field-grid">
                            <div class="field">
                                <label for="contactNo">Contact Number</label>
                                <input type="text" id="contactNo" name="contactNo" value="<%= contactNo %>" inputmode="numeric" maxlength="10" required>
                                <span class="hint">Must be exactly 10 digits</span>
                                <span class="error" id="err-contactNo"></span>
                            </div>

                            <div class="field">
                                <label for="personalMail">Personal Email</label>
                                <input type="email" id="personalMail" name="personalMail" value="<%= personalMail %>" required>
                                <span class="hint">Must be a @gmail.com address</span>
                                <span class="error" id="err-personalMail"></span>
                            </div>

                            <div class="field">
                                <label for="professionalMail">Professional Email</label>
                                <input type="email" id="professionalMail" name="professionalMail" value="<%= professionalMail %>" required>
                                <span class="hint">Must be a @marwadiuniversity.ac.in address</span>
                                <span class="error" id="err-professionalMail"></span>
                            </div>
                        </div>
                    </section>

                    <!-- SECTION 4 : Address Details -->
                    <section class="form-card orange">
                        <div class="form-card-head">
                            <span class="card-icon"><i class="fa-solid fa-location-dot"></i></span>
                            <div>
                                <h2>Address Details</h2>
                                <p>Where the professor currently resides.</p>
                            </div>
                        </div>

                        <div class="field-grid">
                            <div class="field">
                                <label for="country">Country</label>
                                <input type="text" id="country" name="country" value="<%= country %>" required>
                                <span class="error" id="err-country"></span>
                            </div>

                            <div class="field">
                                <label for="state">State</label>
                                <input type="text" id="state" name="state" value="<%= state %>" required>
                                <span class="error" id="err-state"></span>
                            </div>

                            <div class="field">
                                <label for="city">City</label>
                                <input type="text" id="city" name="city" value="<%= city %>" required>
                                <span class="error" id="err-city"></span>
                            </div>
                        </div>
                    </section>

                    <!-- SECTION 5 : Account Setup -->
                    <section class="form-card skyblue">
                        <div class="form-card-head">
                            <span class="card-icon"><i class="fa-solid fa-key"></i></span>
                            <div>
                                <h2>Account Setup</h2>
                                <p>Only fill this in if you want to reset the professor's password.</p>
                            </div>
                        </div>

                        <div class="field-grid">
                            <div class="field">
                                <label for="facultyPassword">New Password</label>
                                <input type="text" id="facultyPassword" name="facultyPassword" value="<%= password %>">
                                <span class="hint">Minimum 6 characters </span>
                                <span class="error" id="err-facultyPassword"></span>
                            </div>
                        </div>
                    </section>

                    <div class="form-actions">
                        <button type="button" class="btn btn-danger" data-open-modal="deleteProfessorModal">
                            <i class="fa-solid fa-trash"></i> Delete Professor
                        </button>
                        <button type="submit" class="btn btn-primary" >Save Changes <i class="fa-solid fa-arrow-right"></i></button>
                    </div>

                    <div class="form-success" id="formSuccess">Professor details updated successfully!</div>
                </form>

            </div>
        </div>
    </div>

    <!-- ===================== DELETE CONFIRM MODAL ===================== -->
    <div class="modal-overlay" id="deleteProfessorModal" aria-hidden="true">
        <div class="modal-box" role="dialog" aria-modal="true" aria-labelledby="deleteProfessorModalTitle">
            <div class="modal-header">
                <h2 id="deleteProfessorModalTitle">Delete Professor</h2>
                <button type="button" class="modal-close" data-close-modal aria-label="Close">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>

            <div class="modal-body">
                <p>Are you sure you want to delete
                    <strong><%= firstName %> <%= lastName %></strong>
                    (Faculty ID <%= facultyId %>)? This action cannot be undone.
                </p>
            </div>

            <form action="<%= ctx %>/delete_professor_servlet" method="post">
                <input type="hidden" name="facultyId" value="<%= facultyId %>">
                <div class="modal-actions">
                    <button type="button" class="btn btn-ghost" data-close-modal>Cancel</button>
                    <button type="submit" class="btn btn-danger">Yes, Delete</button>
                </div>
            </form>
        </div>
    </div>
    <script>
    var today = new Date();
    var maxDate = today.toISOString().split("T")[0];

    var old = new Date();
    old.setFullYear(today.getFullYear() - 80);
    var minDate = old.toISOString().split("T")[0];

    document.getElementById("dob").min = minDate;
    document.getElementById("dob").max = maxDate;
    document.getElementById("joiningDate").min = minDate;
    document.getElementById("joiningDate").max = maxDate;
</script>
</body>

</html>
