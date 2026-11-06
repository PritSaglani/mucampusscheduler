package emails;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

/**
 * Builds the "ticket style" email the professor receives when the admin
 * approves or cancels a hall booking request.
 * Sending is done by the existing emailutil.sendEmail(...).
 */
public class bookingdecisionemail {

    private static final String LOGO_URL =
            "https://gradehistory.marwadiuniversity.ac.in:553/images/mu-logo.png";

    // ---------- public helpers ----------

    public static String subject(boolean approved, String audId, String dayOrDate) {
        return (approved ? "Booking Confirmed - " : "Booking Request Declined - ")
                + hallName(audId) + " | " + shortDate(dayOrDate);
    }

    public static String build(boolean approved, String name, String audId,
                               String dayOrDate, String slot, String reason) {

        String hall = esc(hallName(audId));
        LocalDate d = parse(dayOrDate);
        String dayNum  = d == null ? "--" : String.valueOf(d.getDayOfMonth());
        String month   = d == null ? esc(dayOrDate) : d.format(DateTimeFormatter.ofPattern("MMM yyyy", Locale.ENGLISH)).toUpperCase();
        String weekday = d == null ? "" : d.format(DateTimeFormatter.ofPattern("EEEE", Locale.ENGLISH)).toUpperCase();
        String time    = esc(niceSlot(slot));
        String purpose = (reason == null || reason.trim().isEmpty()) ? "-" : esc(reason.trim());

        // theme
        String accent   = approved ? "#0e9f6e" : "#e0452f";
        String accent2  = approved ? "#0b7a8f" : "#f08a24";
        String soft     = approved ? "#e6f7f0" : "#fdeeea";
        String icon     = approved ? "&#10003;" : "&#10005;";
        String badge    = approved ? "CONFIRMED" : "DECLINED";
        String title    = approved ? "Your Booking is Confirmed" : "Booking Request Declined";
        String sub      = approved ? "The location is reserved for you."
                                   : "We could not accommodate this request.";
        String message  = approved
            ? "The administration has <strong>approved</strong> your booking request. "
              + "The location below is now reserved exclusively for you at the time shown."
            : "We regret to inform you that your booking request could not be approved and has been "
              + "<strong>cancelled</strong> by the administration due to unavoidable circumstances.";
        String nextTitle = approved ? "Before you arrive" : "Still need a hall?";
        String nextBody  = approved
            ? "If your plans change, kindly inform the administration so the slot can be released."
            : "You are welcome to send a fresh request from the <em>Reserve Auditorium</em> page "
              + "for another date, time or hall.";

        // only simple rules here: the ticket is one column everywhere, so nothing
        // depends on phone/desktop switching and the layout is the same on both
        String css = "<style>"
            + ":root{color-scheme:light dark;supported-color-schemes:light dark;}"
            + "@media only screen and (max-width:620px){"
            +   ".pad{padding-left:20px !important;padding-right:20px !important;}"
            +   ".card{border-radius:0 !important;}"
            + "}"
            + "@media (prefers-color-scheme:dark){"
            +   ".pg{background:#0a1118 !important;}"
            +   ".card{background:#111c26 !important;border-color:#22384a !important;}"
            +   ".ink{color:#f1f5f9 !important;}"
            +   ".muted{color:#a9bccb !important;}"
            +   ".ticket{background:#162634 !important;border-color:#22384a !important;}"
            +   ".info{background:#162634 !important;}"
            +   ".tip{background:#0f2a33 !important;color:#cfe3ea !important;}"
            +   ".rule{border-color:#22384a !important;}"
            + "}"
            + "</style>";

        StringBuilder h = new StringBuilder(9000);
        h.append("<!DOCTYPE html><html lang='en'><head><meta charset='UTF-8'>")
         .append("<meta name='viewport' content='width=device-width, initial-scale=1.0'>")
         .append("<meta name='color-scheme' content='light dark'>")
         .append("<meta name='supported-color-schemes' content='light dark'>")
         .append("<title>").append(title).append("</title>").append(css).append("</head>")
         .append("<body class='pg' style='margin:0;padding:0;background:#eaf0f5;font-family:Segoe UI,Helvetica,Arial,sans-serif;'>")

         // inbox preview text
         .append("<div style='display:none;max-height:0;overflow:hidden;opacity:0;'>")
         .append(approved ? "Confirmed: " : "Declined: ").append(hall).append(" on ").append(esc(shortDate(dayOrDate)))
         .append(", ").append(time).append(".</div>")

         .append("<table role='presentation' class='pg' width='100%' cellpadding='0' cellspacing='0' bgcolor='#eaf0f5' ")
         .append("style='background:#eaf0f5;padding:32px 10px;'><tr><td align='center'>")

         // ===== card (centered, fixed max width) =====
         .append("<table role='presentation' class='card' align='center' width='620' cellpadding='0' cellspacing='0' bgcolor='#ffffff' ")
         .append("style='width:100%;max-width:620px;margin:0 auto;background:#ffffff;border:1px solid #d9e2ec;border-radius:18px;overflow:hidden;'>")

         // ===== top colour band =====
         .append("<tr><td height='8' bgcolor='").append(accent).append("' style='height:8px;font-size:0;line-height:0;background:")
         .append(accent).append(";background-image:linear-gradient(90deg,").append(accent).append(",").append(accent2)
         .append(");'>&nbsp;</td></tr>")

         // ===== header =====
         .append("<tr><td align='center' bgcolor='#06283d' style='background:#06283d;background-image:linear-gradient(160deg,#06283d,#0b4a6b);padding:30px 24px 26px;'>")
         .append("<table role='presentation' align='center' cellpadding='0' cellspacing='0'><tr>")
         .append("<td align='center' bgcolor='#ffffff' style='background:#ffffff;border-radius:12px;padding:12px 22px;'>")
         .append("<img src='").append(LOGO_URL).append("' alt='Marwadi University' width='200' ")
         .append("style='display:block;width:200px;max-width:100%;height:auto;border:0;font-size:18px;font-weight:bold;color:#06283d;'>")
         .append("</td></tr></table>")
         .append("<div style='margin-top:18px;text-align:center;'><span style='display:inline-block;padding:6px 18px;border-radius:20px;")
         .append("background:").append(accent).append(";color:#ffffff;font-size:11px;font-weight:bold;letter-spacing:.22em;'>")
         .append(badge).append("</span></div>")
         .append("</td></tr>")

         // ===== hero =====
         .append("<tr><td class='pad' align='center' width='100%' style='width:100%;padding:34px 38px 6px;text-align:center;'>")
         .append("<table role='presentation' align='center' cellpadding='0' cellspacing='0'><tr>")
         .append("<td align='center' width='84' height='84' bgcolor='").append(soft).append("' style='width:84px;height:84px;border-radius:50%;background:")
         .append(soft).append(";'>")
         .append("<table role='presentation' cellpadding='0' cellspacing='0' align='center'><tr>")
         .append("<td align='center' width='58' height='58' bgcolor='").append(accent).append("' style='width:58px;height:58px;border-radius:50%;background:")
         .append(accent).append(";color:#ffffff;font-size:30px;line-height:58px;font-weight:bold;'>").append(icon).append("</td>")
         .append("</tr></table></td></tr></table>")
         .append("<h1 class='ink' style='margin:20px 0 6px;font-size:28px;line-height:1.25;color:#0d2538;text-align:center;'>").append(title).append("</h1>")
         .append("<p class='muted' style='margin:0;font-size:15px;color:#5a6f82;text-align:center;'>").append(sub).append("</p>")
         .append("</td></tr>")

         // ===== greeting =====
         .append("<tr><td class='pad' width='100%' style='width:100%;padding:26px 38px 6px;'>")
         .append("<p class='ink' style='margin:0 0 10px;font-size:17px;font-weight:bold;color:#0d2538;'>Dear ")
         .append(esc(name == null || name.isEmpty() ? "Professor" : name)).append(",</p>")
         .append("<p class='muted' style='margin:0 0 26px;font-size:15px;line-height:1.75;color:#5a6f82;'>")
         .append(message).append("</p>")

         // ===== ticket (one column: date banner on top, details below) =====
         .append("<table role='presentation' class='ticket' width='100%' cellpadding='0' cellspacing='0' ")
         .append("style='width:100%;border:1px solid #d9e2ec;border-radius:14px;border-collapse:separate;overflow:hidden;background:#f7fafc;'>")
         // date banner
         .append("<tr><td align='center' valign='middle' bgcolor='").append(accent).append("' ")
         .append("style='padding:22px 12px;text-align:center;background:").append(accent).append(";background-image:linear-gradient(160deg,")
         .append(accent).append(",").append(accent2).append(");color:#ffffff;'>")
         .append("<div style='font-size:11px;letter-spacing:.2em;font-weight:bold;color:#ffffff;text-align:center;'>").append(weekday).append("</div>")
         .append("<div style='font-size:56px;line-height:1.1;font-weight:bold;margin:4px 0;color:#ffffff;text-align:center;'>").append(dayNum).append("</div>")
         .append("<div style='font-size:13px;letter-spacing:.14em;font-weight:bold;color:#ffffff;text-align:center;'>").append(month).append("</div>")
         .append("</td></tr>")
         // details
         .append("<tr><td class='info' valign='middle' style='padding:22px 24px;border-top:2px dashed #c4d2de;'>")
         .append(field("Location", hall, true))
         .append(field("Time", time, true))
         .append(field("Purpose", purpose, false))
         .append("</td></tr>")
         .append("</table>")

         // ===== next steps =====
         .append("<table role='presentation' width='100%' cellpadding='0' cellspacing='0' style='width:100%;margin-top:24px;'><tr>")
         .append("<td class='tip' style='padding:16px 18px;background:").append(soft).append(";border-left:4px solid ").append(accent)
         .append(";border-radius:8px;font-size:14px;line-height:1.7;color:#27475e;'>")
         .append("<strong>").append(nextTitle).append("</strong><br>").append(nextBody)
         .append("</td></tr></table>")

         .append("<p class='muted' style='margin:22px 0 0;font-size:14px;line-height:1.8;color:#5a6f82;'>")
         .append(approved ? "Thank you for using the MU Campus Scheduler. For any clarification, please contact the university administration."
                          : "We sincerely apologise for the inconvenience and thank you for your understanding. For any clarification, please contact the university administration.")
         .append("</p>")

         // signature
         .append("<table role='presentation' class='rule' width='100%' cellpadding='0' cellspacing='0' ")
         .append("style='width:100%;margin-top:26px;border-top:1px solid #e3eaf1;'><tr><td style='padding:20px 0 32px;'>")
         .append("<span class='muted' style='font-size:14px;color:#5a6f82;'>Regards,</span><br>")
         .append("<strong class='ink' style='font-size:17px;color:#06283d;'>Team Marwadi University</strong>")
         .append("</td></tr></table>")
         .append("</td></tr>")

         // ===== footer =====
         .append("<tr><td align='center' bgcolor='#06283d' style='background:#06283d;padding:22px 24px;text-align:center;'>")
         .append("<div style='font-size:11px;color:#9fd3d9;letter-spacing:.2em;margin-bottom:10px;'>KNOWLEDGE &nbsp;|&nbsp; INNOVATION &nbsp;|&nbsp; IMPACT</div>")
         .append("<p style='margin:0;font-size:12px;line-height:1.8;color:#c3d6e4;'>")
         .append("This is an automated message from the MU Campus Scheduler.<br>Please do not reply to this email.</p>")
         .append("</td></tr>")

         .append("</table></td></tr></table></body></html>");

        return h.toString();
    }

