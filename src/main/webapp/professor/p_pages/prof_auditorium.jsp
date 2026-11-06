<%@ page contentType="text/html; charset=UTF-8" language="java"
         import="java.util.*, java.time.*, java.time.format.DateTimeFormatter" %>
<%
    String ctx = request.getContextPath();
    String audUrl = ctx + "/prof_auditorium";   // your servlet

    /* ===== DATA THE SERVLET SETS =====
       bookedAuds   Map<String,String>   auditoriumId -> "booked"
                    (only auditoriums that are booked; all others show as available) */
    Map<String, String> bookedAuds = (Map<String, String>) request.getAttribute("bookedAuds");
    if (bookedAuds == null) {
        response.sendRedirect(audUrl);
        return;
    }

    /* ===== AUDITORIUMS (hardcoded) : { id, name } ===== */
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
    <link rel="stylesheet" href="<%= ctx %>/professor/p_css/dropdown.css">
    <link rel="stylesheet" href="<%= ctx %>/professor/p_css/prof_auditorium.css">

    <script src="<%= ctx %>/professor/p_js/dropdown.js"></script>
    <script src="<%= ctx %>/professor/p_js/prof_auditorium.js" defer></script>
</head>

<body>
    <div class="layout">
        <div class="main">

            <header class="topbar">
                <div class="brand-title">MU CAMPUS SCHEDULER</div>

                <div class="topbar-right">
                    <%@ include file="/professor/p_pages/dropdown.jsp" %>
                </div>
            </header>

            <div class="page-content">

                <div class="au-head">
                    <div>
                        <h1 class="welcome-title">Reserve Auditorium</h1>
                        <p class="welcome-subtitle">Pick a green hall to send a booking request for the selected date and time.</p>
                    </div>
                </div>
                <hr class="divider">

                <div class="au-toolbar">
                    <!-- Date + time filter: submits to the servlet when changed -->
                    <form class="au-filters" id="auFilterForm" action="<%= audUrl %>" method="get">
                        <div class="au-field">
                            <label for="auDay">Date</label>
                            <select id="auDay" name="dayOrDate">
                                <% for (LocalDate x : dates) { %>
                                <option value="<%= x %>" <%= x.toString().equals(dayOrDate) ? "selected" : "" %>><%= df.format(x) %></option>
                                <% } %>
                            </select>
                        </div>

                        <div class="au-field">
                            <label for="auSlot">Time Slot</label>
                            <select id="auSlot" name="slot">
                                <% for (String[] s : slots) { %>
                                <option value="<%= s[0] %>" <%= s[0].equals(slot) ? "selected" : "" %>><%= s[1] %></option>
                                <% } %>
                            </select>
                        </div>
                        <noscript><button type="submit">Show</button></noscript>
                    </form>

                    <div class="au-legend">
                        <span><i class="au-dot au-dot-free"></i>Available</span>
                        <span><i class="au-dot au-dot-booked"></i>Booked</span>
                    </div>
                </div>

                <div class="au-info" role="status">
                    Showing auditoriums for <%= whenLabel %>, <%= slotLabel %>.
                </div>

                <div class="au-grid">
                    <% for (String[] a : auds) {
                           boolean booked = bookedAuds.containsKey(a[0]);
                           if (booked) {
                    %>
                    <div class="au-room booked">
                        <span class="au-name"><%= a[1] %></span>
                        <span class="au-id"><%= a[0] %></span>
                        <span class="au-status">Booked</span>
                    </div>
                    <% } else { %>
                    <button type="button" class="au-room free"
                            data-id="<%= a[0] %>" data-name="<%= a[1] %>">
                        <span class="au-name"><%= a[1] %></span>
                        <span class="au-id"><%= a[0] %></span>
                        <span class="au-status">Available</span>
                    </button>
                    <% } } %>
                </div>

            </div>
        </div>
    </div>

    <!-- Request popup: posts to the servlet -->
    <div class="au-modal-overlay" id="auModal" aria-hidden="true"
         data-when="<%= whenLabel %>"
         data-time="<%= slotLabel %>">
        <div class="au-modal" role="dialog" aria-modal="true" aria-labelledby="auModalTitle">
            <div class="au-modal-header">
                <h2 id="auModalTitle"></h2>
                <button type="button" class="au-modal-close" data-au-close aria-label="Close">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>

            <form action="<%= audUrl %>" method="post" id="auRequestForm">
                <input type="hidden" name="audId" id="auAudId">
                <input type="hidden" name="dayOrDate" value="<%= dayOrDate %>">
                <input type="hidden" name="slot" value="<%= slot %>">

                <div class="au-modal-body">
                    <dl class="au-modal-details" id="auModalDetails"></dl>

                    <label for="auReason">Reason for booking</label>
                    <textarea id="auReason" name="reason" rows="4" maxlength="300"
                              placeholder="Write why you need this hall" required></textarea>
                    <p class="au-modal-error" id="auModalError" hidden>Please write the reason for booking.</p>
                </div>
                <div class="au-modal-actions">
                    <button type="button" class="au-btn au-btn-cancel" data-au-close>Cancel</button>
                    <button type="submit" class="au-btn" id="auSend">Send Request</button>
                </div>
            </form>
        </div>
    </div>
</body>

</html>
