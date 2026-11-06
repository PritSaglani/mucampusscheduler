package emails;

import java.util.Properties;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.Locale;
import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

public class emailutil {

    private static final String SENDER_EMAIL = "mucampusscheduler@gmail.com";

    private static final String APP_PASSWORD = "vzeh vtsd laed nbgp";

    private static final String LOGO_URL = "https://gradehistory.marwadiuniversity.ac.in:553/images/mu-logo.png";
   
    private static String hallName(String id) {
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

     // 2026-10-26 -> Monday, 26 October 2026
    private static String niceDate(String dayOrDate) {
        try {
            return LocalDate.parse(dayOrDate)
                    .format(DateTimeFormatter.ofPattern("EEEE, d MMMM yyyy", Locale.ENGLISH));
        } catch (Exception e) {
            return dayOrDate;
        }
    }

    // 07:30-08:30 -> 7:30 AM - 8:30 AM
    private static String niceSlot(String slot) {
        try {
            DateTimeFormatter f = DateTimeFormatter.ofPattern("h:mm a", Locale.ENGLISH);
            return LocalTime.parse(slot.substring(0, 5)).format(f) + " - "
                 + LocalTime.parse(slot.substring(6, 11)).format(f);
        } catch (Exception e) {
            return slot;
        }
    }
    private static String row(String label, String value, boolean last) {
        String line = last ? "" : "border-bottom:1px solid #e3eaf1;";
        return "<tr>"
            + "<td class='lbl' width='34%' valign='middle' style='padding:15px 18px;background:#f5f9fc;" + line
            + "font-size:12px;font-weight:bold;color:#52667a;text-transform:uppercase;letter-spacing:.08em;'>"
            + label + "</td>"
            + "<td class='val' valign='middle' style='padding:15px 18px;" + line
            + "font-size:16px;font-weight:bold;color:#102a43;'>" + value + "</td>"
            + "</tr>";
    }
    public static void sendEmail(
            String recipient,
            String subject,
            String body) throws Exception {

        Properties properties = new Properties();

        properties.put("mail.smtp.host", "smtp.gmail.com");
        properties.put("mail.smtp.port", "587");
        properties.put("mail.smtp.auth", "true");
        properties.put("mail.smtp.starttls.enable", "true");
        properties.put("mail.smtp.ssl.protocols", "TLSv1.2");
        properties.put("mail.smtp.ssl.trust", "smtp.gmail.com");
        properties.put("mail.smtp.connectiontimeout", "10000");
        properties.put("mail.smtp.timeout", "10000");
        properties.put("mail.smtp.writetimeout", "10000");

        Session session = Session.getInstance(
                properties,
                new Authenticator() {
                    @Override
                    protected PasswordAuthentication getPasswordAuthentication() {
                        return new PasswordAuthentication(
                                SENDER_EMAIL,
                                APP_PASSWORD);
                    }
                });

        MimeMessage message = new MimeMessage(session);

        message.setFrom(new InternetAddress(SENDER_EMAIL));

        message.setRecipients(
                Message.RecipientType.TO,
                InternetAddress.parse(recipient));

        message.setSubject(subject, "UTF-8");

        message.setContent(body, "text/html; charset=UTF-8");

        Transport.send(message);
    }

   public static String createCancellationEmail(
            String name,
            String audId,
            String dayOrDate,
            String slot) {

        String hall = hallName(audId);
        String date = niceDate(dayOrDate);
        String time = niceSlot(slot);

        // styles: the first lines help phones, the dark block is used by mail apps in dark mode
        String css = "<style>"
            + ":root{color-scheme:light dark;supported-color-schemes:light dark;}"
            + "@media only screen and (max-width:620px){"
            +   ".pad{padding-left:22px !important;padding-right:22px !important;}"
            +   ".card{border-radius:0 !important;}"
            + "}"
            + "@media (prefers-color-scheme:dark){"
            +   ".pg{background:#0b141c !important;}"
            +   ".card{background:#121f2b !important;border-color:#23384a !important;}"
            +   ".ink{color:#f1f5f9 !important;}"
            +   ".muted{color:#a9bccb !important;}"
            +   ".lbl{background:#172a3a !important;color:#93a9bd !important;border-color:#23384a !important;}"
            +   ".val{color:#f1f5f9 !important;border-color:#23384a !important;}"
            +   ".dtl{border-color:#23384a !important;}"
            +   ".ico{background:#3a1b1d !important;color:#ff8a80 !important;}"
            +   ".pill{background:#4a1d1f !important;color:#ffb4ab !important;}"
            +   ".tip{background:#0f2a33 !important;color:#bfe0e6 !important;}"
            +   ".brand{color:#7fd0d6 !important;}"
            +   ".rule{border-color:#23384a !important;}"
            + "}"
            + "</style>";

        return "<!DOCTYPE html>"
            + "<html lang='en'><head><meta charset='UTF-8'>"
            + "<meta name='viewport' content='width=device-width, initial-scale=1.0'>"
            + "<meta name='color-scheme' content='light dark'>"
            + "<meta name='supported-color-schemes' content='light dark'>"
            + "<title>Location booking cancelled</title>" + css + "</head>"
            + "<body class='pg' style='margin:0;padding:0;background:#eef2f6;font-family:Segoe UI,Helvetica,Arial,sans-serif;'>"

            // hidden preview text shown next to the subject in the inbox
            + "<div style='display:none;max-height:0;overflow:hidden;opacity:0;'>"
            + "Your booking for " + hall + " on " + date + " has been cancelled.</div>"

            + "<table role='presentation' class='pg' width='100%' cellpadding='0' cellspacing='0' bgcolor='#eef2f6' "
            + "style='background:#eef2f6;padding:30px 10px;'><tr><td align='center'>"

            + "<table role='presentation' class='card' width='620' cellpadding='0' cellspacing='0' bgcolor='#ffffff' "
            + "style='width:100%;max-width:620px;background:#ffffff;border:1px solid #d9e2ec;"
            + "border-radius:14px;overflow:hidden;'>"

            // ---------- colour strip ----------
            + "<tr><td height='6' style='height:6px;font-size:0;line-height:0;background:#078b91;"
            + "background-image:linear-gradient(90deg,#078b91,#1b6fae);'>&nbsp;</td></tr>"

            // ---------- header with logo ----------
            + "<tr><td align='center' bgcolor='#073653' style='background:#073653;padding:30px 24px 24px;'>"
            + "<table role='presentation' cellpadding='0' cellspacing='0'><tr>"
            + "<td align='center' bgcolor='#ffffff' style='background-color:#ffffff;"
            + "background-image:linear-gradient(#ffffff,#ffffff);border-radius:12px;padding:12px 22px;'>"
            + "<img src='" + LOGO_URL + "' alt='Marwadi University' width='210' "
            + "style='display:block;width:210px;max-width:100%;height:auto;border:0;"
            + "font-size:20px;font-weight:bold;color:#073653;'>"
            + "</td></tr></table>"
            + "<div style='font-size:11px;color:#bfe3e6;letter-spacing:.2em;margin-top:16px;'>"
            + "KNOWLEDGE &nbsp;|&nbsp; INNOVATION &nbsp;|&nbsp; IMPACT</div>"
            + "</td></tr>"

            // ---------- title ----------
            + "<tr><td class='pad' align='center' style='padding:36px 38px 4px;'>"
            + "<table role='presentation' cellpadding='0' cellspacing='0'><tr>"
            + "<td class='ico' align='center' width='64' height='64' bgcolor='#fdecea' "
            + "style='width:64px;height:64px;background:#fdecea;border-radius:50%;"
            + "font-size:28px;line-height:64px;font-weight:bold;color:#d93025;'>&#10005;</td>"
            + "</tr></table>"
            + "<h1 class='ink' style='margin:18px 0 6px;font-size:26px;line-height:1.3;color:#102a43;'>"
            + "Booking Cancelled</h1>"
            + "<p class='muted' style='margin:0;font-size:15px;color:#52667a;'>"
            + "Your location booking has been cancelled.</p>"
            + "</td></tr>"

            // ---------- message ----------
            + "<tr><td class='pad' style='padding:28px 38px 8px;'>"
            + "<p class='ink' style='margin:0 0 12px;font-size:17px;font-weight:bold;color:#102a43;'>Dear "
            + name + ",</p>"
            + "<p class='muted' style='margin:0 0 24px;font-size:15px;line-height:1.75;color:#52667a;'>"
            + "We regret to inform you that your booking had to be cancelled due to unavoidable "
            + "circumstances. Here are the details of the cancelled booking:</p>"

            // details card
            + "<table role='presentation' class='dtl' width='100%' cellpadding='0' cellspacing='0' "
            + "style='border:1px solid #d9e2ec;border-radius:8px;border-collapse:separate;overflow:hidden;'>"
            + row("Location", hall, false)
            + row("Date", date, false)
            + row("Time", time, false)
            + row("Status", "<span class='pill' style='display:inline-block;padding:4px 14px;background:#fde8e8;"
                  + "color:#b42318;border-radius:14px;font-size:13px;'>Cancelled</span>", true)
            + "</table>"

            // what to do next
            + "<table role='presentation' width='100%' cellpadding='0' cellspacing='0' style='margin-top:24px;'>"
            + "<tr><td class='tip' style='padding:16px 18px;background:#eaf6f7;border-left:4px solid #078b91;"
            + "border-radius:6px;font-size:14px;line-height:1.7;color:#27506a;'>"
            + "<strong>Need the hall again?</strong><br>"
            + "You can send a new booking request from the <em>Reserve Auditorium</em> page "
            + "for another date or time."
            + "</td></tr></table>"

            + "<p class='muted' style='margin:24px 0 0;font-size:14px;line-height:1.8;color:#52667a;'>"
            + "We sincerely apologise for the inconvenience and thank you for your understanding. "
            + "For any clarification, please contact the university administration.</p>"

            // signature
            + "<table role='presentation' class='rule' width='100%' cellpadding='0' cellspacing='0' "
            + "style='margin-top:26px;border-top:1px solid #e3eaf1;'><tr><td style='padding:20px 0 32px;'>"
            + "<span class='muted' style='font-size:14px;color:#52667a;'>Regards,</span><br>"
            + "<strong class='brand' style='font-size:17px;color:#073653;'>Team Marwadi University</strong>"
            + "</td></tr></table>"

            + "</td></tr>"

            // ---------- footer ----------
            + "<tr><td align='center' bgcolor='#073653' style='background:#073653;padding:20px 24px;'>"
            + "<p style='margin:0;font-size:12px;line-height:1.8;color:#c9dce9;'>"
            + "This is an automated message from the MU Campus Scheduler.<br>"
            + "Please do not reply to this email.</p>"
            + "</td></tr>"

            + "</table></td></tr></table></body></html>";
    }
}