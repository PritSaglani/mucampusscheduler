<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    String ctx    = request.getContextPath();
    String error  = (String) request.getAttribute("error");
    String userId = (String) request.getAttribute("userId");
    String message = (String) request.getAttribute("message");
    if (userId == null) userId = "";

    String activePage = "register_student";
    String pageTitle = "MU Campus Scheduler";
%>
<% if(error!= null){ %>
    <script>
        alert("<%= error%>");
    </script>
<%} %>

<% if(message!= null){ %>
    <script>
        alert("<%= message%>");
    </script>
<%} %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Register New Student | MU Campus Scheduler</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <!-- Shared component styles -->
    <link rel="stylesheet" href="<%= ctx %>/base.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/sidebar.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/dropdown.css">
    <!-- Page-specific styles -->
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/register_student.css">
    
    <!-- Shared component scripts -->
    <script src="<%= ctx %>/admin/a_js/sidebar.js"></script>
    <script src="<%= ctx %>/admin/a_js/dropdown.js"></script>
    <!-- Page-specific script (form validation only) -->
    <script src="<%= ctx %>/admin/a_js/register_student.js"></script>

</head>

<body>

    <div class="layout">

        <%@ include file="/admin/a_pages/sidebar.jsp" %>

        <div class="main">

            <%@ include file="/admin/a_pages/dropdown.jsp" %>

            <!-- Page content -->
            <div class="page-content">
                <h1 class="welcome-title">Register New Student</h1>
                <p class="welcome-subtitle">Fill in the details below to add a new student to the campus system.</p>
                <hr class="divider">

                <form id="studentForm" action="<%= ctx %>/reg_stu_servlet" method="post" novalidate>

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
                                <input type="text" id="firstName" name="firstName" placeholder="e.g. Prit" required>
                                <span class="error" id="err-firstName"></span>
                            </div>

                            <div class="field">
                                <label for="middleName">Middle Name</label>
                                <input type="text" id="middleName" name="middleName" placeholder="e.g. Kumar">
                                <span class="error" id="err-middleName"></span>
                            </div>

                            <div class="field">
                                <label for="lastName">Last Name</label>
                                <input type="text" id="lastName" name="lastName" placeholder="e.g. Saglani" required>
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
                                <label for="enrollmentNo">Enrollment Number</label>
                                <input type="text" id="enrollmentNo" name="enrollmentNo" placeholder="11 digit number" inputmode="numeric" maxlength="11" required>
                                <span class="hint">Must be exactly 11 digits</span>
                                <span class="error" id="err-enrollmentNo"></span>
                            </div>

                            <div class="field">
                                <label for="grNo">GR Number</label>
                                <input type="text" id="grNo" name="grNo" placeholder="6 digit number" inputmode="numeric" maxlength="6" required>
                                <span class="hint">Must be exactly 6 digits</span>
                                <span class="error" id="err-grNo"></span>
                            </div>

                            <div class="field">
                                <label for="stream">Stream</label>
                                <select id="stream" name="stream" required>
                                    <option value="" disabled selected>Select stream</option>
                                    <option value="B.Tech">B.Tech</option>
                                    <option value="BCA">BCA</option>
                                    <option value="B.Pharm">B.Pharm</option>
                                    <option value="Agriculture">Agriculture</option>
                                    <option value="B.Sc">B.Sc</option>
                                    <option value="M.Tech">M.Tech</option>
                                    <option value="M.Sc">M.Sc</option>
                                    <option value="M.Pharm">M.Pharm</option>
                                    <option value="Diploma">Diploma</option>
                                </select>
                                <span class="error" id="err-stream"></span>
                            </div>

                            <div class="field">
                                <label for="studentClass">Class</label>
                                <input type="text" id="studentClass" name="studentClass" placeholder="e.g. TY-CE" required>
                                <span class="error" id="err-studentClass"></span>
                            </div>

                            <div class="field">
                                <label for="batch">Batch</label>
                                <input type="text" id="batch" name="batch" placeholder="e.g. 2023-2027" required>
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
                                <input type="text" id="mobileNo" name="mobileNo" placeholder="10 digit number" inputmode="numeric" maxlength="10" required>
                                <span class="hint">Must be exactly 10 digits</span>
                                <span class="error" id="err-mobileNo"></span>
                            </div>

                            <div class="field">
                                <label for="personalMail">Personal Email</label>
                                <input type="email" id="personalMail" name="personalMail" placeholder="name@gmail.com" required>
                                <span class="hint">Must be a @gmail.com address</span>
                                <span class="error" id="err-personalMail"></span>
                            </div>

                            <div class="field">
                                <label for="universityMail">University Email</label>
                                <input type="email" id="universityMail" name="universityMail" placeholder="name@marwadiuniversity.ac.in" required>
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
                                <input type="text" id="fatherNo" name="fatherNo" placeholder="10 digit number" inputmode="numeric" maxlength="10" required>
                                <span class="hint">Must be exactly 10 digits</span>
                                <span class="error" id="err-fatherNo"></span>
                            </div>

                            <div class="field">
                                <label for="fatherOccupation">Father's Occupation</label>
                                <input type="text" id="fatherOccupation" name="fatherOccupation" placeholder="e.g. Business" required>
                                <span class="error" id="err-fatherOccupation"></span>
                            </div>

                            <div class="field">
                                <label for="motherName">Mother's Name</label>
                                <input type="text" id="motherName" name="motherName" placeholder="e.g. Meena Saglani" required>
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
                                <p>Set the login password for this student's account.</p>
                            </div>
                        </div>

                        <div class="field-grid">
                            <div class="field">
                                <label for="studentPassword">Set Password for Student</label>
                                <input type="text" id="studentPassword" name="studentPassword" placeholder="Enter a password" required>
                                <span class="hint">Minimum 6 characters. The student can change this after first login.</span>
                                <span class="error" id="err-studentPassword"></span>
                            </div>
                        </div>
                    </section>

                    <div class="form-actions">
                        <button type="reset" class="btn btn-ghost">Clear Form</button>
                        <button type="submit" class="btn btn-primary">Register Student <i class="fa-solid fa-arrow-right"></i></button>
                    </div>

                    <div class="form-success" id="formSuccess">Student registered successfully!</div>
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
    
</script>
</body>

</html>