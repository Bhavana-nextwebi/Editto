/**
 * edittoforms.js
 * Handles Buy Now modal form + Contact form for Editto Studio.
 * Sends data to Default.aspx (ASP.NET code-behind) via AJAX POST.
 *
 * Drop this file at the root of your project (same level as Default.aspx).
 * The page already references it:  <script src="edittoforms.js"></script>
 */

(function ($) {
    "use strict";

    /* =========================================================================
       UTILITIES
    ========================================================================= */

    /** Show a styled toast / inline message */
    function showMessage(container, type, text) {
        var $msg = $(container);
        $msg.removeClass("msg-success msg-error").addClass("form-message msg-" + type);
        $msg.html(
            '<span class="msg-icon">' + (type === "success" ? "✅" : "❌") + "</span> " + text
        );
        $msg.slideDown(300);
        $("html, body").animate({ scrollTop: $msg.offset().top - 100 }, 400);
    }

    /** Disable / enable a submit button with a loading label */
    function setLoading($btn, loading) {
        if (loading) {
            $btn.data("original-text", $btn.html());
            $btn.html('<span class="spinner"></span> Sending…').prop("disabled", true);
        } else {
            $btn.html($btn.data("original-text")).prop("disabled", false);
        }
    }

    /** Basic email validation */
    function isValidEmail(email) {
        return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
    }

    /* =========================================================================
       CAPTURE PACKAGE NAME WHEN "BUY NOW" IS CLICKED
       Each Buy Now button carries  data-bs-name="<package-slug>"
       We map the slug to a human-readable label and store it in a hidden field.
    ========================================================================= */

    var packageLabels = {
        "Reels-and-Vlogs": "Reels & Vlogs",
        "advanced-video-editing": "Advanced Video Editing",
        "podcast-video-editing": "Podcast Video Editing",
        "submittting-localization": "Subtitling & Localization"
    };

    $(document).on("click", '[data-bs-target="#place-order"]', function () {
        var slug = $(this).data("bs-name") || "";
        var label = packageLabels[slug] || slug.replace(/-/g, " ");
        // Write into hidden field inside the Buy Now modal
        $("#buy-package-name").val(label);
        // Also update the modal heading badge
        $("#buy-package-badge").text(label);
    });

    /* Subtitling modal – always "Subtitling & Localization" */
    $(document).on("click", '[data-bs-target="#subtitling-order"]', function () {
        $("#buy-package-name").val("Subtitling & Localization");
        $("#buy-package-badge").text("Subtitling & Localization");
    });

    /* =========================================================================
       BUY NOW FORM  (inside #place-order modal)
    ========================================================================= */

    $(document).on("submit", ".place-your-order-form", function (e) {
        e.preventDefault();

        var $form = $(this);
        var $msgBox = $form.find(".buy-now-messages");
        var $submitBtn = $form.find('[type="submit"]');

        // ── Validation ────────────────────────────────────────────────────────
        var name = $form.find('[name="buy_full_name"]').val().trim();
        var email = $form.find('[name="buy_email"]').val().trim();
        var phone = $form.find('[name="buy_phone"]').val().trim();

        if (!name || !email || !phone) {
            showMessage($msgBox, "error", "Please fill in all required fields.");
            return;
        }
        if (!isValidEmail(email)) {
            showMessage($msgBox, "error", "Please enter a valid email address.");
            return;
        }

        // ── Build FormData (supports file uploads) ────────────────────────────
        var fd = new FormData($form[0]);
        fd.append("form_action", "buy_now");
        fd.append("__VIEWSTATE", $('[name="__VIEWSTATE"]').val() || "");
        fd.append("__VIEWSTATEGENERATOR", $('[name="__VIEWSTATEGENERATOR"]').val() || "");
        fd.append("__EVENTVALIDATION", $('[name="__EVENTVALIDATION"]').val() || "");

        // Collect checked services
        $form.find('input[type="checkbox"]:checked').each(function () {
            fd.append("buy_services", $(this).closest("label,div").find("label").text().trim()
                || $(this).val() || "");
        });

        setLoading($submitBtn, true);
        $msgBox.hide();

        $.ajax({
            url: "Default.aspx",
            type: "POST",
            data: fd,
            contentType: false,
            processData: false,
            success: function (res) {
                setLoading($submitBtn, false);
                try {
                    var obj = typeof res === "string" ? JSON.parse(res) : res;
                    if (obj.success) {
                        showMessage($msgBox, "success", obj.message);
                        $form[0].reset();
                        $("#buy-package-name").val("");
                        // Close modal after 3s
                        setTimeout(function () {
                            var modal = bootstrap.Modal.getInstance(
                                document.getElementById("place-order"));
                            if (modal) modal.hide();
                        }, 3000);
                    } else {
                        showMessage($msgBox, "error", obj.message);
                    }
                } catch (err) {
                    showMessage($msgBox, "error", "Unexpected response. Please try again.");
                }
            },
            error: function (xhr) {
                setLoading($submitBtn, false);
                showMessage($msgBox, "error",
                    "Server error (" + xhr.status + "). Please try again later.");
            }
        });
    });

    /* =========================================================================
       CONTACT FORM  (bottom of page)
    ========================================================================= */

    $(document).on("submit", ".contact-form form", function (e) {
        e.preventDefault();

        var $form = $(this);
        var $msgBox = $form.find(".messages");
        var $submitBtn = $form.find('[type="submit"]');

        // ── Validation ────────────────────────────────────────────────────────
        var name = $form.find('[name="name"]').val().trim();
        var email = $form.find('[name="email"]').val().trim();
        var phone = $form.find('[id="form_subject"]').val().trim();   // Contact No.
        var message = $form.find('[name="message"]').val().trim();

        if (!name || !email || !phone || !message) {
            showMessage($msgBox, "error", "Please fill in all required fields.");
            return;
        }
        if (!isValidEmail(email)) {
            showMessage($msgBox, "error", "Please enter a valid email address.");
            return;
        }

        var fd = new FormData();
        fd.append("form_action", "contact");
        fd.append("contact_name", name);
        fd.append("contact_email", email);
        fd.append("contact_phone", phone);
        fd.append("contact_subject", $form.find('[name="budget"]').val().trim());
        fd.append("contact_message", message);
        fd.append("__VIEWSTATE",
            $('[name="__VIEWSTATE"]').val() || "");
        fd.append("__VIEWSTATEGENERATOR",
            $('[name="__VIEWSTATEGENERATOR"]').val() || "");

        setLoading($submitBtn, true);
        $msgBox.hide();

        $.ajax({
            url: "Default.aspx",
            type: "POST",
            data: fd,
            contentType: false,
            processData: false,
            success: function (res) {
                setLoading($submitBtn, false);
                try {
                    var obj = typeof res === "string" ? JSON.parse(res) : res;
                    if (obj.success) {
                        showMessage($msgBox, "success", obj.message);
                        $form[0].reset();
                    } else {
                        showMessage($msgBox, "error", obj.message);
                    }
                } catch (err) {
                    showMessage($msgBox, "error", "Unexpected response. Please try again.");
                }
            },
            error: function (xhr) {
                setLoading($submitBtn, false);
                showMessage($msgBox, "error",
                    "Server error (" + xhr.status + "). Please try again later.");
            }
        });
    });

})(jQuery);
