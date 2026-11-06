// forgotPassword.js - OTP countdown + digits-only input (verifyOtp.jsp), password match check (resetPassword.jsp)
document.addEventListener("DOMContentLoaded", function () {

  // ---- verifyOtp.jsp ----
  var otp = document.getElementById("otp");
  var timer = document.getElementById("timer");
  if (otp) {
    otp.addEventListener("input", function () { otp.value = otp.value.replace(/\D/g, ""); });
  }
  if (timer) {
    var left = parseInt(timer.getAttribute("data-remaining"), 10) || 0;
    var verifyBtn = document.getElementById("verifyBtn");
    var tick = function () {
      if (left <= 0) {
        timer.textContent = "OTP expired. Please request a new one.";
        timer.classList.add("expired");
        if (otp) otp.disabled = true;
        if (verifyBtn) verifyBtn.disabled = true;
        return;
      }
      var m = Math.floor(left / 60), s = left % 60;
      timer.textContent = "OTP valid for " + m + ":" + (s < 10 ? "0" : "") + s;
      left--;
      setTimeout(tick, 1000);
    };
    tick();
  }

  // ---- resetPassword.jsp ----
  var np = document.getElementById("newPassword");
  var cp = document.getElementById("confirmPassword");
  var msg = document.getElementById("matchMsg");
  var saveBtn = document.getElementById("saveBtn");
  if (np && cp) {
    var check = function () {
      if (cp.value.length === 0) { msg.textContent = ""; msg.className = "match-msg"; saveBtn.disabled = true; return; }
      if (np.value !== cp.value) {
        msg.textContent = "Password does not match"; msg.className = "match-msg bad"; saveBtn.disabled = true;
      } else if (np.value.length < 6) {
        msg.textContent = "Password must be at least 6 characters"; msg.className = "match-msg bad"; saveBtn.disabled = true;
      } else {
        msg.textContent = "Passwords match"; msg.className = "match-msg ok"; saveBtn.disabled = false;
      }
    };
    np.addEventListener("input", check);
    cp.addEventListener("input", check);
    document.getElementById("resetForm").addEventListener("submit", function (e) {
      if (np.value !== cp.value) { e.preventDefault(); check(); }
    });
  }
});
