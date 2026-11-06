<%@ page contentType="text/html; charset=UTF-8" language="java"
         import="java.util.*, java.time.*, java.time.format.DateTimeFormatter" %>
<%!
    

    /* ====================== ROOMS PER FLOOR (hardcoded) ======================
       Each room: { roomId, "LAB" or "CLASS", capacity ("" if none) }
       Floors 1 to 6 are empty: add their rooms the same way as floor 0.
       ======================================================================== */
    static final Map<Integer, String[][]> ROOMS = new HashMap<Integer, String[][]>();
    static {
        ROOMS.put(0, new String[][] {
            {"MA001","CLASS","74"}, {"MA002","LAB",""},   {"MA003","LAB",""},   {"MA004","LAB",""},
            {"MA005","CLASS","74"}, {"MA006","CLASS","72"}, {"MA007","LAB",""}, {"MA008","LAB",""},
            {"MA009","LAB",""},     {"MA010","CLASS","72"}, {"MA011","CLASS","74"}, {"MA012","LAB",""},
            {"MA013","LAB",""},     {"MA014","LAB",""},   {"MA015","LAB",""},   {"MA016","LAB",""},
            {"MB001","CLASS","73"}, {"MB002","LAB",""},   {"MB005","LAB",""},   {"MB006","CLASS","74"},
            {"MB007","CLASS","72"}, {"MB008","LAB",""},   {"MB009","CLASS","27"}, {"MB010","LAB","55"},
            {"MB011","CLASS","72"}, {"MB012","CLASS","74"}, {"MB013","LAB","30"}, {"MB014","LAB",""},
            {"MB015","LAB",""},     {"MB016","LAB",""},   {"MB017","LAB",""}
        });
        ROOMS.put(1, new String[][] { 
            {"MA101","CLASS","74"},{"MA102","LAB",""},{"MA103","LAB",""},{"MA104","LAB","30"},{"MA105","CLASS","74"},{"MA106","CLASS","74"},
            {"MA107","LAB",""},{"MA108","LAB",""},{"MA109","LAB",""},{"MA110","CLASS","72"},{"MA111","CLASS","74"},
            {"MA112","LAB","21"},{"MA113","LAB",""},{"MA114","LAB","60"},{"MA115","LAB","40"},{"MA116","LAB",""},{"MB101","CLASS","74"},
            {"MB102","LAB",""},{"MB104","CLASS","74"},{"MB105","CLASS","72"},{"MB106","LAB",""},
            {"MB108","LAB",""},{"MB109","LAB","54"},{"MB110","CLASS","74"},{"MB111","LAB","30"},{"MB112","LAB",""},
            {"MB112A","LAB",""},{"MB113","LAB","30"},{"MCR102C10","LAB",""},{"MCR102C8","LAB",""}
        });
        ROOMS.put(2, new String[][] { 
            {"MA201","CLASS","74"},{"MA202","LAB","52"},{"MA203","LAB","52"},{"MA204","LAB","20"},{"MA205","CLASS","74"},{"MA206","CLASS","72"},
            {"MA207","LAB","36"},{"MA209","LAB","36"},{"MA210","CLASS","72"},{"MA211","CLASS","74"},{"MA212","LAB",""},{"MA214","LAB",""},
            {"MA213D","LAB","24"},{"MA213E","LAB",""},{"MA213F","LAB","24"},{"MB201","CLASS","74"},{"MB202","LAB","66"},{"MB203","LAB","66"},
            {"MB204","CLASS","74"},{"MB205A","LAB","60"},{"MB205","CLASS","72"},{"MB207","CLASS","72"},{"MB208","CLASS","72"},{"MB209","CLASS","72"},
            {"MB210","LAB","30"},{"MB211","CLASS","27"},{"MB213","LAB","80"},{"MB214","LAB",""},{"MC213","LAB","26"},{"MC223","LAB","26"},
            {"MC222","LAB","26"},{"MC221","LAB","26"},{"MC220","LAB","26"},{"MC216","LAB","26"},{"MC215","LAB","26"},{"MC214","LAB","58"}
         });
        ROOMS.put(3, new String[][] { 
            {"MA301","CLASS","74"},{"MA304","LAB","20"},{"MA305","CLASS","74"},{"MA306","LAB","30"},{"MA306A","LAB","30"},{"MA308A","LAB","30"},
            {"MA308","LAB","30"},{"MA309","CLASS","74"},{"MA310","LAB",""},{"MA311","LAB",""},{"MA312","LAB",""},{"MA313","LAB",""},{"MA314","LAB",""},
            {"MA314A","LAB",""},{"MA314B","LAB",""},{"MB301","CLASS","74"},{"MB302","LAB","55"},{"MB303","LAB","55"},{"MB304","CLASS","74"},
            {"MB305","CLASS","74"},{"MB306","LAB",""},{"MB308","CLASS","72"},{"MB309","CLASS","74"},{"MB310","CLASS","74"},{"MB311","LAB","70"},
            {"MB312","LAB","70"},{"MB313","LAB",""},{"MB314","LAB","60"},{"MB316","CLASS",""},{"MC309","LAB","56"},{"MC314","LAB","56"},
            {"MC315","LAB","30"},{"MC316","LAB","28"},{"MC317","LAB","28"}
         });
        ROOMS.put(4, new String[][] { 
            {"MA401","CLASS","74"},{"MA402","CLASS","63"},{"MA403","CLASS","63"},{"MA405","CLASS","74"},{"MA406","CLASS","63"},{"MA407","CLASS","63"},
            {"MA408","CLASS","63"}, {"MA409","CLASS","63"}, {"MA410","CLASS","63"}, {"MA411","CLASS","74"}, {"MA413","CLASS","63"},{"MA414","CLASS","63"},
            {"MA414","CLASS","63"},{"MA415","CLASS","63"},{"MA416","CLASS","63"},{"MB401","CLASS","74"},{"MB403","CLASS","70"},{"MB404","CLASS","74"},
            {"MB405","CLASS","63"},{"MB406","CLASS","63"},{"MB407","CLASS","63"},{"MB408","CLASS","63"},{"MB409","CLASS","63"},{"MB410","CLASS","74"},
            {"MB412","LAB","70"},{"MB414","CLASS","90"},{"MC4L2-1","LAB","62"},{"MC4L2-2","LAB","62"}
        });
        ROOMS.put(5, new String[][] { 
            {"MA501","CLASS","74"},{"MA502","LAB","30"},{"MA503","LAB","30"},{"MA504","LAB","30"},{"MA505","LAB","30"},{"MA506","CLASS","74"},{"MA507","CLASS","72"},
            {"MA508","CLASS","72"},{"MA509","CLASS","72"},{"MA510","CLASS","72"},{"MA511","CLASS","72"},{"MA512","CLASS","72"},{"MA513","LAB","56"},{"MA514","LAB","56"},
            {"MA515","LAB",""},{"MA516","LAB","30"},{"MA517","LAB",""},{"MA518","LAB",""},{"MA519","LAB","30"},{"MB501","CLASS","74"},{"MB502","LAB","30"},{"MB503","LAB","30"},
            {"MB503","LAB","30"},{"MB504","LAB","30"},{"MB505","CLASS","30"},{"MB506","CLASS","74"},{"MB507","CLASS","72"},{"MB508","CLASS","72"},{"MB509","CLASS","72"},
            {"MB510","CLASS","72"},{"MB511","CLASS","72"},{"MB512","CLASS","74"},{"MB513","LAB","56"},{"MB514","LAB",""},{"MB515","LAB",""},{"MB516","LAB",""},{"MB517","LAB",""}
         });
        ROOMS.put(6, new String[][] { 
            {"MA601","CLASS","74"},{"MA602","LAB",""},{"MA603","LAB","48"},{"MA604","LAB",""},{"MA605","LAB",""},{"MA606","CLASS","74"},{"MA607-A","CLASS","24"},{"MA607-B","CLASS","16"},
            {"MA608","CLASS","82"},{"MA609","CLASS","72"},{"MA610","CLASS","72"},{"MA611","CLASS","72"},{"MA612","CLASS","74"},{"MA613","LAB",""},{"MA614","LAB",""},{"MA615","LAB",""},
            {"MA616","LAB",""},{"MA617","LAB",""},{"MA618","LAB",""},{"MB601","CLASS","74"},{"MB602","LAB",""},{"MB603","LAB",""},{"MB604","LAB","30"},{"MB605","LAB","30"},
            {"MB605","LAB","30"},{"MB606","CLASS","74"},{"MB607","CLASS","72"},{"MB608","CLASS","72"},{"MB609","CLASS","72"},{"MB662","LAB",""},{"MB663","LAB",""},{"MB610","CLASS","72"},
            {"MB611","CLASS","72"},{"MB612","CLASS","74"},{"MB613","LAB",""},{"MB614","LAB",""},{"MB615","LAB",""}, {"MB616","LAB",""}
         });
    }
