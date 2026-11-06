<%@ page contentType="text/html; charset=UTF-8" language="java" import="java.util.List" %>
<%
    String activePage = "cabin_location";   // must match the name your sidebar.jsp checks
    String ctx = request.getContextPath();

    // Change these to your real pages/servlets
    String searchUrl = ctx + "/faculty";
    String addUrl    = ctx + "/add_cabin";     // servlet endpoint (POST)
    String editUrl   = ctx + "/edit_cabin";    // servlet endpoint (POST)
    String deleteUrl = ctx + "/delete_cabin";  // servlet endpoint (POST)

    List<String> names = (List<String>) request.getAttribute("facultyNames");
    List<String> locations = (List<String>) request.getAttribute("locations");

    
    

    String searchTerm = (String) request.getAttribute("searchTerm");
    if (searchTerm == null) searchTerm = "";
    boolean searching = !searchTerm.trim().isEmpty();
    boolean added = "true".equals(request.getParameter("added"));
    boolean edited = "true".equals(request.getParameter("edit"));
    boolean deleted = "true".equals(request.getParameter("delete"));
%>
<% if (added) { %>
    <script>
        alert("Cabin location added successfully!");
    </script>
<% } %>
<% if (edited) { %>
    <script>
        alert("Cabin location edited successfully!");
    </script>
<% } %>
<% if (deleted) { %>
    <script>
        alert("Cabin location deleted successfully!");
    </script>
<% } %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Cabin Locations | MU Campus Scheduler</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <!-- Shared component styles -->
    <link rel="stylesheet" href="<%= ctx %>/base.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/sidebar.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/dropdown.css">
    <!-- Page-specific styles -->
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/display_cabin.css">
    <!-- Modal styles -->
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/cabin_modal.css">

    <!-- Shared component scripts -->
    <script src="<%= ctx %>/admin/a_js/sidebar.js"></script>
    <script src="<%= ctx %>/admin/a_js/dropdown.js"></script>
    <script src="<%= ctx %>/admin/a_js/cabin_modal.js"></script>
</head>

