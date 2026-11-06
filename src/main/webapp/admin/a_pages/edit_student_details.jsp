<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    String activePage = "change_student";
    String ctx    = request.getContextPath();
    
    String enrollmentNo     = (String) request.getAttribute("enrollmentNo");
    String firstName        = (String) request.getAttribute("firstName");
    String middleName       = (String) request.getAttribute("middleName");
    String lastName         = (String) request.getAttribute("lastName");
    String gender            = (String) request.getAttribute("gender");
    String dob                = (String) request.getAttribute("dob");
    String bloodGroup         = (String) request.getAttribute("bloodGroup");
    String grNo                = (String) request.getAttribute("grNo");
    String stream                = (String) request.getAttribute("stream");
    String studentClass           = (String) request.getAttribute("studentClass");
    String batch                   = (String) request.getAttribute("batch");
    String mobileNo                 = (String) request.getAttribute("mobileNo");
    String personalMail              = (String) request.getAttribute("personalMail");
    String universityMail             = (String) request.getAttribute("universityMail");
    String country                     = (String) request.getAttribute("country");
    String state                        = (String) request.getAttribute("state");
    String city                          = (String) request.getAttribute("city");
    String fatherNo                       = (String) request.getAttribute("fatherNo");
    String fatherOccupation                = (String) request.getAttribute("fatherOccupation");
    String motherName                       = (String) request.getAttribute("motherName");
    String password                       = (String) request.getAttribute("password");

    
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Change Student Details | MU Campus Scheduler</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <!-- Shared component styles -->
    <link rel="stylesheet" href="<%= ctx %>/base.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/sidebar.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/dropdown.css">
    <!-- Reuse the same form-card / field-grid styles as the registration form -->
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/register_student.css">
    <!-- Page-specific additions: locked field, danger zone, delete modal -->
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/edit_student_details.css">

    <!-- Shared component scripts -->
    <script src="<%= ctx %>/admin/a_js/sidebar.js"></script>
    <script src="<%= ctx %>/admin/a_js/dropdown.js"></script>
    <!-- Page-specific script: validation + modal open/close -->
    <script src="<%= ctx %>/admin/a_js/edit_student_details.js"></script>
</head>

