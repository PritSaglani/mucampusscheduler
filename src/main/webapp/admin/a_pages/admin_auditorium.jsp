<%@ page contentType="text/html; charset=UTF-8" language="java"
         import="java.util.*, java.time.*, java.time.format.DateTimeFormatter" %>
<%
    String activePage = "admin_auditorium";   
    String ctx = request.getContextPath();
    String audUrl = ctx + "/admin_auditorium";            
    String requestsUrl = ctx + "/admin_booking_requests"; 
    
       
    Map<String, String> bookedAuds = (Map<String, String>) request.getAttribute("bookedAuds");
    
        String[][] auds = {
        {"MC301", "Conference Hall"},
        {"MC501", "Seminar Hall"},
        {"MC601", "Seminar Hall"},
        {"PG3I",  "Inner Seminar Hall"},
        {"PG3O",  "Outer Seminar Hall"},
        {"PG4",   "Auditorium"}
    };

    // ---- Time slots: 7:30-8:30 AM ... 6:30-7:30 PM ----
    DateTimeFormatter tf = DateTimeFormatter.ofPattern("h:mm a", Locale.ENGLISH);
    DateTimeFormatter vf = DateTimeFormatter.ofPattern("HH:mm");
    List<String[]> slots = new ArrayList<String[]>();
    LocalTime t = LocalTime.of(7, 30);
    for (int i = 0; i < 12; i++) {
        LocalTime e = t.plusHours(1);
        slots.add(new String[]{ vf.format(t) + "-" + vf.format(e), tf.format(t) + " - " + tf.format(e) });
        t = e;
    }

    // ---- Dates: 7 working days (Mon-Fri), starting today ----
    LocalDate rcToday = LocalDate.now();
    LocalTime rcNow = LocalTime.now();
    boolean todayHasSlots = false;
    for (String[] s : slots) {
        if (LocalTime.parse(s[0].substring(6, 11)).isAfter(rcNow)) todayHasSlots = true;
    }

    List<LocalDate> dates = new ArrayList<LocalDate>();
    LocalDate d = rcToday;
    // today is offered only if it is a working day and has a slot that has not ended
    if (d.getDayOfWeek().getValue() <= 5 && todayHasSlots) dates.add(d);
    while (dates.size() < 7) {
        d = d.plusDays(1);
        if (d.getDayOfWeek().getValue() <= 5) dates.add(d);
    }

    DateTimeFormatter df = DateTimeFormatter.ofPattern("EEEE, dd MMM yyyy", Locale.ENGLISH);

    // ---- Current selection (from the request, with safe defaults) ----
    String dayOrDate = dates.get(0).toString();
    String reqDay = request.getParameter("dayOrDate");
    for (LocalDate x : dates) if (x.toString().equals(reqDay)) dayOrDate = x.toString();
    String whenLabel = df.format(LocalDate.parse(dayOrDate));

    // today: hide time slots that have already ended
    if (dayOrDate.equals(rcToday.toString())) {
        for (java.util.Iterator<String[]> it = slots.iterator(); it.hasNext();) {
            if (!LocalTime.parse(it.next()[0].substring(6, 11)).isAfter(rcNow)) it.remove();
        }
    }

    // selected slot (first available one if the requested slot is not in the list)
    String reqSlot = request.getParameter("slot");
    String slot = slots.get(0)[0];
    String slotLabel = slots.get(0)[1];
    boolean slotFound = false;
    for (String[] s : slots) {
        if (s[0].equals(reqSlot)) { slot = s[0]; slotLabel = s[1]; slotFound = true; }
    }

    // First open, or the date/slot in the URL is no longer valid: reload with valid ones,
    // so the servlet fetches data for exactly what is shown
    if (reqDay == null || !reqDay.equals(dayOrDate) || reqSlot == null || !slotFound) {
        response.sendRedirect(audUrl + "?dayOrDate=" + dayOrDate + "&slot=" + slot);
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Reserve Auditorium | MU Campus Scheduler</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <link rel="stylesheet" href="<%= ctx %>/base.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/sidebar.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/dropdown.css">
    <link rel="stylesheet" href="<%= ctx %>/admin/a_css/admin_auditorium.css">

    <script src="<%= ctx %>/admin/a_js/sidebar.js"></script>
    <script src="<%= ctx %>/admin/a_js/dropdown.js"></script>
    <script src="<%= ctx %>/admin/a_js/admin_auditorium.js" defer></script>
</head>

<body>
    <div class="layout">

        <%@ include file="/admin/a_pages/sidebar.jsp" %>

        <div class="main">

            <%@ include file="/admin/a_pages/dropdown.jsp" %>

            <div class="page-content">
                <section class="aa-main">

                    <!-- Heading on the left, Booking Requests button on the far right -->
                    <div class="aa-head">
                        <h1 class="aa-title"><i class="fa-solid fa-building-columns"></i> Reserve Auditorium</h1>
                        <a class="aa-requests-btn" href="<%= requestsUrl %>">
                            <i class="fa-solid fa-inbox"></i> Booking Requests
                        </a>
                    </div>

                    <div class="aa-toolbar">
                        <!-- Date + time filter: submits to the servlet when changed -->
                        <form class="aa-filters" id="aaFilterForm" action="<%= audUrl %>" method="get">
                            <div class="aa-field">
                                <label for="aaDay">Date</label>
                                <select id="aaDay" name="dayOrDate">
                                    <% for (LocalDate x : dates) { %>
                                    <option value="<%= x %>" <%= x.toString().equals(dayOrDate) ? "selected" : "" %>><%= df.format(x) %></option>
                                    <% } %>
                                </select>
                            </div>

                            <div class="aa-field">
                                <label for="aaSlot">Time Slot</label>
                                <select id="aaSlot" name="slot">
                                    <% for (String[] s : slots) { %>
                                    <option value="<%= s[0] %>" <%= s[0].equals(slot) ? "selected" : "" %>><%= s[1] %></option>
                                    <% } %>
                                </select>
                            </div>
                            <noscript><button type="submit">Show</button></noscript>
                        </form>

                        <div class="aa-legend">
                            <span><i class="aa-dot aa-dot-free"></i>Available</span>
                            <span><i class="aa-dot aa-dot-admin"></i>Booked by Admin</span>
                            <span><i class="aa-dot aa-dot-prof"></i>Booked by Professor</span>
                        </div>
                    </div>

                    <div class="aa-info" role="status">
                        Showing auditoriums for <%= whenLabel %>, <%= slotLabel %>.
                    </div>

                    <div class="aa-grid">
                        <% for (String[] a : auds) {
                               String by  = bookedAuds.get(a[0]);
                               String cls = "admin".equalsIgnoreCase(by) ? "admin"
                                          : "professor".equalsIgnoreCase(by) ? "professor" : "free";
                               String statusText = "admin".equals(cls) ? "Booked by Admin"
                                                 : "professor".equals(cls) ? "Booked by Professor" : "Available";
                        %>
                        <button type="button" class="aa-room <%= cls %>"
                                data-id="<%= a[0] %>" data-name="<%= a[1] %>"
                                data-mode="<%= "free".equals(cls) ? "book" : "delete" %>"
                                data-by="<%= cls %>">
                            <span class="aa-name"><%= a[1] %></span>
                            <span class="aa-id"><%= a[0] %></span>
                            <span class="aa-status"><%= statusText %></span>
                        </button>
                        <% } %>
                    </div>

                </section>
            </div>
        </div>
    </div>

    <!-- Popup: book (with reason) or delete -->
    <div class="aa-modal-overlay" id="aaModal" aria-hidden="true"
         data-when="<%= whenLabel %>"
         data-time="<%= slotLabel %>">
        <div class="aa-modal" role="dialog" aria-modal="true" aria-labelledby="aaModalTitle">
            <div class="aa-modal-header">
                <h2 id="aaModalTitle"></h2>
                <button type="button" class="aa-modal-close" data-aa-close aria-label="Close">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>

            <form action="<%= audUrl %>" method="post" id="aaForm">
                <input type="hidden" name="action" id="aaAction">
                <input type="hidden" name="audId" id="aaAudId">
                <input type="hidden" name="dayOrDate" value="<%= dayOrDate %>">
                <input type="hidden" name="slot" value="<%= slot %>">

                <div class="aa-modal-body">
                    <p id="aaModalText"></p>
                    <dl class="aa-modal-details" id="aaModalDetails"></dl>

                    <div id="aaReasonBox">
                        <label for="aaReason">Reason for booking</label>
                        <textarea id="aaReason" name="reason" rows="4" maxlength="300"
                                  placeholder="Write why this hall is being booked"></textarea>
                        <p class="aa-modal-error" id="aaModalError" hidden>Please write the reason for booking.</p>
                    </div>
                </div>
                <div class="aa-modal-actions">
                    <button type="button" class="aa-btn aa-btn-cancel" data-aa-close>Cancel</button>
                    <button type="submit" class="aa-btn" id="aaConfirm">Confirm</button>
                </div>
            </form>
        </div>
    </div>
</body>

</html>
