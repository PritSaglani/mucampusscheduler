<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    String activePage = "change_professor";   // must match the name your sidebar.jsp checks
    String ctx = request.getContextPath();

    // Change this to your real servlet endpoint
    String lookupUrl = ctx + "/change_professor_details";

    String facultyId =  (String) request.getAttribute("facultyId");
    boolean notFound  = "true".equals(request.getAttribute("notFound"));

    boolean dltmsg  = "true".equals(request.getAttribute("dltmsg"));
    boolean update  = "true".equals(request.getAttribute("update"));
%>
<% if (dltmsg) { %>
    <script>
        alert("Professor record deleted successfully!");
    </script>
<% } %>
<% if (update) { %>
    <script>
        alert("Professor record updated successfully!");
    </script>
<% } %>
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
    <!-- Page-specific styles -->
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/change_professor_details.css">

    <!-- Shared component scripts -->
    <script src="<%= ctx %>/admin/a_js/sidebar.js"></script>
    <script src="<%= ctx %>/admin/a_js/dropdown.js"></script>
</head>

<body>

    <div class="layout">

        <%@ include file="/admin/a_pages/sidebar.jsp" %>

        <div class="main">

            <%@ include file="/admin/a_pages/dropdown.jsp" %>

            <!-- Page content -->
            <div class="page-content">

                <div class="idf-head">
                    <div>
                        <h1 class="welcome-title">Change Professor Details</h1>
                        <p class="welcome-subtitle">Enter a Faculty ID to view and update that professor's details.</p>
                    </div>
                </div>
                <hr class="divider">

                <div class="idf-card">
                    <i class="fa-solid fa-chalkboard-user idf-icon"></i>

                    <form class="idf-form" action="<%= lookupUrl %>" method="post">
                        <label for="facultyId">Faculty ID</label>
                        <input type="text" id="facultyId" name="facultyId"
                               value="<%= facultyId != null ? facultyId : "" %>"
                               placeholder="e.g. FAC-101" autocomplete="off" required>

                        <button type="submit" class="idf-btn">
                            Find Professor <i class="fa-solid fa-arrow-right"></i>
                        </button>
                    </form>

                    <% if (notFound) { %>
                        <p class="idf-error">
                            <i class="fa-solid fa-circle-exclamation"></i>
                            No professor found with that Faculty ID. Please check and try again.
                        </p>
                    <% } %>
                </div>

            </div>
        </div>
    </div>

</body>
</html>