%>
<%
    String ctx = request.getContextPath();
    String reserveUrl = ctx + "/prof_reserve_class";   // your servlet


    Map<String, String> bookedRooms = (Map<String, String>) request.getAttribute("bookedRooms");
    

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

    // ---- Dates: today (if Mon-Fri) and the next working day ----
    List<LocalDate> tempDates = new ArrayList<LocalDate>();
    LocalDate d = LocalDate.now();
    if (d.getDayOfWeek().getValue() <= 5) tempDates.add(d);
    do { d = d.plusDays(1); } while (d.getDayOfWeek().getValue() > 5);
    tempDates.add(d);

    // today is not offered when every slot has already ended
    LocalDate rcToday = LocalDate.now();
    LocalTime rcNow = LocalTime.now();
    boolean todayHasSlots = false;
    for (String[] s : slots) {
        if (LocalTime.parse(s[0].substring(6, 11)).isAfter(rcNow)) todayHasSlots = true;
    }
    if (!todayHasSlots) tempDates.remove(rcToday);

    DateTimeFormatter df = DateTimeFormatter.ofPattern("EEEE, dd MMM yyyy", Locale.ENGLISH);

    // ---- Current selection (from the request, with safe defaults) ----
    Integer floor = 0;
    try { floor = Integer.valueOf(request.getParameter("floor")); } catch (Exception ignore) { }
    if (floor < 0 || floor > 6) floor = 0;

    String dayOrDate = tempDates.get(0).toString();
    String reqDay = request.getParameter("dayOrDate");
    for (LocalDate x : tempDates) if (x.toString().equals(reqDay)) dayOrDate = x.toString();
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
    if (reqDay == null || reqSlot == null ) {
        response.sendRedirect(reserveUrl + "?floor=" + floor + "&dayOrDate=" + dayOrDate + "&slot=" + slot);
        return;
    }

    String[][] floorRooms = ROOMS.get(floor);