<body>

    <div class="layout">

        <%@ include file="/admin/a_pages/sidebar.jsp" %>

        <div class="main">

            <%@ include file="/admin/a_pages/dropdown.jsp" %>

            <!-- Page content -->
            <div class="page-content">
                <h1 class="welcome-title">Change Student Details</h1>
                <p class="welcome-subtitle">Update this student's details below. Enrollment number cannot be changed.</p>
                <hr class="divider">

                <form id="editStudentForm" action="<%= ctx %>/update_student" method="post" autocomplete="off" novalidate>

                    <input type="hidden" name="enrollmentNo" value="<%= enrollmentNo %>">

                    <!-- SECTION 1 : Personal Details -->
                    <section class="form-card blue">
                        <div class="form-card-head">
                            <span class="card-icon"><i class="fa-solid fa-id-badge"></i></span>
                            <div>
                                <h2>Personal Details</h2>
                                <p>Basic identity information of the student.</p>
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
                                <input type="text" id="middleName" name="middleName" value="<%= middleName %>">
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

                    <!-- SECTION 2 : Academic Details -->
                    <section class="form-card purple">
                        <div class="form-card-head">
                            <span class="card-icon"><i class="fa-solid fa-graduation-cap"></i></span>
                            <div>
                                <h2>Academic Details</h2>
                                <p>Enrollment and program information.</p>
                            </div>
                        </div>

                        <div class="field-grid">
                            <div class="field">
                                <label for="enrollmentNoDisplay">Enrollment Number</label>
                                <input type="text" id="enrollmentNoDisplay" value="<%= enrollmentNo %>" readonly class="locked-field">
                                <span class="hint">Enrollment number cannot be changed.</span>
                            </div>

                            <div class="field">
                                <label for="grNo">GR Number</label>
                                <input type="text" id="grNo" name="grNo" value="<%= grNo %>" inputmode="numeric" maxlength="6" required>
                                <span class="hint">Must be exactly 6 digits</span>
                                <span class="error" id="err-grNo"></span>
                            </div>

                            <div class="field">
                                <label for="stream">Stream</label>
                                <select id="stream" name="stream" required>
                                    <option value="" disabled>Select stream</option>
                                    <option value="B.Tech" <%= "B.Tech".equals(stream) ? "selected" : "" %>>B.Tech</option>
                                    <option value="BCA" <%= "BCA".equals(stream) ? "selected" : "" %>>BCA</option>
                                    <option value="B.Pharm" <%= "B.Pharm".equals(stream) ? "selected" : "" %>>B.Pharm</option>
                                    <option value="Agriculture" <%= "Agriculture".equals(stream) ? "selected" : "" %>>Agriculture</option>
                                    <option value="B.Sc" <%= "B.Sc".equals(stream) ? "selected" : "" %>>B.Sc</option>
                                    <option value="M.Tech" <%= "M.Tech".equals(stream) ? "selected" : "" %>>M.Tech</option>
                                    <option value="M.Sc" <%= "M.Sc".equals(stream) ? "selected" : "" %>>M.Sc</option>
                                    <option value="M.Pharm" <%= "M.Pharm".equals(stream) ? "selected" : "" %>>M.Pharm</option>
                                    <option value="Diploma" <%= "Diploma".equals(stream) ? "selected" : "" %>>Diploma</option>
                                </select>
                                <span class="error" id="err-stream"></span>
                            </div>

                            <div class="field">
                                <label for="studentClass">Class</label>
                                <input type="text" id="studentClass" name="studentClass" value="<%= studentClass %>" required>
                                <span class="error" id="err-studentClass"></span>
                            </div>

                            <div class="field">
                                <label for="batch">Batch</label>
                                <input type="text" id="batch" name="batch" value="<%= batch %>" required>
                                <span class="error" id="err-batch"></span>
                            </div>
                        </div>
                    </section>

                    <!-- SECTION 3 : Contact Details -->
                    <section class="form-card green">
                        <div class="form-card-head">
                            <span class="card-icon"><i class="fa-solid fa-phone"></i></span>
                            <div>
                                <h2>Contact Details</h2>
                                <p>How the student can be reached.</p>
                            </div>
                        </div>

                        <div class="field-grid">
                            <div class="field">
                                <label for="mobileNo">Mobile Number</label>
                                <input type="text" id="mobileNo" name="mobileNo" value="<%= mobileNo %>" inputmode="numeric" maxlength="10" required>
                                <span class="hint">Must be exactly 10 digits</span>
                                <span class="error" id="err-mobileNo"></span>
                            </div>

                            <div class="field">
                                <label for="personalMail">Personal Email</label>
                                <input type="email" id="personalMail" name="personalMail" value="<%= personalMail %>" required>
                                <span class="hint">Must be a @gmail.com address</span>
                                <span class="error" id="err-personalMail"></span>
                            </div>

                            <div class="field">
                                <label for="universityMail">University Email</label>
                                <input type="email" id="universityMail" name="universityMail" value="<%= universityMail %>" required>
                                <span class="hint">Must be a @marwadiuniversity.ac.in address</span>
                                <span class="error" id="err-universityMail"></span>
                            </div>
                        </div>
                    </section>

                    <!-- SECTION 4 : Address Details -->
                    <section class="form-card orange">
                        <div class="form-card-head">
                            <span class="card-icon"><i class="fa-solid fa-location-dot"></i></span>
                            <div>
                                <h2>Address Details</h2>
                                <p>Where the student currently resides.</p>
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

                    <!-- SECTION 5 : Parent / Guardian Details -->
                    <section class="form-card teal">
                        <div class="form-card-head">
                            <span class="card-icon"><i class="fa-solid fa-people-roof"></i></span>
                            <div>
                                <h2>Parent / Guardian Details</h2>
                                <p>Emergency and family contact information.</p>
                            </div>
                        </div>

                        <div class="field-grid">
                            <div class="field">
                                <label for="fatherNo">Father's Number</label>
                                <input type="text" id="fatherNo" name="fatherNo" value="<%= fatherNo %>" inputmode="numeric" maxlength="10" required>
                                <span class="hint">Must be exactly 10 digits</span>
                                <span class="error" id="err-fatherNo"></span>
                            </div>

                            <div class="field">
                                <label for="fatherOccupation">Father's Occupation</label>
                                <input type="text" id="fatherOccupation" name="fatherOccupation" value="<%= fatherOccupation %>" required>
                                <span class="error" id="err-fatherOccupation"></span>
                            </div>

                            <div class="field">
                                <label for="motherName">Mother's Name</label>
                                <input type="text" id="motherName" name="motherName" value="<%= motherName %>" required>
                                <span class="error" id="err-motherName"></span>
                            </div>
                        </div>
                    </section>

                    <!-- SECTION 6 : Account Setup -->
                    <section class="form-card skyblue">
                        <div class="form-card-head">
                            <span class="card-icon"><i class="fa-solid fa-key"></i></span>
                            <div>
                                <h2>Account Setup</h2>
                                <p>Only change this in if you want to reset the student's password.</p>
                            </div>
                        </div>

                        <div class="field-grid">
                            <div class="field">
                                <label for="studentPassword">New Password</label>
                                <input type="text" id="studentPassword" name="studentPassword" value="<%= password %>">
                                <span class="hint">Minimum 6 characters if you do set a new one.</span>
                                <span class="error" id="err-studentPassword"></span>
                            </div>
                        </div>
                    </section>

                    <div class="form-actions">
                        <button type="button" class="btn btn-danger" data-open-modal="deleteStudentModal">
                            <i class="fa-solid fa-trash"></i> Delete Student
                        </button>
                        <button type="submit" class="btn btn-primary">Save Changes <i class="fa-solid fa-arrow-right"></i></button>
                    </div>

                    <div class="form-success" id="formSuccess">Student details updated successfully!</div>
                </form>

            </div>
        </div>
    </div>

    <!-- ===================== DELETE CONFIRM MODAL ===================== -->
    <div class="modal-overlay" id="deleteStudentModal" aria-hidden="true">
        <div class="modal-box" role="dialog" aria-modal="true" aria-labelledby="deleteStudentModalTitle">
            <div class="modal-header">
                <h2 id="deleteStudentModalTitle">Delete Student</h2>
                <button type="button" class="modal-close" data-close-modal aria-label="Close">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>

            <div class="modal-body">
                <p>Are you sure you want to delete
                    <strong><%= firstName %> <%= lastName %></strong>
                    (Enrollment No. <%= enrollmentNo %>)? This action cannot be undone.
                </p>
            </div>

            <form action="<%= ctx %>/delete_student_servlet" method="post">
                <input type="hidden" name="enrollmentNo" value="<%= enrollmentNo %>">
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
    
</script>
</body>

</html>
