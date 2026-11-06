<%@ page contentType="text/html; charset=UTF-8" language="java"
         import="java.util.*, java.time.*, java.time.format.DateTimeFormatter" %>
<%!
       
    static String hallName(String id) {
        if ("MC301".equals(id)) return "Conference Hall";
        if ("MC501".equals(id) || "MC601".equals(id)) return "Seminar Hall";
        if ("PG3I".equals(id)) return "Inner Seminar Hall";
        if ("PG3O".equals(id)) return "Outer Seminar Hall";
        if ("PG4".equals(id)) return "Auditorium";
        return "";
    }

    // 2026-10-26 -> Mon, 26 Oct 2026
    static String niceDate(String d) {
        try {
            return LocalDate.parse(d).format(DateTimeFormatter.ofPattern("EEE, dd MMM yyyy", Locale.ENGLISH));
        } catch (Exception e) {
            return d;
        }
    }

    // 07:30-08:30 -> 7:30 AM - 8:30 AM
    static String niceSlot(String s) {
        try {
            DateTimeFormatter f = DateTimeFormatter.ofPattern("h:mm a", Locale.ENGLISH);
            return LocalTime.parse(s.substring(0, 5)).format(f) + " - " + LocalTime.parse(s.substring(6, 11)).format(f);
        } catch (Exception e) {
            return s;
        }
    }
%>
<%
    String activePage = "admin_auditorium";   // must match the name your sidebar.jsp checks
    String ctx = request.getContextPath();
    String reqUrl = ctx + "/admin_booking_requests";   // your servlet
    List<String[]> reqs = (List<String[]>) request.getAttribute("requests");
    String message = (String) request.getAttribute("message");
    String error   = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Booking Requests | MU Campus Scheduler</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <link rel="stylesheet" href="<%= ctx %>/base.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/sidebar.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/dropdown.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/admin_booking_requests.css">

    <script src="<%= ctx %>/admin/a_js/sidebar.js"></script>
    <script src="<%= ctx %>/admin/a_js/dropdown.js"></script>
    <script src="<%= ctx %>/admin/a_js/admin_booking_requests.js" defer></script>
</head>

<body>
    <div class="layout">

        <%@ include file="/admin/a_pages/sidebar.jsp" %>

        <div class="main">

            <%@ include file="/admin/a_pages/dropdown.jsp" %>

            <div class="page-content">
                <section class="br-main">

                    <div class="br-head">
                        <h1 class="br-title"><i class="fa-solid fa-inbox"></i> Booking Requests</h1>
                        <span class="br-count"><%= reqs.size() %> pending</span>
                    </div>

                    <% if (message != null && !message.isEmpty()) { %>
                    <div class="br-notice br-notice-ok" role="status"><%= message %></div>
                    <% } %>
                    <% if (error != null && !error.isEmpty()) { %>
                    <div class="br-notice br-notice-error" role="alert"><%= error %></div>
                    <% } %>

                    <% if (reqs.isEmpty()) { %>
                    <div class="br-empty">
                        <i class="fa-regular fa-circle-check"></i>
                        <p>No pending booking requests.</p>
                    </div>
                    <% } else { %>
                    <div class="br-table-wrap">
                        <table class="br-table">
                            <thead>
                                <tr>
                                    <th>Auditorium</th>
                                    <th>Professor ID</th>
                                    <th>Professor Name</th>
                                    <th>Requested On</th>
                                    <th>Booking Date</th>
                                    <th>Time Slot</th>
                                    <th>Reason</th>
                                    <th class="br-col-action">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (String[] r : reqs) {
                                       String hall = hallName(r[2]);
                                       String hallText = hall.isEmpty() ? r[2] : hall + " (" + r[2] + ")";
                                       String profName = (r[1] == null || r[1].isEmpty()) ? "" : r[1];
                                %>
                                <tr data-per="<%= r[0] %>"
                                    data-prof="<%= profName %>"
                                    data-aud="<%= r[2] %>"
                                    data-hall="<%= hallText %>"
                                    data-date="<%= r[3] %>"
                                    data-datelabel="<%= niceDate(r[3]) %>"
                                    data-slot="<%= r[4] %>"
                                    data-slotlabel="<%= niceSlot(r[4]) %>">
                                    <td>
                                        <span class="br-strong"><%= hall.isEmpty() ? r[2] : hall %></span>
                                        <span class="br-sub"><%= r[2] %></span>
                                    </td>
                                    <td><%= r[0] %></td>
                                    <td><%= profName.isEmpty() ? "<span class='br-sub'>Unknown</span>" : profName %></td>
                                    <td><%= niceDate(r[6]) %></td>
                                    <td><%= niceDate(r[3]) %></td>
                                    <td><%= niceSlot(r[4]) %></td>
                                    <td class="br-reason"><%= r[5] %></td>
                                    <td class="br-col-action">
                                        <div class="br-actions">
                                            <button type="button" class="br-btn br-approve" data-action="approve">
                                                <i class="fa-solid fa-check"></i> Approve
                                            </button>
                                            <button type="button" class="br-btn br-cancel" data-action="cancel">
                                                <i class="fa-solid fa-xmark"></i> Cancel
                                            </button>
                                        </div>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                    <% } %>

                </section>
            </div>
        </div>
    </div>

    <!-- Confirm popup (used for both approve and cancel) -->
    <div class="br-modal-overlay" id="brModal" aria-hidden="true">
        <div class="br-modal" role="dialog" aria-modal="true" aria-labelledby="brModalTitle">
            <div class="br-modal-header">
                <h2 id="brModalTitle"></h2>
                <button type="button" class="br-modal-close" data-br-close aria-label="Close">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>

            <form action="<%= reqUrl %>" method="post" id="brForm">
                <input type="hidden" name="action" id="brAction">
                <input type="hidden" name="perId" id="brPer">
                <input type="hidden" name="audId" id="brAud">
                <input type="hidden" name="dayOrDate" id="brDate">
                <input type="hidden" name="slot" id="brSlot">

                <div class="br-modal-body">
                    <p id="brModalText"></p>
                    <dl class="br-modal-details" id="brModalDetails"></dl>
                </div>
                <div class="br-modal-actions">
                    <button type="button" class="br-btn br-back" data-br-close>Go back</button>
                    <button type="submit" class="br-btn" id="brConfirm">Confirm</button>
                </div>
            </form>
        </div>
    </div>
</body>

</html>