<body>

    <div class="layout">

        <%@ include file="/admin/a_pages/sidebar.jsp" %>

        <div class="main">

            <%@ include file="/admin/a_pages/dropdown.jsp" %>

            <!-- Page content -->
            <div class="page-content">

                <div class="cabin-head">
                    <div>
                        <h1 class="welcome-title">Cabin Locations</h1>
                        <p class="welcome-subtitle">Find a faculty member and update where their cabin is.</p>
                    </div>
                    <button type="button" class="cabin-btn cabin-btn-primary" data-open-modal="addCabinModal">
                        <i class="fa-solid fa-plus"></i> Add cabin location
                    </button>
                </div>
                <hr class="divider">

                <!-- Search -->
                <form class="cabin-search" action="<%= searchUrl %>" method="get">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    <input type="search" name="facultyName" value="<%= searchTerm %>"
                           placeholder="Search faculty name" autocomplete="off">
                    <button type="submit" class="cabin-btn cabin-btn-dark">Search</button>
                    <% if (searching) { %>
                        <a class="cabin-clear" href="<%= searchUrl %>">Show all</a>
                    <% } %>
                </form>

                <p class="cabin-count">
                    <% if (searching) { %>
                        <%= names.size() %> result(s) for &ldquo;<%= searchTerm %>&rdquo;
                    <% } else { %>
                        <%= names.size() %> faculty
                    <% } %>
                </p>

                <% if (names.isEmpty()) { %>
                    <div class="cabin-empty">
                        <% if (searching) { %>
                            <p class="cabin-empty-title">No faculty found</p>
                            <p>Check the spelling, or <a href="<%= searchUrl %>">show the full list</a>.</p>
                        <% } else { %>
                            <p class="cabin-empty-title">No faculty added yet</p>
                            <p>Use <strong>Add cabin location</strong> to create the first entry.</p>
                        <% } %>
                    </div>
                <% } else { %>

                <ul class="cabin-list">
                    <% for (int i = 0; i < names.size(); i++) {
                           String name = names.get(i);
                           String loc  = locations.get(i);
                          
                    %>
                    <li class="cabin-row">
                        <span class="cabin-name"><%= name %></span>

                        <span class="cabin-plate">
                            <%= loc %>
                        </span>

                        <span class="cabin-actions">
                            <button type="button" class="cabin-icon edit" title="Edit"
                                    data-open-modal="editCabinModal"
                                    data-faculty-name="<%= name %>"
                                    data-cabin-location="<%=  loc  %>">
                                <i class="fa-solid fa-pen"></i>
                            </button>

                            <button type="button" class="cabin-icon delete" title="Delete"
                                    data-open-modal="deleteCabinModal"
                                    data-faculty-name="<%= name %>">
                                <i class="fa-solid fa-trash"></i>
                            </button>
                        </span>
                    </li>
                    <% } %>
                </ul>

                <% } %>
            </div>
        </div>
    </div>

    <!-- ===================== ADD CABIN MODAL ===================== -->
    <div class="cabin-modal-overlay" id="addCabinModal" aria-hidden="true">
        <div class="cabin-modal" role="dialog" aria-modal="true" aria-labelledby="addCabinModalTitle">
            <div class="cabin-modal-header">
                <h2 id="addCabinModalTitle">Add Cabin Location</h2>
                <button type="button" class="cabin-modal-close" data-close-modal>
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>

            <form class="cabin-modal-form" action="<%= addUrl %>" method="post">
                <div class="cabin-form-group">
                    <label for="addFacultyName">Faculty Name</label>
                    <input type="text" id="addFacultyName" name="facultyName"
                           placeholder="Enter faculty name" required>
                </div>

                <div class="cabin-form-group">
                    <label for="addCabinLocation">Cabin Location</label>
                    <input type="text" id="addCabinLocation" name="cabinLocation"
                           placeholder="e.g. MA-504" required>
                </div>

                <div class="cabin-modal-actions">
                    <button type="button" class="cabin-btn cabin-btn-cancel" data-close-modal>Cancel</button>
                    <button type="submit" class="cabin-btn cabin-btn-primary">Submit</button>
                </div>
            </form>
        </div>
    </div>

    <!-- ===================== EDIT CABIN MODAL ===================== -->
    <div class="cabin-modal-overlay" id="editCabinModal" aria-hidden="true">
        <div class="cabin-modal" role="dialog" aria-modal="true" aria-labelledby="editCabinModalTitle">
            <div class="cabin-modal-header">
                <h2 id="editCabinModalTitle">Edit Cabin Location</h2>
                <button type="button" class="cabin-modal-close" data-close-modal>
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>

            <form class="cabin-modal-form" action="<%= editUrl %>" method="post">
                <div class="cabin-form-group">
                    <label for="editFacultyName">Faculty Name</label>
                    <input type="text" id="editFacultyName" name="facultyName" readonly>
                </div>

                <div class="cabin-form-group">
                    <label for="editCabinLocation">Cabin Location</label>
                    <input type="text" id="editCabinLocation" name="cabinLocation"
                           placeholder="e.g. MA-504" required>
                </div>

                <div class="cabin-modal-actions">
                    <button type="button" class="cabin-btn cabin-btn-cancel" data-close-modal>Cancel</button>
                    <button type="submit" class="cabin-btn cabin-btn-primary">Save changes</button>
                </div>
            </form>
        </div>
    </div>

    <!-- ===================== DELETE CONFIRM MODAL ===================== -->
    <div class="cabin-modal-overlay" id="deleteCabinModal" aria-hidden="true">
        <div class="cabin-modal cabin-modal-sm" role="dialog" aria-modal="true" aria-labelledby="deleteCabinModalTitle">
            <div class="cabin-modal-header">
                <h2 id="deleteCabinModalTitle">Delete Cabin Location</h2>
                <button type="button" class="cabin-modal-close" data-close-modal>
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>

            <div class="cabin-modal-body">
                <p>Are you sure you want to delete the cabin location for
                    <strong id="deleteFacultyNameDisplay">this faculty member</strong>? This action cannot be undone.
                </p>
            </div>

            <form class="cabin-modal-form" action="<%= deleteUrl %>" method="post">
                <input type="hidden" id="deleteFacultyName" name="facultyName">
                <div class="cabin-modal-actions">
                    <button type="button" class="cabin-btn cabin-btn-cancel" data-close-modal>Cancel</button>
                    <button type="submit" class="cabin-btn cabin-btn-danger">Delete</button>
                </div>
            </form>
        </div>
    </div>

    

</body>

</html>