%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Reserve Class | MU Campus Scheduler</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <link rel="stylesheet" href="<%= ctx %>/base.css">
    <link rel="stylesheet" href="<%= ctx %>/professor/p_css/dropdown.css">
    <link rel="stylesheet" href="<%= ctx %>/professor/p_css/prof_reserve_class.css">

    <script src="<%= ctx %>/professor/p_js/dropdown.js"></script>
    <script src="<%= ctx %>/professor/p_js/prof_reserve_class.js" defer></script>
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

                <div class="vc-head">
                    <div>
                        <h1 class="welcome-title">Reserve Class</h1>
                        <p class="welcome-subtitle">Pick a green location to book it for the selected date and time.</p>
                    </div>
                </div>
                <hr class="divider">

                <div class="vc-wrap">

                    <!-- Floors 0 - 6 -->
                    <nav class="vc-floors" aria-label="Floors">
                        <% for (int f = 0; f <= 6; f++) { %>
                        <a class="vc-floor-btn <%= f == floor ? "active" : "" %>"
                           href="<%= reserveUrl %>?floor=<%= f %>&dayOrDate=<%= dayOrDate %>&slot=<%= slot %>">
                            <i class="fa-regular fa-building"></i> Floor <%= f %>
                        </a>
                        <% } %>
                    </nav>

                    <section class="vc-main">
                        <div class="vc-toolbar">
                            <!-- Date + time filter: submits to the servlet when changed -->
                            <form class="vc-filters" id="vcFilterForm" action="<%= reserveUrl %>" method="get">
                                <input type="hidden" name="floor" value="<%= floor %>">

                                <div class="vc-field">
                                    <label for="vcDay">Date</label>
                                    <select id="vcDay" name="dayOrDate">
                                        <% for (LocalDate x : tempDates) { %>
                                        <option value="<%= x %>" <%= x.toString().equals(dayOrDate) ? "selected" : "" %>><%= df.format(x) %></option>
                                        <% } %>
                                    </select>
                                </div>

                                <div class="vc-field">
                                    <label for="vcSlot">Time Slot</label>
                                    <select id="vcSlot" name="slot">
                                        <% for (String[] s : slots) { %>
                                        <option value="<%= s[0] %>" <%= s[0].equals(slot) ? "selected" : "" %>><%= s[1] %></option>
                                        <% } %>
                                    </select>
                                </div>
                                <noscript><button type="submit">Show</button></noscript>
                            </form>

                            <div class="vc-legend">
                                <span><i class="vc-dot vc-dot-free"></i>Available</span>
                                <span><i class="vc-dot vc-dot-booked"></i>Booked</span>
                            </div>
                        </div>

                        <div class="vc-info" role="status">
                            Showing Floor <%= floor %> for <%= whenLabel %>, <%= slotLabel %>.
                        </div>

                        <% if (floorRooms.length == 0) { %>
                        <div class="vc-empty">No rooms have been added for Floor <%= floor %> yet.</div>
                        <% } %>

                        <%
                            String[][] groups = { {"LAB", "Labs", "fa-flask"}, {"CLASS", "Classes", "fa-chalkboard-user"} };
                            for (String[] g : groups) {
                                boolean any = false;
                                for (String[] rm : floorRooms) if (g[0].equals(rm[1])) { any = true; break; }
                                if (!any) continue;
                        %>
                        <h2 class="vc-section-title"><i class="fa-solid <%= g[2] %>"></i> <%= g[1] %></h2>
                        <div class="vc-grid">
                            <% for (String[] rm : floorRooms) {
                                   if (!g[0].equals(rm[1])) continue;
                                   String cls = bookedRooms.containsKey(rm[0]) ? "booked" : "free";
                            %>
                            <%
                                   String typeText = rm.length > 3 ? rm[3] : ("LAB".equals(g[0]) ? "Lab" : "Classroom");
                                   String capText = rm[2].isEmpty() ? "&ndash;" : rm[2];
                                   if ("booked".equals(cls)) {
                            %>
                            <div class="vc-room booked">
                                <span class="vc-room-id"><%= rm[0] %></span>
                                <span class="vc-room-type"><%= typeText %></span>
                                <span class="vc-room-cap"><i class="fa-solid fa-user"></i> <%= capText %></span>
                            </div>
                            <% } else { %>
                            <button type="button" class="vc-room free"
                                    data-room="<%= rm[0] %>"
                                    data-kind="<%= "LAB".equals(g[0]) ? "lab" : "classroom" %>">
                                <span class="vc-room-id"><%= rm[0] %></span>
                                <span class="vc-room-type"><%= typeText %></span>
                                <span class="vc-room-cap"><i class="fa-solid fa-user"></i> <%= capText %></span>
                            </button>
                            <% } %>
                            <% } %>
                        </div>
                        <% } %>
                    </section>
                </div>
            </div>
        </div>
    </div>

    <!-- Confirm popup: posts to the servlet -->
    <div class="vc-modal-overlay" id="vcModal" aria-hidden="true"
         data-floor="Floor <%= floor %>"
         data-when="<%= whenLabel %>"
         data-time="<%= slotLabel %>">
        <div class="vc-modal" role="dialog" aria-modal="true" aria-labelledby="vcModalTitle">
            <div class="vc-modal-header">
                <h2 id="vcModalTitle"></h2>
                <button type="button" class="vc-modal-close" data-vc-close aria-label="Close">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>

            <form action="<%= reserveUrl %>" method="post">
                <input type="hidden" name="roomId" id="vcRoomId">
                <input type="hidden" name="floor" value="<%= floor %>">
                <input type="hidden" name="dayOrDate" value="<%= dayOrDate %>">
                <input type="hidden" name="slot" value="<%= slot %>">

                <div class="vc-modal-body">
                    <p id="vcModalText"></p>
                    <dl class="vc-modal-details" id="vcModalDetails"></dl>
                </div>
                <div class="vc-modal-actions">
                    <button type="button" class="vc-btn vc-btn-cancel" data-vc-close>Cancel</button>
                    <button type="submit" class="vc-btn" id="vcModalConfirm">Book Location</button>
                </div>
            </form>
        </div>
    </div>
</body>

</html>
