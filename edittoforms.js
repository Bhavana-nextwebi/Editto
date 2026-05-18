(function ($) {
    "use strict";

    function isValidEmail(e) { return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(e); }
    function isValidPhone(p) { return /^\+?[0-9]{7,15}$/.test(p.replace(/\s+/g, "")); }

    /* ── Block non-numeric input on all phone fields ── */
    $(document).on("keypress", '[name="buy_phone"], [name="phone"]', function (e) {
        if (!/[0-9+]/.test(String.fromCharCode(e.which))) e.preventDefault();
    });
    $(document).on("paste", '[name="buy_phone"], [name="phone"]', function (e) {
        var pasted = (e.originalEvent.clipboardData || window.clipboardData).getData("text");
        if (!/^[0-9+]+$/.test(pasted)) e.preventDefault();
    });
    $(document).on("drop", '[name="buy_phone"], [name="phone"]', function (e) {
        if (!/^[0-9+]+$/.test(e.originalEvent.dataTransfer.getData("text"))) e.preventDefault();
    });

    /* ── Package name capture ── */
    var packageLabels = {
        "Reels-and-Vlogs": "Reels & Vlogs",
        "advanced-video-editing": "Advanced Video Editing",
        "podcast-video-editing": "Podcast Video Editing",
        "submittting-localization": "Subtitling & Localization"
    };

    $(document).on("click", '[data-bs-target="#place-order"]', function () {
        var slug = $(this).data("bs-name") || "";
        var label = packageLabels[slug] || slug.replace(/-/g, " ");
        $("#place-order-pkg-name").val(label);
        $("#place-order-pkg-badge").text(label).show();
    });

    $(document).on("click", '[data-bs-target="#subtitling-order"]', function () {
        var slug = $(this).data("bs-name") || "submittting-localization";
        var label = packageLabels[slug] || "Subtitling & Localization";
        $("#buy-package-name-main").val(label);
        $("#buy-package-badge-main").text(label).show();
    });

    /* ── Drag-and-drop visual feedback for upload areas ── */
    $(document).on("dragover dragenter", ".upload-area", function (e) {
        e.preventDefault();
        $(this).addClass("drag-over");
    });
    $(document).on("dragleave drop", ".upload-area", function (e) {
        e.preventDefault();
        $(this).removeClass("drag-over");
        if (e.type === "drop") {
            var dt = e.originalEvent.dataTransfer;
            var input = $(this).find('input[type="file"]')[0];
            if (input && dt && dt.files.length) {
                input.files = dt.files;
                updateFileLabel($(this), dt.files);
            }
        }
    });

    /* Update the upload area label with selected file names */
    $(document).on("change", 'input[type="file"]', function () {
        var $area = $(this).closest(".upload-area");
        if ($area.length) updateFileLabel($area, this.files);
    });

    function updateFileLabel($area, files) {
        if (!files || !files.length) return;
        var names = [];
        for (var i = 0; i < files.length; i++) names.push(files[i].name);
        $area.find(".upload-content h6")
            .html('<strong style="color:#a855f7">✔ ' + names.length + ' file(s) selected:</strong><br>' +
                '<small style="color:#888">' + names.join(", ") + '</small>');
    }

    /* ── Buy Now Submit — #place-order AND #subtitling-order ── */
    $(document).on("click", ".buy-now-submit-btn", function (e) {
        e.preventDefault();
        e.stopPropagation();

        var $btn = $(this);
        var $modal = $btn.closest(".modal");

        /* Find whichever form is active */
        var $form = $modal.find(".place-your-order-form");
        if (!$form.length) $form = $modal.find(".place-your-order-forma");
        if (!$form.length) { console.error("Buy Now form not found."); return; }

        /* Clear previous inline errors */
        $form.find(".spn-buy-name, .spn-buy-email, .spn-buy-phone").text("");

        /* Read values */
        var name = ($form.find('[name="buy_full_name"]').val() || "").trim();
        var email = ($form.find('[name="buy_email"]').val() || "").trim();
        var phone = ($form.find('[name="buy_phone"]').val() || "").trim();
        var company = ($form.find('[name="buy_company"]').val() || "").trim();
        var title = ($form.find('[name="buy_project_title"]').val() || "").trim();
        var desc = ($form.find('[name="buy_description"]').val() || "").trim();
        var pkg = ($form.find('[name="buy_package_name"]').val() || "").trim();
        var drive = ($form.find('[name="buy_drive_link"]').val() || "").trim();
        var ref = ($form.find('[name="buy_ref_link"]').val() || "").trim();
        var others = ($form.find('[name="buy_others"]').val() || "").trim();

        /* Collect checked services */
        var services = [];
        $form.find('[name="buy_services"]:checked').each(function () { services.push($(this).val()); });
        var servicesStr = services.length ? services.join(", ") : "None selected";

        /* Validate */
        var isValid = true;
        if (!name) { $form.find(".spn-buy-name").text("Field can't be empty"); isValid = false; }
        if (!email) { $form.find(".spn-buy-email").text("Field can't be empty"); isValid = false; }
        else if (!isValidEmail(email)) { $form.find(".spn-buy-email").text("Enter a valid email address"); isValid = false; }
        if (!phone) { $form.find(".spn-buy-phone").text("Field can't be empty"); isValid = false; }
        else if (!isValidPhone(phone)) { $form.find(".spn-buy-phone").text("Phone must be 7–15 digits"); isValid = false; }
        if (!isValid) return;

        /* Build FormData — includes real file objects */
        var fd = new FormData();
        fd.append("form_action", "place_order");
        fd.append("buy_full_name", name);
        fd.append("buy_email", email);
        fd.append("buy_phone", phone);
        fd.append("buy_company", company);
        fd.append("buy_project_title", title);
        fd.append("buy_description", desc);
        fd.append("buy_package_name", pkg);
        fd.append("buy_services", servicesStr);
        fd.append("buy_drive_link", drive);
        fd.append("buy_ref_link", ref);
        fd.append("buy_others", others);

        /* Append __VIEWSTATE hidden fields (ASP.NET requirement) */
        $('[name="__VIEWSTATE"]').each(function () { fd.append("__VIEWSTATE", $(this).val()); });
        $('[name="__VIEWSTATEGENERATOR"]').each(function () { fd.append("__VIEWSTATEGENERATOR", $(this).val()); });
        $('[name="__EVENTVALIDATION"]').each(function () { fd.append("__EVENTVALIDATION", $(this).val()); });

        /* Append script files */
        var scriptInput = $form.find('[name="buy_script_files"]')[0];
        if (scriptInput && scriptInput.files.length) {
            for (var i = 0; i < scriptInput.files.length; i++)
                fd.append("buy_script_files", scriptInput.files[i]);
        }

        /* Append reference files */
        var refInput = $form.find('[name="buy_ref_files"]')[0];
        if (refInput && refInput.files.length) {
            for (var j = 0; j < refInput.files.length; j++)
                fd.append("buy_ref_files", refInput.files[j]);
        }

        /* Disable button + spinner */
        $btn.html('<span class="spinner"></span> Sending…').prop("disabled", true);

        var modalId = $modal.attr("id");
        var $successMsg = $modal.find(".buy-now-messages");

        $.ajax({
            url: "Default.aspx",
            type: "POST",
            data: fd,
            contentType: false,   // MUST be false for FormData
            processData: false,   // MUST be false for FormData
            success: function (res) {
                $btn.html("Place Your Order ↗").prop("disabled", false);

                var obj = parseJson(res);

                if (obj && obj.success) {
                    /* Reset form */
                    $form.find('input[type="text"], input[type="email"], input[type="tel"], input[type="url"], textarea').val("");
                    $form.find('input[type="checkbox"]').prop("checked", false);
                    $form.find('input[type="file"]').val("");
                    $form.find(".upload-content h6").each(function () {
                        var orig = $(this).data("orig-text");
                        if (orig) $(this).html(orig);
                    });
                    $form.find(".spn-buy-name, .spn-buy-email, .spn-buy-phone").text("");

                    showMessage($successMsg, "success", obj.message || "Order submitted!");

                    /* Close modal after 2 s */
                    setTimeout(function () {
                        $successMsg.hide();
                        var $liveModal = $("#" + modalId);
                        var bsModal = bootstrap.Modal.getInstance($liveModal[0]);
                        if (bsModal) bsModal.hide(); else $liveModal.modal("hide");

                        setTimeout(function () {
                            $("body").removeClass("modal-open").css({ overflow: "", "padding-right": "" });
                            $(".modal-backdrop").remove();
                            showToast("success", "Order submitted!", "We'll reach out within 24 hours.");
                        }, 600);
                    }, 2000);

                } else {
                    showToast("error", "Submission Failed", (obj && obj.message) ? obj.message : "Please try again.");
                }
            },
            error: function (xhr) {
                $btn.html("Place Your Order ↗").prop("disabled", false);
                showToast("error", "Server Error", "Status " + xhr.status + ". Please try again later.");
                console.error("AJAX error:", xhr.responseText);
            }
        });
    });

    /* ── Contact Form ── */
    $(document).on("click", "#contact-submit-btn", function () {
        var $form = $("#contact-form");
        var $msgBox = $form.find(".messages");
        var $btn = $(this);

        var name = ($form.find('[name="name"]').val() || "").trim();
        var email = ($form.find('[name="email"]').val() || "").trim();
        var phone = ($form.find('[name="phone"]').val() || "").trim();
        var subject = ($form.find('[name="subject"]').val() || "").trim();
        var message = ($form.find('[name="message"]').val() || "").trim();

        if (!name || !email || !phone || !message) {
            showMessage($msgBox, "error", "Please fill in all required fields."); return;
        }
        if (!isValidEmail(email)) {
            showMessage($msgBox, "error", "Please enter a valid email address."); return;
        }
        if (!isValidPhone(phone)) {
            showMessage($msgBox, "error", "Please enter a valid phone number (7–15 digits)."); return;
        }

        var fd = new FormData();
        fd.append("form_action", "contact");
        fd.append("contact_name", name);
        fd.append("contact_email", email);
        fd.append("contact_phone", phone);
        fd.append("contact_subject", subject);
        fd.append("contact_message", message);
        $('[name="__VIEWSTATE"]').each(function () { fd.append("__VIEWSTATE", $(this).val()); });
        $('[name="__VIEWSTATEGENERATOR"]').each(function () { fd.append("__VIEWSTATEGENERATOR", $(this).val()); });

        setLoading($btn, true);
        $msgBox.hide();

        $.ajax({
            url: "Default.aspx",
            type: "POST",
            data: fd,
            contentType: false,
            processData: false,
            success: function (res) {
                setLoading($btn, false);
                var obj = parseJson(res);

                if (obj && obj.success) {
                    showMessage($msgBox, "success", obj.message || "Message sent! We'll get back to you soon.");
                    $form.find('input[type="text"], input[type="email"], input[type="tel"]').val("");
                    $form.find("textarea").val("");
                    setTimeout(function () { $msgBox.slideUp(300); }, 5000);
                } else {
                    showMessage($msgBox, obj ? "error" : "success",
                        (obj && obj.message) ? obj.message : "Message sent! We'll get back to you soon.");
                    if (!obj || obj.success) {
                        $form.find('input, textarea').val("");
                        setTimeout(function () { $msgBox.slideUp(300); }, 5000);
                    }
                }
            },
            error: function (xhr) {
                setLoading($btn, false);
                showMessage($msgBox, "error", "Server error (" + xhr.status + "). Please try again later.");
            }
        });
    });

    /* ── Helpers ── */

    function parseJson(res) {
        if (typeof res === "object" && res !== null) return res;
        try {
            var s = String(res).trim();
            var start = s.indexOf("{"), end = s.lastIndexOf("}");
            if (start !== -1 && end !== -1) return JSON.parse(s.slice(start, end + 1));
        } catch (ex) { /* ignore */ }
        return null;
    }

    function showMessage($el, type, text) {
        $el.removeClass("msg-success msg-error")
            .addClass("form-message msg-" + type)
            .html('<span class="msg-icon">' + (type === "success" ? "✅" : "❌") + "</span> " + text)
            .slideDown(300);
    }

    function setLoading($btn, loading) {
        if (loading) {
            $btn.data("orig", $btn.html())
                .html('<span class="spinner"></span> Sending…')
                .prop("disabled", true);
        } else {
            $btn.html($btn.data("orig")).prop("disabled", false);
        }
    }

    function showToast(icon, title, text) {
        if (typeof Swal === "undefined") return;
        Swal.mixin({
            toast: true, position: "top-end",
            showConfirmButton: false, timer: 4000, timerProgressBar: true,
            didOpen: function (t) { t.onmouseenter = Swal.stopTimer; t.onmouseleave = Swal.resumeTimer; }
        }).fire({ icon: icon, title: title, text: text });
    }

    /* Cache original upload label text on page load */
    $(".upload-content h6").each(function () { $(this).data("orig-text", $(this).html()); });

})(jQuery);