    // ---------- internals ----------

    private static String field(String label, String value, boolean divider) {
        return "<div style='" + (divider ? "padding-bottom:12px;margin-bottom:12px;border-bottom:1px solid #e3eaf1;" : "") + "'>"
             + "<div style='font-size:11px;letter-spacing:.14em;font-weight:bold;color:#7b8ea0;text-transform:uppercase;'>" + label + "</div>"
             + "<div class='ink' style='font-size:16px;font-weight:bold;color:#0d2538;margin-top:3px;'>" + value + "</div></div>";
    }

    private static String hallName(String id) {
        if (id == null) return "";
        String name;
        switch (id) {
            case "MC301": name = "Conference Hall"; break;
            case "MC501": name = "Seminar Hall"; break;
            case "MC601": name = "Seminar Hall"; break;
            case "PG3I":  name = "Inner Seminar Hall"; break;
            case "PG3O":  name = "Outer Seminar Hall"; break;
            case "PG4":   name = "Auditorium"; break;
            default:      return id;
        }
        return name + " (" + id + ")";
    }

    private static LocalDate parse(String s) {
        try { return LocalDate.parse(s); } catch (Exception e) { return null; }
    }

    private static String shortDate(String s) {
        LocalDate d = parse(s);
        return d == null ? s : d.format(DateTimeFormatter.ofPattern("d MMM yyyy", Locale.ENGLISH));
    }

    private static String niceSlot(String slot) {
        try {
            DateTimeFormatter f = DateTimeFormatter.ofPattern("h:mm a", Locale.ENGLISH);
            return LocalTime.parse(slot.substring(0, 5)).format(f) + " - "
                 + LocalTime.parse(slot.substring(6, 11)).format(f);
        } catch (Exception e) {
            return slot == null ? "" : slot;
        }
    }

    /** stops names / reasons typed by users from breaking the HTML */
    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
}
