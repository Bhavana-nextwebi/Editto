(function ($) {
    "use strict";

    function isValidEmail(e) { return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(e); }
    function isValidPhone(p) { return /^\+?[0-9]{7,15}$/.test(p.replace(/\s+/g, "")); }

    /* ── Block non-numeric input on all phone fields ── */
    $(document).on("keypress", '[name="buy_phone"], [name="phone"]', function (e) {
        var char = String.fromCharCode(e.which);
        if (!/[0-9+]/.test(char)) {
            e.preventDefault();
        }
    });

    /* ── Block paste of non-numeric content ── */
    $(document).on("paste", '[name="buy_phone"], [name="phone"]', function (e) {
        var pasted = (e.originalEvent.clipboardData || window.clipboardData).getData("text");
        if (!/^[0-9+]+$/.test(pasted)) {
            e.preventDefault();
        }
    });

    /* ── Block drag-drop of non-numeric content ── */
    $(document).on("drop", '[name="buy_phone"], [name="phone"]', function (e) {
        var dropped = e.originalEvent.dataTransfer.getData("text");
        if (!/^[0-9+]+$/.test(dropped)) {
            e.preventDefault();
        }
    });

    /* ── Package name capture — #place-order ── */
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

    /* ── Package name capture — #subtitling-order ── */
    $(document).on("click", '[data-bs-target="#subtitling-order"]', function () {
        var slug = $(this).data("bs-name") || "submittting-localization";
        var label = packageLabels[slug] || "Subtitling & Localization";
        $("#buy-package-name-main").val(label);
        $("#buy-package-badge-main").text(label).show();
    });

    /* ── Buy Now Submit — handles both #place-order and #subtitling-order ── */
    $(document).on("click", ".buy-now-submit-btn", function (e) {
        e.preventDefault();
        e.stopPropagation();

        var $btn = $(this);
        var $modal = $(".modal.show");

        /* Find whichever form is inside the open modal */
        var $form = $modal.find(".place-your-order-form");
        if ($form.length === 0) {
            $form = $modal.find(".place-your-order-forma");
        }

        if ($form.length === 0) {
            console.error("Buy Now form not found in open modal.");
            return;
        }

        /* ── Clear previous errors ── */
        $form.find(".spn-buy-name, .spn-buy-email, .spn-buy-phone").text("");

        /* ── Read values ── */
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

        /* Collect checked services into comma-separated string */
        var services = [];
        $form.find('[name="buy_services"]:checked').each(function () {
            services.push($(this).val());
        });
        var servicesStr = services.length > 0 ? services.join(", ") : "None selected";

        /* ── Validate ── */
        var isValid = true;

        if (!name) {
            $form.find(".spn-buy-name").text("Field Can't be Empty");
            isValid = false;
        }
        if (!email) {
            $form.find(".spn-buy-email").text("Field Can't be Empty");
            isValid = false;
        } else if (!isValidEmail(email)) {
            $form.find(".spn-buy-email").text("Enter a valid email address");
            isValid = false;
        }
        if (!phone) {
            $form.find(".spn-buy-phone").text("Field Can't be Empty");
            isValid = false;
        } else if (!isValidPhone(phone)) {
            $form.find(".spn-buy-phone").text("Phone must contain only digits (7–15 digits)");
            isValid = false;
        }

        if (!isValid) return;

        /* ── Disable button ── */
        $btn.html("Please Wait...").prop("disabled", true);

        console.log("Buy Now clicked - sending AJAX");

        /* ── AJAX — WebMethod via JSON.stringify ── */
        $.ajax({
            type: "POST",
            url: "/Default.aspx/SavePlaceOrder",
            data: JSON.stringify({
                FullName: name,
                Email: email,
                Phone: phone,
                Company: company,
                ProjectTitle: title,
                Description: desc,
                PackageName: pkg,
                Services: servicesStr,
                DriveLink: drive,
                RefLink: ref,
                Others: others
            }),
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function (response) {
                console.log("Response:", response);
                $btn.html("Place Your Order ↗").prop("disabled", false);

                if (response.d === "1") {

                    /* ── Reset every field manually ── */
                    $form.find('input[type="text"], input[type="email"], input[type="tel"], input[type="url"], textarea').val("");
                    $form.find('input[type="checkbox"]').prop("checked", false);
                    $form.find(".spn-buy-name, .spn-buy-email, .spn-buy-phone").text("");

                    /* ── Find modal by ID since it may have moved to body ── */
                    var modalId = $modal.attr("id");
                    var $liveModal = $("#" + modalId);
                    var $successMsg = $liveModal.find(".buy-now-messages");

                    $successMsg
                        .removeClass("msg-error")
                        .addClass("form-message msg-success")
                        .html('<span class="msg-icon">✅</span> Your order has been submitted! We\'ll get back to you within 24 hours.')
                        .css("display", "block");

                    /* ── Wait 2s, close modal, then show toast ── */
                    setTimeout(function () {

                        $successMsg.hide();

                        var bsModal = bootstrap.Modal.getInstance($liveModal[0]);
                        if (bsModal) {
                            bsModal.hide();
                        } else {
                            $liveModal.modal("hide");
                        }

                        setTimeout(function () {
                            $("body").removeClass("modal-open").css({ "overflow": "", "padding-right": "" });
                            $(".modal-backdrop").remove();

                            if (typeof Swal !== "undefined") {
                                const Toast = Swal.mixin({
                                    toast: true,
                                    position: "top-end",
                                    showConfirmButton: false,
                                    timer: 4000,
                                    timerProgressBar: true,
                                    didOpen: function (toast) {
                                        toast.onmouseenter = Swal.stopTimer;
                                        toast.onmouseleave = Swal.resumeTimer;
                                    }
                                });
                                Toast.fire({ icon: "success", title: "Order submitted!", text: "We'll reach out within 24 hours." });
                            }
                        }, 600);

                    }, 2000);

                } else {
                    if (typeof Swal !== "undefined") {
                        Swal.fire({
                            icon: "error",
                            title: "Oops!",
                            text: "Error: " + response.d,
                            position: "top-end",
                            toast: true,
                            showConfirmButton: false,
                            timer: 3000
                        });
                    }
                }
            },
            error: function (err) {
                console.log(err);
                $btn.html("Place Your Order ↗").prop("disabled", false);
                if (typeof Swal !== "undefined") {
                    Swal.fire({
                        icon: "error",
                        title: "AJAX Error",
                        text: err.responseText,
                        position: "top-end",
                        toast: true,
                        showConfirmButton: false,
                        timer: 3000
                    });
                }
            }
        });
    });

    /* ── Contact Form ── */
    $("#contact-submit-btn").on("click", function () {
        var $form = $("#contact-form");
        var $msgBox = $form.find(".messages");
        var $btn = $(this);

        var name = ($form.find('[name="name"]').val() || "").trim();
        var email = ($form.find('[name="email"]').val() || "").trim();
        var phone = ($form.find('[name="phone"]').val() || "").trim();
        var subject = ($form.find('[name="subject"]').val() || "").trim();
        var message = ($form.find('[name="message"]').val() || "").trim();

        if (!name || !email || !phone || !message) {
            showMessage($msgBox, "error", "Please fill in all required fields.");
            return;
        }
        if (!isValidEmail(email)) {
            showMessage($msgBox, "error", "Please enter a valid email address.");
            return;
        }
        if (!isValidPhone(phone)) {
            showMessage($msgBox, "error", "Please enter a valid phone number (7-15 digits).");
            return;
        }

        var fd = new FormData();
        fd.append("form_action", "contact");
        fd.append("contact_name", name);
        fd.append("contact_email", email);
        fd.append("contact_phone", phone);
        fd.append("contact_subject", subject);
        fd.append("contact_message", message);
        fd.append("__VIEWSTATE", $('[name="__VIEWSTATE"]').val() || "");
        fd.append("__VIEWSTATEGENERATOR", $('[name="__VIEWSTATEGENERATOR"]').val() || "");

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
                var obj = null;

                if (typeof res === "object" && res !== null) {
                    obj = res;
                } else {
                    try {
                        var raw = String(res).trim();
                        var s = raw.indexOf("{");
                        var en = raw.lastIndexOf("}");
                        if (s !== -1 && en !== -1) {
                            obj = JSON.parse(raw.slice(s, en + 1));
                        }
                    } catch (ex) {
                        obj = null;
                    }
                }

                if (obj && obj.success === true) {
                    showMessage($msgBox, "success", obj.message);
                    $form.find('input[type="text"], input[type="email"], input[type="tel"]').val("");
                    $form.find("textarea").val("");
                    setTimeout(function () { $msgBox.slideUp(300); }, 4000);
                } else if (obj && obj.success === false) {
                    showMessage($msgBox, "error", obj.message);
                } else {
                    showMessage($msgBox, "success", "Message sent! We'll get back to you soon.");
                    $form.find('input[type="text"], input[type="email"], input[type="tel"]').val("");
                    $form.find("textarea").val("");
                    setTimeout(function () { $msgBox.slideUp(300); }, 4000);
                }
            },
            error: function (xhr) {
                setLoading($btn, false);
                showMessage($msgBox, "error", "Server error (" + xhr.status + "). Please try again later.");
            }
        });
    });

    /* ── Shared UI helpers ── */
    function showMessage($msg, type, text) {
        $msg.removeClass("msg-success msg-error")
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

})(jQuery);