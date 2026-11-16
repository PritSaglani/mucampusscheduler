<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    String activePage = "register_professor";
    String ctx    = request.getContextPath();
    String error  = (String) request.getAttribute("error");
    String userId = (String) request.getAttribute("userId");
    String message = (String) request.getAttribute("message");
    if (userId == null) userId = "";
%>
<% if (error != null) { %>
    <script>
        alert("<%= error%>");
    </script>
<% } %>

<% if (message != null) { %>
    <script>
        alert("<%= message%>");
    </script>
<% } %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Register New Professor | MU Campus Scheduler</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <!-- Shared component styles -->
    <link rel="stylesheet" href="<%= ctx %>/base.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/sidebar.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/dropdown.css">
    <!-- Page-specific styles -->
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/register_professor.css">

    <!-- Shared component scripts -->
    <script src="<%= ctx %>/admin/a_js/sidebar.js"></script>
    <script src="<%= ctx %>/admin/a_js/dropdown.js"></script>
    <!-- Page-specific script (form validation only) -->
    <script src="<%= ctx %>/admin/a_js/register_professor.js"></script>

</head>

<body>

    <div class="layout">

        <%@ include file="/admin/a_pages/sidebar.jsp" %>

        <div class="main">

            <%@ include file="/admin/a_pages/dropdown.jsp" %>

            <!-- Page content -->
            <div class="page-content">
                <h1 class="welcome-title">Register New Professor</h1>
                <p class="welcome-subtitle">Fill in the details below to add a new professor to the campus system.</p>
                <hr class="divider">

                <form id="professorForm" action="<%= ctx %>/reg_prof_servlet" method="post" autocomplete="off" novalidate>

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
                                <input type="text" id="firstName" name="firstName" placeholder="e.g. Ramesh" required>
                                <span class="error" id="err-firstName"></span>
                            </div>

                            <div class="field">
                                <label for="middleName">Middle Name</label>
                                <input type="text" id="middleName" name="middleName" placeholder="e.g. Kumar" required>
                                <span class="error" id="err-middleName"></span>
                            </div>

                            <div class="field">
                                <label for="lastName">Last Name</label>
                                <input type="text" id="lastName" name="lastName" placeholder="e.g. Shah" required>
                                <span class="error" id="err-lastName"></span>
                            </div>

                            <div class="field">
                                <label>Gender</label>
                                <div class="radio-row">
                                    <label class="radio"><input type="radio" name="gender" value="Male" required> Male</label>
                                    <label class="radio"><input type="radio" name="gender" value="Female"> Female</label>
                                    <label class="radio"><input type="radio" name="gender" value="Other"> Other</label>
                                </div>
                                <span class="error" id="err-gender"></span>
                            </div>

                            <div class="field">
                                <label for="dob">Date of Birth</label>
                                <input type="date" id="dob" name="dob" required>
                                <span class="error" id="err-dob"></span>
                            </div>

                            <div class="field">
                                <label for="bloodGroup">Blood Group</label>
                                <select id="bloodGroup" name="bloodGroup" required>
                                    <option value="" disabled selected>Select blood group</option>
                                    <option>A+</option>
                                    <option>A-</option>
                                    <option>B+</option>
                                    <option>B-</option>
                                    <option>AB+</option>
                                    <option>AB-</option>
                                    <option>O+</option>
                                    <option>O-</option>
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
                                <label for="facultyId">Faculty ID</label>
                                <input type="text" id="facultyId" name="facultyId" placeholder="11 digit number" inputmode="numeric" maxlength="11" required>
                                <span class="hint">Must be exactly 11 digits</span>
                                <span class="error" id="err-facultyId"></span>
                            </div>

                            <div class="field">
                                <label for="department">Department</label>
                                <select id="department" name="department" required>
                                    <option value="" disabled selected>Select department</option>
                                    <option value="Computer Engineering">Computer Engineering</option>
                                    <option value="Information & Communication Technology">Information & Communication Technology</option>
                                    <option value="Mechanical Engineering">Mechanical Engineering</option>
                                    <option value="Civil Engineering">Civil Engineering</option>
                                    <option value="Electrical Engineering">Electrical Engineering</option>
                                    <option value="Electronics & Communication">Electronics & Communication</option>
                                    <option value="Pharmacy">Pharmacy</option>
                                    <option value="Agriculture">Agriculture</option>
                                </select>
                                <span class="error" id="err-department"></span>
                            </div>

                            <div class="field">
                                <label for="facultyRole">Faculty Role</label>
                                <select id="facultyRole" name="facultyRole" required>
                                    <option value="" disabled selected>Select role</option>
                                    <option value="Assistant Professor">Assistant Professor</option>
                                    <option value="Associate Professor">Associate Professor</option>
                                    <option value="Professor">Professor</option>
                                    <option value="Head of Department">Head of Department</option>
                                    <option value="Visiting Faculty">Visiting Faculty</option>
                                    <option value="Lab Incharge">Lab Incharge</option>
                                    <option value="Lab Assistant">Lab Assistant</option>
                                </select>
                                <span class="error" id="err-facultyRole"></span>
                            </div>

                            <div class="field">
                                <label for="qualification">Qualification</label>
                                <input type="text" id="qualification" name="qualification" placeholder="e.g. Ph.D in Computer Science" required>
                                <span class="error" id="err-qualification"></span>
                            </div>

                            <div class="field">
                                <label for="experience">Experience (Years)</label>
                                <input type="text" id="experience" name="experience" placeholder="e.g. 5" inputmode="numeric" maxlength="2" required>
                                <span class="hint">Numbers only, max 2 digits</span>
                                <span class="error" id="err-experience"></span>
                            </div>

                            <div class="field">
                                <label for="joiningDate">Joining Date</label>
                                <input type="date" id="joiningDate" name="joiningDate" required>
                                <span class="error" id="err-joiningDate"></span>
                            </div>

                            <div class="field">
                                <label for="cabinLocation">Cabin Location (in college)</label>
                                <input type="text" id="cabinLocation" name="cabinLocation" placeholder="e.g. Block C, 2nd Floor, C-204" required>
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
                                <input type="text" id="contactNo" name="contactNo" placeholder="10 digit number" inputmode="numeric" maxlength="10" required>
                                <span class="hint">Must be exactly 10 digits</span>
                                <span class="error" id="err-contactNo"></span>
                            </div>

                            <div class="field">
                                <label for="personalMail">Personal Email</label>
                                <input type="email" id="personalMail" name="personalMail" placeholder="name@gmail.com" required>
                                <span class="hint">Must be a @gmail.com address</span>
                                <span class="error" id="err-personalMail"></span>
                            </div>

                            <div class="field">
                                <label for="professionalMail">Professional Email</label>
                                <input type="email" id="professionalMail" name="professionalMail" placeholder="name@marwadieducation.edu.in" required>
                                <span class="hint">Must be a @marwadieducation.edu.in address</span>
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
                                <input type="text" id="country" name="country" placeholder="e.g. India" required>
                                <span class="error" id="err-country"></span>
                            </div>

                            <div class="field">
                                <label for="state">State</label>
                                <input type="text" id="state" name="state" placeholder="e.g. Gujarat" required>
                                <span class="error" id="err-state"></span>
                            </div>

                            <div class="field">
                                <label for="city">City</label>
                                <input type="text" id="city" name="city" placeholder="e.g. Rajkot" required>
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
                                <p>Set the login password for this professor's account.</p>
                            </div>
                        </div>

                        <div class="field-grid">
                            <div class="field">
                                <label for="facultyPassword">Set Password for Faculty</label>
                                <input type="text" id="facultyPassword" name="facultyPassword" placeholder="Enter a password" required>
                                <span class="hint">Minimum 6 characters. The professor can change this after first login.</span>
                                <span class="error" id="err-facultyPassword"></span>
                            </div>
                        </div>
                    </section>

                    <div class="form-actions">
                        <button type="reset" class="btn btn-ghost">Clear Form</button>
                        <button type="submit" class="btn btn-primary">Register Professor <i class="fa-solid fa-arrow-right"></i></button>
                    </div>

                    <div class="form-success" id="formSuccess">Professor registered successfully!</div>
                </form>
            </div>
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
