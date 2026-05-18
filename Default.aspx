<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>
<html lang="zxx">

<ad>
    <!-- Metas -->
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
    <meta name="keywords" content="Editto - Video Editor, Motion Designer in Bangalore" />
    <meta name="description" content="Editto - Video Editor, Motion Designer in Bangalore" />
    <meta name="author" content="" />

    <!-- Title  -->
    <title>Editto</title>

    <!-- Favicon -->
    <link rel="shortcut icon" href="assets/images/editti-favicon.png" />

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&amp;display=swap" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Six+Caps&amp;display=swap" rel="stylesheet" />
    <!-- line icons -->

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter+Tight:ital,wght@0,100..900;1,100..900&display=swap"
        rel="stylesheet">



    <!-- Plugins -->
    <link rel="stylesheet" href="common/css/plugins.css" />

    <!-- Core Style Css -->
    <link rel="stylesheet" href="common/css/common_style.css" />
    <link rel="stylesheet" href="assets/css/home8-style.css" />
    <link rel="stylesheet" href="assets/css/custom.css" />
    <link rel="stylesheet" href="assets/css/responsive.css" />

    <style>
        /* ── Form feedback messages ─────────────────────────────────────────── */
        .form-message {
            display: none;
            padding: 14px 20px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            margin-top: 16px;
            line-height: 1.5;
        }

        .msg-success {
            background: #e8f5e9;
            border-left: 4px solid #43a047;
            color: #2e7d32;
        }

        .msg-error {
            background: #fdecea;
            border-left: 4px solid #e53935;
            color: #c62828;
        }

        .msg-icon {
            margin-right: 8px;
        }

        /* ── Submit button spinner ──────────────────────────────────────────── */
        .spinner {
            display: inline-block;
            width: 14px;
            height: 14px;
            border: 2px solid currentColor;
            border-top-color: transparent;
            border-radius: 50%;
            animation: spin .7s linear infinite;
            vertical-align: middle;
            margin-right: 6px;
        }

        @keyframes spin {
            to {
                transform: rotate(360deg);
            }
        }

        /* ── Package badge inside modal ─────────────────────────────────────── */
        #buy-package-badge {
            display: inline-block;
            background: #f0e6ff;
            color: #7b2ff7;
            font-weight: 700;
            border-radius: 6px;
            padding: 4px 16px;
            font-size: 14px;
            margin-bottom: 12px;
        }
    </style>
    </head>
   

    <%--<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">--%>
    <body>
        <form id="form1" runat="server">
            <div>
                <nav class="navbar navbar-expand-lg custom-navbar">
                    <div class="container">

                        <!-- Logo -->
                        <a class="logo" href="#home">
                            <img src="assets/images/editto-logo.png" alt="logo" />
                        </a>


                        <div class="mobile-right d-lg-none">

                            <!-- Book a Call -->
                            <a href="#contact-us" class="mobile-book-btn">
                                <span>Book a Call</span>
                                <span class="icon">
                                    <img src="assets/images/arrow-top-right.svg" alt="">
                                </span>
                            </a>

                            <!-- Toggle -->
                            <button class="mobile-toggle" type="button" aria-label="Open Menu">
                                <span></span>
                                <span></span>
                                <span></span>
                            </button>

                        </div>
                        <!-- Mobile Sidebar Overlay -->
                        <div class="mobile-overlay"></div>

                        <!-- Mobile Sidebar -->
                        <div class="mobile-sidebar">
                            <button class="close-sidebar">&times;</button>

                            <a class="logo mobile-side-logo" href="#home">
                                <img src="assets/images/editto-logo.png" alt="logo" />
                            </a>

                            <ul class="mobile-menu">
                                <li><a href="#home">Home</a></li>
                                <li><a href="#our-packages">Packages</a></li>
                                <li><a href="#about-us">About Us</a></li>
                                <li><a href="#our-work">Our Work</a></li>
                                <li><a href="#contact-us">Contact Us</a></li>
                            </ul>

                            <a href="#contact-us" class="butn butn-rounded mt-4 d-inline-block">Book a Call
                            </a>
                        </div>

                        <!-- Desktop Menu -->
                        <div class="collapse navbar-collapse desktop-menu" id="navbarSupportedContent">
                            <ul class="navbar-nav mx-auto">
                                <li class="nav-item"><a class="nav-link active" href="#home">Home</a></li>
                                <li class="nav-item"><a class="nav-link" href="#our-packages">Packages</a></li>
                                <li class="nav-item"><a class="nav-link" href="#about-us">About Us</a></li>
                                <li class="nav-item"><a class="nav-link" href="#our-work">Our Work</a></li>
                                <li class="nav-item"><a class="nav-link" href="#contact-us">Contact Us</a></li>
                            </ul>
                        </div>

                        <!-- Desktop Button -->
                        <div class="topnav d-flex align-items-center desktop-btn">
                            <a href="#contact-us" class="butn butn-rounded">
                                <div class="d-flex align-items-center">
                                    <span>Book a Call</span>
                                    <span class="icon ml-10">
                                        <img src="assets/images/arrow-top-right.svg" alt="" />
                                    </span>
                                </div>
                            </a>
                        </div>

                    </div>
                </nav>
                <!-- ==================== End Navbar ==================== -->

                <div id="smooth-wrapper">
                    <div id="smooth-content">
                        <main>
                            <!-- ==================== Start Header ==================== -->

                            <header class="header-cst" id="home">
                                <div class="container-fluid">
                                    <div class="hero-banner">
                                        <video src="assets/images/Editto v3.mp4" autoplay muted loop></video>
                                        <div class="hero-banner-text text-center">
                                            <h1 class="title-font">We Edit Your <span class="italic-text">Videos</span> </h1>
                                            <!-- <h4 class="mt-30 fw-300">
                      Reliable Design Studio <br />
                      where can make your ideas come true
                    </h4> -->
                                            <p class="text-white para12">
                                                we craft sleek and story driven videos from your raw clips with speed, authenticity,
                                    without any hassle.
                                            </p>
                                            <a href="#our-packages" class="butn butn-rounded">Get Started
                                    <span class="icon ml-10">
                                        <img src="assets/images/arrow-top-right.svg" alt="" />
                                    </span>
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </header>

                            <!-- ==================== End Header ==================== -->
                            <!-- ==================== Start Intro ==================== -->
                            <section class="services-sa section-padding" id="about-us">
                                <div class="container">
                                    <div class="sec-head mb-100">
                                        <div class="row">
                                            <div class="">
                                                <!--     col-lg-6 -->


                                                <h6 class="sub-head margin-btm-20">Powerful Video Editing for <span
                                                    class="italic-text">Creators & Brands</span> </h6>
                                            </div>
                                            <div class="">
                                                <!--     col-lg-7 -->
                                                <h5 class="para12 custom-font">Great videos shouldn’t take forever. Editto is your one-stop space for fast,
                                        reliable, and
                                        creative video editing without missed deadlines or messy communication.
                                        We turn your footage into impactful content.

                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <!--gallery section-->
                                    <!-- <marquee behavior="scroll" direction="left" scrollamount="10"> -->
                                    <!-- <div class="row gl-section">
                  
                               
                            <div class="col-lg-3 gallery-content ">
                                <div class="item md-mb50">

                                    <div class="img">
                                        
                                        
                                        <h2 class="service-title">
                                            <i class="bi bi-phone"></i>
                                            Reels & Vlogs
                                        </h2>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="col-lg-3 gallery-content ">
                                <div class="item md-mb50">

                                    <div class="img">
                                       
                                        <h3 class="service-title"><i class="bi bi-film"></i> Advanced Video Editing</h3>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-3 gallery-content">
                                <div class="item md-mb50">

                                    <div class="img">
                                       
                                        <h3 class="service-title"><i class="bi bi-mic-fill"></i> Podcast</h3>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-3 gallery-content">
                                <div class="item">

                                    <div class="img">
                                     
                                        <h3 class="service-title"><i class="bi bi-briefcase"></i> Digital Ads</h3>
                                    </div>
                                </div>
                            </div>
                       
                        </div> -->

                                    <div class="services-marquee d-none-mobile">
                                        <div class="marquee-track d-none-mobile">

                                            <!-- Your items (FIRST SET) -->
                                            <div class="service-item service-title"><i class="bi bi-phone"></i>Reels & Vlogs</div>
                                            <div class="service-item service-title">
                                                <i class="bi bi-film"></i>Advanced Video
                                    Editing
                                            </div>
                                            <div class="service-item service-title"><i class="bi bi-mic-fill"></i>Podcast</div>
                                            <div class="service-item service-title">
                                                <i class="bi bi-briefcase"></i>Digital Ads
                                            </div>

                                            <!-- Duplicate items (SECOND SET for smooth loop) -->
                                            <div class="service-item service-title d-none-mobile">
                                                <i class="bi bi-phone"></i>Reels
                                    & Vlogs
                                            </div>
                                            <div class="service-item service-title d-none-mobile">
                                                <i class="bi bi-film"></i>
                                                Advanced Video Editing
                                            </div>
                                            <div class="service-item service-title d-none-mobile">
                                                <i class="bi bi-mic-fill"></i>
                                                Podcast
                                            </div>
                                            <div class="service-item service-title d-none-mobile">
                                                <i class="bi bi-briefcase"></i>
                                                Digital Ads
                                            </div>

                                        </div>

                                    </div>
                                    <div class=" services-marquee services-grid d-none-desktop">
                                        <div class="service-item service-title">
                                            <div class="inner-service">


                                                <i class="bi bi-mic-fill"></i>Podcast

                                            </div>
                                        </div>
                                        <div class="service-item service-title">
                                            <div class="inner-service">
                                                <i class="bi bi-briefcase"></i>Digital Ads
                                            </div>
                                        </div>
                                        <div class="service-item service-title">
                                            <div class="inner-service"><i class="bi bi-phone"></i>Reels & Vlogs</div>
                                        </div>
                                        <div class="service-item service-title">
                                            <div class="inner-service"><i class="bi bi-film"></i>Advanced Video Editing </div>
                                        </div>



                                    </div>

                                </div>
                            </section>

                            <!-- why choose -->
                            <section class="intro-cst section-padding " id="about-us">
                                <div class="container">
                                    <div class="sec-head mb-50 pb-30 bord-thin-bottom-light">
                                        <div class="d-flex align-items-center justify-content-center">
                                            <div class="section-title wow fadeInUp text-center">
                                                <h2 class="text-center">Why Choose <span class="italic-text">Editto?</span>
                                                </h2>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row justify-content-center whychoose">
                                        <div class="why-create-item orinted">

                                            <div class="col-lg-4  col-sm-12  col-xs-12  ">
                                                <div
                                                    class="why-create-content  bg-black  p-3 rounded-4 me-4 border-radius-10   d-flex flex-column align-items-center justify-content-center ">
                                                    <div>
                                                        <img src="assets/images/deadline.png" alt="">
                                                    </div>
                                                    <div class="why-create-heading">
                                                        <h3 class="fnt-22">Speed and Consistency</h3>
                                                    </div>
                                                    <div class="why-create-discription">
                                                        <p class="text-white mb-3 mt-3 text-center">
                                                            Every project, every time ready
                                                when you
                                                need it.
                                                        </p>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="col-lg-4  col-sm-12  col-xs-12">
                                                <div
                                                    class="why-create-content bg-black mb-4  p-3 rounded-4 me-4 border-radius-10 border  d-flex flex-column align-items-center justify-content-center">
                                                    <div class="mb-2">
                                                        <img src="assets/images/service.png" alt="">
                                                    </div>
                                                    <div class="why-create-heading">
                                                        <h3 class="fnt-22">Pro-Level Quality</h3>
                                                    </div>
                                                    <div class="why-create-discription">
                                                        <p class="text-white mb-3 mt-3 text-center">
                                                            Each video is crafted and
                                                checked by
                                                editors who understand your world
                                                        </p>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="col-lg-4   col-sm-12  col-xs-12 ">
                                                <div
                                                    class="why-create-content bg-black   p-3 rounded-4 border-radius-10 border  d-flex flex-column align-items-center justify-content-center">
                                                    <div>
                                                        <img src="assets/images/delivery.png" alt="">
                                                    </div>
                                                    <div class="why-create-heading">
                                                        <h3 class="fnt-22">Any Format Delivery</h3>
                                                    </div>
                                                    <div class="why-create-discription">
                                                        <p class="text-white mb-3 mt-3 text-center">
                                                            Get videos tailored to the exact
                                                specs
                                                for Instagram, YouTube, TikTok, and more.
                                                        </p>
                                                    </div>
                                                </div>
                                            </div>


                                            <div class="col-lg-4  col-sm-12  col-xs-12">
                                                <div
                                                    class="why-create-content bg-black   p-3 rounded-4 border-radius-10 border  d-flex flex-column align-items-center justify-content-center">
                                                    <div class="mb-2">
                                                        <img src="assets/images/collaboration.png" alt="">
                                                    </div>
                                                    <div class="why-create-heading">
                                                        <h3 class="fnt-22 mt-1">Your Creative Partner</h3>
                                                    </div>
                                                    <div class="why-create-discription">
                                                        <p class="text-white mb-3 mt-3 text-center">
                                                            Editto employs secure cloud
                                                storage,
                                                encryption, and strict access controls to keep every file and project
                                                confidential.
                                                        </p>
                                                    </div>
                                                </div>
                                            </div>





                                            <div class="col-lg-4   col-sm-12  col-xs-12">
                                                <div
                                                    class="why-create-content border  bg-black  p-3 rounded-4  border-radius-10 border d-flex flex-column align-items-center justify-content-center">
                                                    <div class="mb-1">
                                                        <img src="assets/images/chat.png" alt="">
                                                    </div>
                                                    <div class="why-create-heading">
                                                        <h3 class="fnt-22">Simple Feedback</h3>
                                                    </div>
                                                    <div class="why-create-discription">
                                                        <p class="text-white mb-3 mt-3 text-center">
                                                            Use our integrated commenting
                                                tool for
                                                clear and quick revisions.
                                                        </p>
                                                    </div>
                                                </div>
                                            </div>



                                            <div class="col-lg-4  col-sm-12  col-xs-12">
                                                <div
                                                    class="why-create-content bg-black   p-3 rounded-4  border-radius-10 border d-flex flex-column justify-content-center align-items-center">
                                                    <div class="mb-1">
                                                        <img src="assets/images/secure-data.png" alt="">
                                                    </div>
                                                    <div class="why-create-heading">
                                                        <h3 class="fnt-22">Data Security</h3>
                                                    </div>
                                                    <div class="why-create-discription">
                                                        <p class="text-white mb-3 mt-3 text-center">
                                                            Editto employs secure cloud
                                                storage,
                                                encryption, and strict access controls to keep every file and project
                                                confidential.
                                                        </p>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                            </section>


                            <!-- ==================== Start services ==================== -->

                            <section class="services-cst" id="our-packages">
                                <div class="container-fluid ">
                                    <div class="light-bg section-padding radius-30">
                                        <div class="container">
                                            <div class="price">


                                                <div class="sec-head remove-mpb mb-30 pb-30 bord-thin-bottom">
                                                    <div class="d-flex justify-content-between align-items-center">
                                                        <div class="section-title wow fadeInUp">
                                                            <h2 class="">Our <span class="italic-text">Services </span></h2>
                                                        </div>

                                                    </div>
                                                </div>
                                                <!-- Nav tabs -->

                                                <div class="row">
                                                    <div class="col-12">
                                                        <div class="about-us-content text-start">
                                                            <p class="mb-3 para12">
                                                                We work alongside you, shaping raw material into a well-paced,
                                                    captivating
                                                    story. Our workflows prioritize clear communication and attention to
                                                    detail,
                                                    making them ideal for everything from ad campaigns to corporate
                                                    videos.
                                                            </p>
                                                        </div>
                                                    </div>
                                                    <!-- <div class="packages-nav-button">
                                             <div class="swiper-button-prev  d-desktop-remove" ></div>
                                            <div class="swiper-button-next d-desktop-remove"></div>
                                        </div> -->
                                                    <div class="swiper package-swiper ">
                                                        <div class="swiper-wrapper">

                                                            <div class="swiper-slide">
                                                                <div class=" mb-20">
                                                                    <div class="item md-mb50" data-wow-delay="0.4s">
                                                                        <div class="head mb-20">
                                                                            <h5 class="mb-10">Reels & Vlogs
                                                                            </h5>
                                                                            <h6 class="fz-16 fw-400 sub-font">Take your content game to the next level with a
                                                                    batch that’s
                                                                    built for consistency, speed, and standout quality.
                                                                            </h6>
                                                                        </div>
                                                                        <!-- <div class="package-sample-video">
                                                                <h4>Sample Video</h4>
                                                                <div class="bg-img bg-img33"
                                                                    data-background="assets/images/video-editing-2.png">
                                                                    <div class="play-button">
                                                                        <a href="https://www.youtube.com/watch?v=AzwC6umvd1s"
                                                                            class="vid">
                                                                            <i class="fas fa-play"></i>
                                                                        </a>
                                                                    </div>
                                                                </div>
                                                            </div> -->
                                                                        <div class="feat mb-20 pb-20 bord-thin-bottom">
                                                                            <ul class="rest sub-font">
                                                                                <li>
                                                                                    <span class="ti-check icon"></span>10
                                                                        Professionally
                                                                        Edited Videos
                                                                                </li>
                                                                                <li>
                                                                                    <span class="ti-check icon"></span>Upto 90
                                                                        seconds each
                                                                                </li>

                                                                                <li>
                                                                                    <span class="ti-check icon"></span>

                                                                                    2 Rounds of Revisions Per Video
                                                                                </li>

                                                                                <li>
                                                                                    <span class="ti-check icon"></span>Effortless
                                                                        Briefing
                                                                                </li>


                                                                            </ul>


                                                                            <a href="" class=" more-features" data-bs-toggle="modal" data-bs-target="#pipeline-1">More features -></a>

                                                                            <!-- Modal Body -->
                                                                            <!-- if you want to close by clicking outside the modal, delete the last endpoint:data-bs-backdrop and data-bs-keyboard -->
                                                                            <div class="modal fade" id="pipeline-1" tabindex="-1"
                                                                                data-bs-backdrop="true" data-bs-keyboard="false"
                                                                                role="dialog" aria-labelledby="modalTitleId"
                                                                                aria-hidden="true">
                                                                                <div class="modal-dialog modal-dialog-scrollable modal-dialog-centered "
                                                                                    role="document">
                                                                                    <div class="modal-content">
                                                                                        <div class="modal-header">
                                                                                            <h5 class="modal-title text-dark"
                                                                                                id="modalTitleId">Reels & Vlogs

                                                                                            </h5>
                                                                                            <button type="button" class="btn-close"
                                                                                                data-bs-dismiss="modal"
                                                                                                aria-label="Close">
                                                                                            </button>
                                                                                        </div>
                                                                                        <div class="modal-body">
                                                                                            <div class="service-list">
                                                                                                <div
                                                                                                    class="feat mb-10 pb-20 bord-thin-bottom">

                                                                                                    <ul class="rest sub-font">
                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Sound Design (Fully
                                                                                                licensed SFX and
                                                                                                background music, mixed
                                                                                                to make your video
                                                                                                shine)
                                                                                                        </li>
                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Custom Motion Graphics
                                                                                                (Titles and transitions,
                                                                                                tailored for every
                                                                                                video)
                                                                                                        </li>
                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Platform-Ready Formats
                                                                                                (Exported and optimized
                                                                                                for all major platforms)
                                                                                                        </li>

                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Direct, Simple Briefing
                                                                                                (Straightforward
                                                                                                onboarding to get
                                                                                                started fast)
                                                                                                        </li>

                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Frame.io Feedback &
                                                                                                Approvals (Collaborative
                                                                                                review and sign off
                                                                                                process)
                                                                                                        </li>
                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Consistent Style,
                                                                                                Brand-Focused Edits (
                                                                                                Maintain visual harmony
                                                                                                and tone across your
                                                                                                full batch)

                                                                                                        </li>
                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Perfect for (Quick turn
                                                                                                social uploads, punchy
                                                                                                vlogs, creator reels,
                                                                                                channel launches, and
                                                                                                campaign content )
                                                                                                        </li>



                                                                                                    </ul>
                                                                                                </div>

                                                                                            </div>

                                                                                        </div>

                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                        <div
                                                                            class="amount-placeorder d-flex justify-content-between">
                                                                            <!-- <div class="amount d-flex align-items-center">
                                                                    <h2><span>₹</span> 40,000</h2>
                                                                </div> -->
                                                                            <div class="width-full">
                                                                                <button type="button"
                                                                                    class="butn butn-md butn-bord butn-rounded butn-black"
                                                                                    data-bs-toggle="modal"
                                                                                    data-bs-target="#place-order"
                                                                                    data-bs-name="Reels-and-Vlogs">

                                                                                    <span class="text">Buy Now</span>
                                                                                </button>

                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="swiper-slide">
                                                                <div class=" mb-20">
                                                                    <div class="item md-mb50 " data-wow-delay="0.4s">
                                                                        <div class="head mb-20">
                                                                            <h5 class="mb-10">Advanced Video Editing
                                                                            </h5>
                                                                            <h6 class="fz-16 fw-400 sub-font">Your story, elevated to cinematic heights; ideal for
                                                                    business, events, and standout
                                                                            <br
                                                                                class="d-none-mobile">
                                                                                storytelling.
                                                                            </h6>
                                                                        </div>
                                                                        <!-- <div class="package-sample-video">
                                                                <h4>Sample Video</h4>
                                                                <div class="bg-img"
                                                                    data-background="assets/images/video-editing-3.png">
                                                                    <div class="play-button">
                                                                        <a href="https://youtu.be/AzwC6umvd1s"
                                                                            class="vid">
                                                                            <i class="fas fa-play"></i>
                                                                        </a>
                                                                    </div>
                                                                </div>
                                                            </div> -->
                                                                        <div class="feat mb-20 pb-20 bord-thin-bottom">
                                                                            <ul class="rest sub-font">
                                                                                <li>
                                                                                    <span class="ti-check icon"></span>
                                                                                    1 Complex Video Edit
                                                                                </li>

                                                                                <li>
                                                                                    <span class="ti-check icon"></span>

                                                                                    up to 4 minutes (180 seconds)
                                                                                </li>
                                                                                <li>
                                                                                    <span class="ti-check icon"></span>
                                                                                    2 Rounds of Revisions
                                                                                </li>
                                                                                <li>
                                                                                    <span class="ti-check icon"></span>
                                                                                    Personal Project Manager
                                                                                </li>

                                                                            </ul>

                                                                            <a href="" class=" more-features" data-bs-toggle="modal"
                                                                                data-bs-target="#pipeline-2">More features -></a>
                                                                            <!-- Modal Body -->
                                                                            <!-- if you want to close by clicking outside the modal, delete the last endpoint:data-bs-backdrop and data-bs-keyboard -->
                                                                            <div class="modal fade" id="pipeline-2" tabindex="-1"
                                                                                data-bs-backdrop="true" data-bs-keyboard="false"
                                                                                role="dialog" aria-labelledby="modalTitleId"
                                                                                aria-hidden="true">
                                                                                <div class="modal-dialog modal-dialog-scrollable modal-dialog-centered "
                                                                                    role="document">
                                                                                    <div class="modal-content">
                                                                                        <div class="modal-header">
                                                                                            <h5 class="modal-title text-dark"
                                                                                                id="modalTitleId">Advanced Video Editing

                                                                                            </h5>
                                                                                            <button type="button" class="btn-close"
                                                                                                data-bs-dismiss="modal"
                                                                                                aria-label="Close">
                                                                                            </button>
                                                                                        </div>
                                                                                        <div class="modal-body">
                                                                                            <div class="service-list">
                                                                                                <div
                                                                                                    class="feat mb-10 pb-20 bord-thin-bottom">

                                                                                                    <ul class="rest sub-font">
                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Impactful Sound Design
                                                                                                (AI and human VO, fully
                                                                                                licensed SFX and music
                                                                                                for dynamic, high impact
                                                                                                audio)

                                                                                                        </li>
                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Dynamic Motion Graphics
                                                                                                (Titles, lower thirds,
                                                                                                transitions, graphic
                                                                                                overlays, animated CTAs,
                                                                                                product windows and
                                                                                                brand elements)
                                                                                                        </li>

                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Personal Project Manager
                                                                                                ( A dedicated point of
                                                                                                contact to keep your
                                                                                                project on track)
                                                                                                        </li>
                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Platform Ready Formats
                                                                                                (Optimized exports for
                                                                                                corporate presentations,
                                                                                                social, web, events, and
                                                                                                all digital ad
                                                                                                platforms)
                                                                                                        </li>
                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>

                                                                                                            Frame.io Feedback &
                                                                                                Review (Collaborative,
                                                                                                streamlined feedback and
                                                                                                approval process)
                                                                                                        </li>

                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Perfect For(Corporate
                                                                                                films, digital ads,
                                                                                                event highlights,
                                                                                                documentaries, in depth
                                                                                                product videos, social
                                                                                                media ads, campaign
                                                                                                launches, promotional
                                                                                                videos, and product
                                                                                                announcements)
                                                                                                        </li>



                                                                                                    </ul>
                                                                                                </div>

                                                                                            </div>

                                                                                        </div>

                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                        <div
                                                                            class="amount-placeorder d-flex justify-content-between">
                                                                            <!-- <div class="amount d-flex align-items-center">
                                                                    <h2><span>₹</span> 35,000</h2>
                                                                </div> -->
                                                                            <div class="width-full">
                                                                                <button type="button"
                                                                                    class="butn butn-md butn-bord butn-rounded butn-black"
                                                                                    data-bs-toggle="modal"
                                                                                    data-bs-target="#place-order"
                                                                                    data-bs-name="advanced-video-editing">
                                                                                    <span class="text">Buy Now</span>
                                                                                </button>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="swiper-slide">
                                                                <div class=" mb-20">
                                                                    <div class="item md-mb50 mt-5" data-wow-delay="0.4s">
                                                                        <div class="head mb-20">
                                                                            <h5 class="mb-10">Podcast Video Editing
                                                                            </h5>
                                                                            <h6 class="fz-16 fw-400 sub-font">Turn your recording into a polished, share worthy,
                                                                    insightful, professional, and ready for every
                                                                    platform.
                                                                            </h6>
                                                                        </div>
                                                                        <!-- <div class="package-sample-video">
                                                                <h4>Sample Video</h4>
                                                                <div class="bg-img"
                                                                    data-background="assets/images/video-editing-4.png">
                                                                    <div class="play-button">
                                                                        <a href="https://youtu.be/AzwC6umvd1s"
                                                                            class="vid">
                                                                            <i class="fas fa-play"></i>
                                                                        </a>
                                                                    </div>
                                                                </div>
                                                            </div> -->
                                                                        <div class="feat mb-20 pb-20 bord-thin-bottom">
                                                                            <ul class="rest sub-font">
                                                                                <li>
                                                                                    <span class="ti-check icon"></span>
                                                                                    Professionally
                                                                        Edited Podcast Video
                                                                                </li>
                                                                                <li>
                                                                                    <span class="ti-check icon"></span>

                                                                                    up to 30 minutes long.
                                                                                </li>
                                                                                <li>
                                                                                    <span class="ti-check icon"></span>Swift
                                                                        Turnaround
                                                                        (first cut within 3–4 days)
                                                                                </li>
                                                                                <li>
                                                                                    <span class="ti-check icon"></span>2 Rounds of
                                                                        Revisions
                                                                                </li>


                                                                            </ul>

                                                                            <a href="" class=" more-features" data-bs-toggle="modal"
                                                                                data-bs-target="#pipeline-3">More features -></a>
                                                                            <!-- Modal Body -->


                                                                            <!-- if you want to close by clicking outside the modal, delete the last endpoint:data-bs-backdrop and data-bs-keyboard -->
                                                                            <div class="modal fade" id="pipeline-3" tabindex="-1"
                                                                                data-bs-backdrop="true" data-bs-keyboard="false"
                                                                                role="dialog" aria-labelledby="modalTitleId"
                                                                                aria-hidden="true">
                                                                                <div class="modal-dialog modal-dialog-scrollable modal-dialog-centered "
                                                                                    role="document">
                                                                                    <div class="modal-content">
                                                                                        <div class="modal-header">
                                                                                            <h5 class="modal-title text-dark" id="modalTitleId">Podcast Video Editing

                                                                                            </h5>
                                                                                            <button type="button" class="btn-close"
                                                                                                data-bs-dismiss="modal"
                                                                                                aria-label="Close">
                                                                                            </button>
                                                                                        </div>
                                                                                        <div class="modal-body">
                                                                                            <div class="service-list">
                                                                                                <div
                                                                                                    class="feat mb-10 pb-20 bord-thin-bottom">

                                                                                                    <ul class="rest sub-font">
                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Rich Sound Design (Fully
                                                                                                licensed SFX, audio
                                                                                                balancing,
                                                                                                and noise reduction)
                                                                                                        </li>
                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Engaging Motion Graphics
                                                                                                (intros, animated name
                                                                                                tags,
                                                                                                lower thirds, and
                                                                                                transitions)
                                                                                                        </li>
                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Personal Project Manager
                                                                                                        </li>
                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Platform-Ready Delivery
                                                                                                Formats (optimized for
                                                                                                all
                                                                                                podcast-friendly
                                                                                                platforms)
                                                                                                        </li>

                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Frame.io Feedback &
                                                                                                Review
                                                                                                collaboration for
                                                                                                effortless,
                                                                                                precise revisions

                                                                                                        </li>
                                                                                                        <li>
                                                                                                            <span
                                                                                                                class="ti-check icon"></span>
                                                                                                            Perfect For: Video
                                                                                                podcasts,
                                                                                                interview shows, expert
                                                                                                conversations, branded
                                                                                                content
                                                                                                        </li>
                                                                                                    </ul>
                                                                                                </div>

                                                                                            </div>

                                                                                        </div>

                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                        <div
                                                                            class="amount-placeorder d-flex justify-content-between">
                                                                            <!-- <div class="amount d-flex align-items-center">
                                                                    <h2><span>₹</span> 35,000</h2>
                                                                </div> -->
                                                                            <div class="width-full">
                                                                                <button type="button"
                                                                                    class="butn butn-md butn-bord butn-rounded butn-black"
                                                                                    data-bs-toggle="modal"
                                                                                    data-bs-target="#place-order"
                                                                                    data-bs-name="podcast-video-editing">
                                                                                    <span class="text">Buy Now</span>
                                                                                </button>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>

                                                            <div class="swiper-slide">
                                                                <div class="mb-20">
                                                                    <div class="item md-mb50" data-wow-delay="0.4s">

                                                                        <div class="head mb-20">
                                                                            <h5 class="mb-10">Subtitling & Localization
                                                                            </h5>

                                                                            <h6 class="fz-16 fw-400 sub-font">Expand your content globally with multilingual
                                                                    subtitles,
                                                                    dubbing support, and platform-ready localization
                                                                    services.
                                                                            </h6>
                                                                        </div>

                                                                        <div class="feat mb-20 pb-20 bord-thin-bottom">
                                                                            <ul class="rest sub-font">

                                                                                <li>
                                                                                    <span class="ti-check icon"></span>
                                                                                    Multilingual Subtitle Translation
                                                                                </li>

                                                                                <li>
                                                                                    <span class="ti-check icon"></span>
                                                                                    Platform-Ready Subtitle Formats
                                                                                </li>

                                                                                <li>
                                                                                    <span class="ti-check icon"></span>
                                                                                    Global Audience Reach
                                                                                </li>

                                                                                <li>
                                                                                    <span class="ti-check icon"></span>
                                                                                    Translation, Dubbing & Subtitling
                                                                                </li>

                                                                            </ul>

                                                                            <a href="" class="more-features" data-bs-toggle="modal"
                                                                                data-bs-target="#pipeline-4">More features ->
                                                                            </a>

                                                                            <!-- Modal -->



                                                                            <div class="modal fade" id="pipeline-4" tabindex="-1" data-bs-backdrop="true" data-bs-keyboard="false" role="dialog" aria-hidden="true">
                                                                                <div class="modal-dialog modal-dialog-scrollable modal-dialog-centered" role="document">
                                                                                    <div class="modal-content">
                                                                                        <div class="modal-header">
                                                                                            <h5 class="modal-title text-dark">Subtitling & Localization
                                                                                            </h5>
                                                                                            <button type="button" class="butn butn-md butn-bord butn-rounded butn-black" data-bs-toggle="modal" data-bs-target="#subtitling-order" data-bs-name="submittting-localization">
                                                                                                <span class="text">Buy Now</span>
                                                                                            </button>
                                                                                        </div>
                                                                                        <div class="modal-body">
                                                                                            <div class="service-list">
                                                                                                <div class="feat mb-10 pb-20 bord-thin-bottom">
                                                                                                    <ul class="rest sub-font">
                                                                                                        <li>
                                                                                                            <span class="ti-check icon"></span>Translation Services for multiple languages
                                                                                                        </li>

                                                                                                        <li>
                                                                                                            <span class="ti-check icon"></span>Professional Subtitle Creation & Sync
                                                                                                        </li>

                                                                                                        <li>
                                                                                                            <span class="ti-check icon"></span>Dubbing & Voice-over Support
                                                                                                        </li>

                                                                                                        <li>
                                                                                                            <span class="ti-check icon"></span>Platform-Ready Subtitle  Exports (SRT, VTT, embedded  captions, etc.)
                                                                                                        </li>

                                                                                                        <li>
                                                                                                            <span class="ti-check icon"></span>Localization tailored for regional audiences
                                                                                                        </li>

                                                                                                        <li><span class="ti-check icon"></span>Perfect For: YouTube videos, OTT content,  corporate films, ads, podcasts, training videos, and   global campaigns
                                                                                                        </li>

                                                                                                    </ul>

                                                                                                </div>
                                                                                            </div>

                                                                                        </div>

                                                                                    </div>
                                                                                </div>
                                                                            </div>

                                                                        </div>

                                                                        <div class="amount-placeorder d-flex justify-content-between">
                                                                            <div class="width-full">
                                                                                <button type="button" class="butn butn-md butn-bord butn-rounded butn-black" data-bs-toggle="modal" data-bs-target="#subtitling-order">
                                                                                    <span class="text">Buy Now</span>
                                                                                </button>
                                                                            </div>
                                                                        </div>

                                                                    </div>
                                                                </div>
                                                            </div>



                                                            <!-- new one added based on clients need -->

                                                        </div>
                                                        <div class="swiper-pagination"></div>
                                                        <div class="swiper-button-prev "></div>
                                                        <div class="swiper-button-next"></div>
                                                    </div>
                                                </div>




                                                <!-- Place Your Order Modal -->
                                                <%--FIRST fORM--%>
                                                <div class="modal fade" id="place-order" tabindex="-1" aria-labelledby="orderModalLabel" aria-hidden="true">
                                                    <div class="modal-dialog modal-dialog-centered modal-xl-custom mt-50">
                                                        <div class="modal-content border-0 rounded-4 shadow">
                                                            <!-- Close Button -->
                                                            <button type="button" class="btn-close btn-close-custom" data-bs-dismiss="modal" aria-label="Close"></button>
                                                            <div class="modal-body p-0 modal-body-flex">
                                                                <!-- Left Section -->
                                                                <div class="left-section p-5 d-flex flex-column justify-content-start">
                                                                    <h2 class="display-4 fw-bold gradient-text mb-4">Let's Collaborate</h2>
                                                                    <p class="text-dark fs-6 lh-base para-collab">Please fill out this form to share your project details with us. It covers creative goals, technical specs, and delivery requirements. The more info you provide, the smoother and faster our post-production process will be.</p>
                                                                </div>

                                                                <!-- Right Section - Form -->
                                                                

                                                                <div class="right-section bg-white p-5">
                                                                    <div class="place-your-order-form">
                                                                         <input type="hidden" name="buy_package_name" id="place-order-pkg-name" value="">
 <div class="buy-now-messages form-message" style="display: none;"></div>
 <div id="place-order-pkg-badge" style="display: none;"></div>
                                                                        <div class="row g-3 mb-3 pop-up-form">
                                                                            <div class="col-md-6 mb-4">
                                                                                <label class="form-label fw-medium text-black">Full Name<span class="text-danger-asterisk">*</span></label>
                                                                                <input type="text" name="buy_full_name" class="form-control rounded-3" placeholder="Your full name">
                                                                                <span class="spn-buy-name text-danger ms-2"></span>
                                                                            </div>
                                                                            <div class="col-md-6 mb-4">
                                                                                <label class="form-label fw-medium text-black">Email Address<span class="text-danger-asterisk">*</span></label>
                                                                                <input type="text" name="buy_email" class="form-control rounded-3" placeholder="Your email address">
                                                                                <span class="spn-buy-email text-danger ms-2"></span>
                                                                            </div>
                                                                            <div class="col-md-6 mb-4">
                                                                                <label class="form-label fw-medium text-black">Contact No.<span class="text-danger-asterisk">*</span></label>
                                                                                <input type="text" name="buy_phone" class="form-control rounded-3" placeholder="Your mobile No">
                                                                                <span class="spn-buy-phone text-danger ms-2"></span>
                                                                            </div>
                                                                            <div class="col-md-6 mb-4">
                                                                                <label class="form-label fw-medium text-black">Company / Organization Name</label>
                                                                                <input type="text" name="buy_company" class="form-control rounded-3" placeholder="Your company or organization">

                                                                                <%-- <label class="form-label fw-medium text-black">Company / Organization Name<span class="text-danger-asterisk">*</span></label>
                                                                                <input type="text" name="buy_company" class="form-control rounded-3" placeholder="Your company or organization">
                                                                                <span class="spn-buy-company text-danger ms-2"></span>--%>
                                                                            </div>
                                                                        </div>

                                                                        <div class="mb-4">
                                                                            <label class="form-label fw-medium text-black">Project Title</label>
                                                                            <input type="text" name="buy_project_title" class="form-control rounded-3" placeholder="Enter project title">


                                                                            <!-- Project Title -->
                                                                            <%-- <label class="form-label fw-medium text-black">Project Title<span class="text-danger-asterisk">*</span></label>
                                                                            <input type="text" name="buy_project_title" class="form-control rounded-3" placeholder="Enter project title">
                                                                            <span class="spn-buy-title text-danger ms-2"></span>--%>
                                                                        </div>

                                                                        <div class="mb-4">
                                                                            <label class="form-label fw-medium text-black">Brief Description of the Project</label>
                                                                            <textarea name="buy_description" class="form-control rounded-3" rows="4" placeholder="Describe your project briefly"></textarea>

                                                                            <!-- Description -->
                                                                            <%-- <label class="form-label fw-medium text-black">Brief Description of the Project<span class="text-danger-asterisk">*</span></label>
                                                                            <textarea name="buy_description" class="form-control rounded-3" rows="4" placeholder="Describe your project briefly"></textarea>
                                                                            <span class="spn-buy-desc text-danger ms-2"></span>--%>
                                                                        </div>

                                                                        <div class="mb-4">
                                                                            <label class="form-label fw-medium mb-3 text-black">What kind of post-production services do you need?<span class="text-danger-asterisk">*</span></label>
                                                                            <div class="row">
                                                                                <div class="col-md-6">
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services" value="Video Editing" id="videoEditing">
                                                                                        <label class="form-check-label ms-2 text-black" for="videoEditing">Video Editing</label>
                                                                                    </div>
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services" value="Translation" id="translation">
                                                                                        <label class="form-check-label ms-2 text-black" for="translation">Translation</label>
                                                                                    </div>
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services" value="Color Grading" id="colorGrading">
                                                                                        <label class="form-check-label ms-2 text-black" for="colorGrading">Color Grading</label>
                                                                                    </div>
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services" value="Motion Graphics" id="motionGraphics">
                                                                                        <label class="form-check-label ms-2 text-black" for="motionGraphics">Motion Graphics</label>
                                                                                    </div>
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services" value="VFX" id="vfx">
                                                                                        <label class="form-check-label ms-2 text-black" for="vfx">VFX</label>
                                                                                    </div>
                                                                                </div>
                                                                                <div class="col-md-6">
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services" value="Sound Design / Mixing" id="soundDesign">
                                                                                        <label class="form-check-label ms-2 text-black" for="soundDesign">Sound Design / Mixing</label>
                                                                                    </div>
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services" value="Subtitling / Captions" id="subtitling">
                                                                                        <label class="form-check-label ms-2 text-black" for="subtitling">Subtitling / Captions</label>
                                                                                    </div>
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services" value="Dubbing" id="dubbing">
                                                                                        <label class="form-check-label ms-2 text-black" for="dubbing">Dubbing<span class="text-danger-asterisk">*</span></label>
                                                                                    </div>
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services" value="Others" id="othersCheck">
                                                                                        <label class="form-check-label ms-2 text-black" for="othersCheck">Others (please specify)</label>
                                                                                    </div>
                                                                                </div>

                                                                            </div>

                                                                            <!-- Services checkboxes — add this span after the closing </div> of the row -->
                                                                            <%--  <span class="spn-buy-services text-danger ms-2"></span>--%>


                                                                            <!-- Upload Section -->
                                                                            <div class="upload-wrapper mt-4">
                                                                                <!-- Script Upload -->
                                                                                <div class="upload-box mb-4">
                                                                                    <div class="upload-head">
                                                                                        <div class="upload-icon"><i class="fas fa-cloud-upload-alt"></i></div>
                                                                                        <div>
                                                                                            <h5>Script / Storyboard / Footage Upload<span class="text-danger-asterisk">*</span></h5>
                                                                                            <p>Seamlessly submit your files in one bucket.</p>
                                                                                        </div>
                                                                                    </div>
                                                                                    <label class="upload-area">
                                                                                        <input type="file" name="buy_script_files" multiple hidden>
                                                                                        <div class="upload-content">
                                                                                            <i class="fas fa-cloud-upload-alt"></i>
                                                                                            <h6>Drag & drop files here or <span>click to upload or paste your drive link</span></h6>
                                                                                            <p>Supports: MP4, MOV, AVI, PDF, DOC, PPT, JPG, PNG (Max 5GB)</p>
                                                                                        </div>
                                                                                        <div class="upload-side-icon"><i class="fas fa-folder-open"></i></div>
                                                                                    </label>
                                                                                    <div class="mt-3">
                                                                                        <input type="url" name="buy_drive_link" class="form-control rounded-3" placeholder="Paste your link here">

                                                                                        <!-- Script upload box — add this span after the drive link input -->
                                                                                        <%-- <input type="url" name="buy_drive_link" class="form-control rounded-3" placeholder="Paste your link here">
                                                                                        <span class="spn-buy-upload text-danger ms-2"></span>--%>
                                                                                    </div>
                                                                                </div>

                                                                                <!-- Reference Upload -->
                                                                                <div class="upload-box">
                                                                                    <div class="upload-head">
                                                                                        <div class="upload-icon"><i class="fas fa-link"></i></div>
                                                                                        <div>
                                                                                            <h5>Reference Films & Mock Edit Attachments<span class="text-danger-asterisk">*</span></h5>
                                                                                            <p>Share references to align on vision before we begin.</p>
                                                                                        </div>
                                                                                    </div>
                                                                                    <label class="upload-area">
                                                                                        <input type="file" name="buy_ref_files" multiple hidden>
                                                                                        <div class="upload-content">
                                                                                            <i class="fas fa-cloud-upload-alt"></i>
                                                                                            <h6>Drag & drop files or <span>Click to Upload</span></h6>
                                                                                            <p>Supports: Video files, Links (YouTube, Vimeo, Drive, etc.)</p>
                                                                                        </div>
                                                                                        <div class="upload-side-icon d-flex gap-2">
                                                                                            <i class="fas fa-film"></i>
                                                                                            <i class="fas fa-link"></i>
                                                                                        </div>
                                                                                    </label>
                                                                                    <div class="mt-3">
                                                                                        <input type="url" name="buy_ref_link" class="form-control rounded-3" placeholder="Paste your link here">
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                            <!-- Upload Section End -->

                                                                            <div class="mb-4 mt-4">
                                                                                <label class="form-label fw-medium text-black">Others</label>
                                                                                <input type="text" name="buy_others" class="form-control rounded-3" placeholder="Please specify if others">
                                                                            </div>
                                                                        </div>

                                                                        <div class="d-flex justify-content-start mt-4">
                                                                            <button type="button" class="buy-now-submit-btn butn butn-md butn-bord butn-rounded butn-black btn-border-hover">
                                                                                Place Your Order<span class="arrow-icon">↗</span>
                                                                            </button>
                                                                        </div>

                                                                    </div>
                                                                    <!-- /.place-your-order-form -->
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>


                                                <%--   First Form ENDED--%>



                                                <div class="modal fade" id="subtitling-order" tabindex="-1"
                                                    aria-labelledby="subtitlingOrderLabel" aria-hidden="true">
                                                    <div
                                                        class="modal-dialog modal-dialog-centered modal-xl-custom mt-50">
                                                        <div class="modal-content border-0 rounded-4 shadow">

                                                            <!-- Close Button -->
                                                            <button type="button" class="btn-close btn-close-custom"
                                                                data-bs-dismiss="modal" aria-label="Close">
                                                            </button>

                                                            <div class="modal-body p-0 modal-body-flex">

                                                                <!-- Left Section -->
                                                                <div
                                                                    class="left-section p-5 d-flex flex-column justify-content-start">
                                                                    <h2
                                                                        class="display-4 fw-bold gradient-text mb-4">Let's Collaborate
                                                                    </h2>

                                                                    <p class="text-dark fs-6 lh-base para-collab">
                                                                        Please fill out this form to share your
                                                        translation,
                                                        subtitling, captions, and localization
                                                        requirements.
                                                        The more information you provide, the faster
                                                        we can
                                                        deliver high-quality multilingual content.
                                                                    </p>
                                                                </div>

                                                                <!-- Right Section - Form -->










                                                                <div class="right-section bg-white p-5">
                                                                    <div class="place-your-order-forma">
                                                                        <!-- ← remove the "1" -->

                                                                        <!-- These 3 MUST be inside the form -->
                                                                        <div class="buy-now-messages form-message"></div>
                                                                        <input type="hidden" name="buy_package_name" id="buy-package-name-main" value="">
                                                                        <div id="buy-package-badge-main" style="display: none;"></div>

                                                                        <div class="row g-3 mb-3 pop-up-form">
                                                                            <div class="col-md-6 mb-4">
                                                                                <label class="form-label fw-medium text-black">
                                                                                    Full Name
                                                                                    <span class="text-danger-asterisk">*</span></label>
                                                                                <input type="text" name="buy_full_name" class="form-control rounded-3"
                                                                                    placeholder="Your full name" required>
                                                                            </div>
                                                                            <div class="col-md-6 mb-4">
                                                                                <label class="form-label fw-medium text-black">
                                                                                    Email Address
                                                                                    <span class="text-danger-asterisk">*</span></label>
                                                                                <input type="email" name="buy_email" class="form-control rounded-3"
                                                                                    placeholder="Your email address" required>
                                                                            </div>
                                                                            <div class="col-md-6 mb-4">
                                                                                <label class="form-label fw-medium text-black">
                                                                                    Contact No.
                                                                                    <span class="text-danger-asterisk">*</span></label>
                                                                                <input type="tel" name="buy_phone" class="form-control rounded-3"
                                                                                    placeholder="Your mobile No"
                                                                                    inputmode="numeric" maxlength="15"
                                                                                    onkeypress="return /[0-9+]/.test(event.key)" required>
                                                                            </div>
                                                                            <div class="col-md-6 mb-4">
                                                                                <label class="form-label fw-medium text-black">Company / Organization Name</label>
                                                                                <input type="text" name="buy_company" class="form-control rounded-3"
                                                                                    placeholder="Your company or organization">
                                                                            </div>
                                                                        </div>

                                                                        <div class="mb-4">
                                                                            <label class="form-label fw-medium text-black">Project Title</label>
                                                                            <input type="text" name="buy_project_title" class="form-control rounded-3"
                                                                                placeholder="Enter project title">
                                                                        </div>

                                                                        <div class="mb-4">
                                                                            <label class="form-label fw-medium text-black">Brief Description of the Project</label>
                                                                            <textarea name="buy_description" class="form-control rounded-3" rows="4"
                                                                                placeholder="Describe your project briefly"></textarea>
                                                                        </div>

                                                                        <div class="mb-4">
                                                                            <label class="form-label fw-medium mb-3 text-black">What kind of post-production services do you need?</label>
                                                                            <div class="row">
                                                                                <div class="col-md-6">
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services"
                                                                                            value="Video Editing" id="chk_ve">
                                                                                        <label class="form-check-label ms-2 text-black" for="chk_ve">Video Editing</label>
                                                                                    </div>
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services"
                                                                                            value="Translation" id="chk_tr">
                                                                                        <label class="form-check-label ms-2 text-black" for="chk_tr">Translation</label>
                                                                                    </div>
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services"
                                                                                            value="Color Grading" id="chk_cg">
                                                                                        <label class="form-check-label ms-2 text-black" for="chk_cg">Color Grading</label>
                                                                                    </div>
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services"
                                                                                            value="Motion Graphics" id="chk_mg">
                                                                                        <label class="form-check-label ms-2 text-black" for="chk_mg">Motion Graphics</label>
                                                                                    </div>
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services"
                                                                                            value="VFX" id="chk_vfx">
                                                                                        <label class="form-check-label ms-2 text-black" for="chk_vfx">VFX</label>
                                                                                    </div>
                                                                                </div>
                                                                                <div class="col-md-6">
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services"
                                                                                            value="Sound Design / Mixing" id="chk_sd">
                                                                                        <label class="form-check-label ms-2 text-black" for="chk_sd">Sound Design / Mixing</label>
                                                                                    </div>
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services"
                                                                                            value="Subtitling / Captions" id="chk_sub">
                                                                                        <label class="form-check-label ms-2 text-black" for="chk_sub">Subtitling / Captions</label>
                                                                                    </div>
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services"
                                                                                            value="Dubbing" id="chk_dub">
                                                                                        <label class="form-check-label ms-2 text-black" for="chk_dub">Dubbing</label>
                                                                                    </div>
                                                                                    <div class="form-check mb-3">
                                                                                        <input class="form-check-input" type="checkbox" name="buy_services"
                                                                                            value="Others" id="chk_oth">
                                                                                        <label class="form-check-label ms-2 text-black" for="chk_oth">Others (please specify)</label>
                                                                                    </div>
                                                                                </div>
                                                                            </div>

                                                                            <!-- Upload sections stay the same -->
                                                                                            <div class="upload-wrapper mt-4">
                    <!-- Script Upload -->
                    <div class="upload-box mb-4">
                        <div class="upload-head">
                            <div class="upload-icon"><i class="fas fa-cloud-upload-alt"></i></div>
                            <div>
                                <h5>Script / Storyboard / Footage Upload<span class="text-danger-asterisk">*</span></h5>
                                <p>Seamlessly submit your files in one bucket.</p>
                            </div>
                        </div>
                        <label class="upload-area">
                            <input type="file" name="buy_script_files" multiple hidden>
                            <div class="upload-content">
                                <i class="fas fa-cloud-upload-alt"></i>
                                <h6>Drag & drop files here or <span>click to upload or paste your drive link</span></h6>
                                <p>Supports: MP4, MOV, AVI, PDF, DOC, PPT, JPG, PNG (Max 5GB)</p>
                            </div>
                            <div class="upload-side-icon"><i class="fas fa-folder-open"></i></div>
                        </label>
                        <div class="mt-3">
                            <input type="url" name="buy_drive_link" class="form-control rounded-3" placeholder="Paste your link here">

                            <!-- Script upload box — add this span after the drive link input -->
                            <%-- <input type="url" name="buy_drive_link" class="form-control rounded-3" placeholder="Paste your link here">
                            <span class="spn-buy-upload text-danger ms-2"></span>--%>
                        </div>
                    </div>

                    <!-- Reference Upload -->
                    <div class="upload-box">
                        <div class="upload-head">
                            <div class="upload-icon"><i class="fas fa-link"></i></div>
                            <div>
                                <h5>Reference Films & Mock Edit Attachments<span class="text-danger-asterisk">*</span></h5>
                                <p>Share references to align on vision before we begin.</p>
                            </div>
                        </div>
                        <label class="upload-area">
                            <input type="file" name="buy_ref_files" multiple hidden>
                            <div class="upload-content">
                                <i class="fas fa-cloud-upload-alt"></i>
                                <h6>Drag & drop files or <span>Click to Upload</span></h6>
                                <p>Supports: Video files, Links (YouTube, Vimeo, Drive, etc.)</p>
                            </div>
                            <div class="upload-side-icon d-flex gap-2">
                                <i class="fas fa-film"></i>
                                <i class="fas fa-link"></i>
                            </div>
                        </label>
                        <div class="mt-3">
                            <input type="url" name="buy_ref_link" class="form-control rounded-3" placeholder="Paste your link here">
                        </div>
                    </div>
                </div>

                                                                            <div class="mb-4 mt-3">
                                                                                <label class="form-label fw-medium text-black">Others</label>
                                                                                <input type="text" name="buy_others" class="form-control rounded-3"
                                                                                    placeholder="Please specify if others">
                                                                            </div>
                                                                        </div>

                                                                        <div class="d-flex justify-content-start mt-4">
                                                                            <button type="button"
                                                                                class="buy-now-submit-btn butn butn-md butn-bord butn-rounded butn-black btn-border-hover">
                                                                                Place Your Order <span class="arrow-icon">↗</span>
                                                                            </button>
                                                                        </div>

                                                                    </div>
                                                                </div>
                                                                <!-- Right Section - Form end -->


                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>



                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </section>
                            <!-- ==================== End services ==================== -->


                            <section class="get-in-touch dark   section-padding mt-remove-70">
                                <div class="container">
                                    <div class="row">
                                        <div class="col-12">
                                            <div class="git-box git-box1 dark">
                                                <div class="cta-wrap-content">
                                                    <h2>
                                                        <!-- Didn’t found anything?
    <span class="sub-color">We have Custom Solutions</span> -->
                                                        Custom Solutions for <span class="italic-text">Unique Needs </span>
                                                    </h2>

                                                    <p>
                                                        <span class="text-white inline">Your project is one of a kind and we adapt.
                                                Need a
                                                documentary edit, a performance driven ad, or an experimental format?
                                                We’ll
                                                create a tailor made post production plan that meets your objectives,
                                                speaks to
                                                your audience, and fits your platform.</span>
                                                    </p>

                                                </div>
                                                <div class="git-wrap">
                                                    <a href="#contact-us" class="butn butn-rounded btn-white">Book a Call
                                            <span class="icon ml-10 invert">
                                                <img src="assets/images/arrow-top-right.svg" alt="" />
                                            </span>
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </section>

                            <section class="team-cst section-padding bg-white" id="our-work">
                                <div class="container">
                                    <div class="sec-head pb-30">
                                        <div class="d-flex align-items-center justify-content-between flex-wrap">
                                            <h2 class="fz-46  ls2 title-font mb-3 mb-md-0 text-black our-work1">Our <span
                                                class="italic-text">Work </span></h2>

                                            <!-- Bootstrap Nav Pills -->
                                            <!--<ul class="nav nav-pills" id="workTabs" role="tablist">
                                    <li class="nav-item" role="presentation">
                                        <button class="nav-link active custom-button" id="reels-tab" data-bs-toggle="pill" data-bs-target="#reels" type="button" role="tab" aria-controls="reels" aria-selected="true">
                                            Reels & Vlogs
                                        </button>
                                    </li>
                                    <li class="nav-item" role="presentation">
                                        <button class="nav-link" id="advanced-tab" data-bs-toggle="pill" data-bs-target="#advanced" type="button" role="tab" aria-controls="advanced" aria-selected="false">
                                            Advanced Video Editing
                                        </button>
                                    </li>
                                    <li class="nav-item" role="presentation">
                                        <button class="nav-link" id="podcast-tab" data-bs-toggle="pill" data-bs-target="#podcast" type="button" role="tab" aria-controls="podcast" aria-selected="false">
                                            Podcast
                                        </button>
                                    </li>
                                    <li class="nav-item" role="presentation">
                                        <button class="nav-link" id="digital-tab" data-bs-toggle="pill" data-bs-target="#digital" type="button" role="tab" aria-controls="digital" aria-selected="false">
                                            Digital Ads
                                        </button>
                                    </li>
                                </ul>-->
                                            <!-- <div class="nav-buttons ">
                                    <div class="swiper-button-prev  work-next  d-desktop-remove"></div>
                                    <div class="swiper-button-next  work-prev d-desktop-remove"></div>
                                </div> -->
                                        </div>
                                    </div>
                                </div>

                                <!-- Tab Content -->
                                <div class="tab-content" id="workTabContent">

                                    <!-- Reels & Vlogs Tab -->
                                    <div class="tab-pane fade show active" id="reels" role="tabpanel" aria-labelledby="reels-tab">




                                        <div class="our-work-slider  portfolio-carousel  ">
                                            <div class="swiper Reelsswiper work-slider-reels">
                                                <div class="swiper-wrapper">
                                                    <!-- Slide 1 -->
                                                    <div class="swiper-slide video-border">
                                                        <div class="our-work-card">
                                                            <div class="video-wrapper">
                                                                <!-- <video autoplay muted loop playsinline class="w-100 rounded-4 shadow-lg video-radius">
                                                        <source src="assets/images/video/1.mp4" type="video/mp4">
                                                        Your browser does not support the video tag.
                                                    </video> -->
                                                                <img src="assets/images/our-works/reels/Editto-thum-1.png"
                                                                    alt="https://youtu.be/t4jbxY48gAY?si=gR13kOTdRfCrUXt6">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtu.be/t4jbxY48gAY?si=gR13kOTdRfCrUXt6"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <!-- Slide 2 -->
                                                    <div class="swiper-slide video-border">
                                                        <div class="our-work-card">
                                                            <div class="video-wrapper">
                                                                <!-- <video autoplay muted loop playsinline class="w-100 rounded-4 shadow-lg video-radius">
                                                        <source src="assets/images/video/2.mp4" type="video/mp4">
                                                        Your browser does not support the video tag.
                                                    </video> -->
                                                                <img src="assets/images/our-works/reels/Editto-thum-2.png"
                                                                    alt="https://youtu.be/bLPmYyXLCT0?si=BDTVdiLXmrZSMTeA">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtu.be/bLPmYyXLCT0?si=BDTVdiLXmrZSMTeA"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <!-- Slide 3 -->
                                                    <div class="swiper-slide video-border">
                                                        <div class="our-work-card">
                                                            <div class="video-wrapper">
                                                                <!-- <video autoplay muted loop playsinline class="w-100 rounded-4 shadow-lg video-radius">
                                                        <source src="assets/images/video/3.mp4" type="video/mp4">
                                                        Your browser does not support the video tag.
                                                    </video> -->
                                                                <img src="assets/images/our-works/reels/Editto-thum-3.png"
                                                                    alt="IRTH reel 1">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtube.com/shorts/opDEBTnfqws?si=4_dXW1BPglXzWET6"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <!-- Slide 4 -->
                                                    <div class="swiper-slide video-border">
                                                        <div class="our-work-card">
                                                            <div class="video-wrapper">
                                                                <!-- <video autoplay muted loop playsinline class="w-100 rounded-4 shadow-lg video-radius">
                                                        <source src="assets/images/video/4.mp4" type="video/mp4">
                                                        Your browser does not support the video tag.
                                                    </video> -->
                                                                <img src="assets/images/our-works/reels/Editto-thum-4.png"
                                                                    alt="Rakul preet - Arambham 2">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtube.com/shorts/1l_QA4kASBY?si=_UsnOJQWP6ABZ2t3 "
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>

                                                                </div>

                                                            </div>
                                                        </div>
                                                    </div>
                                                    <!-- Slide 5 -->
                                                    <div class="swiper-slide video-border">
                                                        <div class="our-work-card">
                                                            <div class="video-wrapper">
                                                                <!-- <video autoplay muted loop playsinline class="w-100 rounded-4 shadow-lg video-radius">
                                                        <source src="assets/images/video/4.mp4" type="video/mp4">
                                                        Your browser does not support the video tag.
                                                    </video> -->
                                                                <img src="assets/images/our-works/reels/Editto-thum-5.png"
                                                                    alt="IRTH reel 2">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtube.com/shorts/wkdbiIcQAbw?si=YS-f4F8vM2-5iq9v"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>

                                                                </div>

                                                            </div>
                                                        </div>
                                                    </div>
                                                    <!-- slide 6 -->
                                                    <div class="swiper-slide video-border">
                                                        <div class="our-work-card">
                                                            <div class="video-wrapper">
                                                                <!-- <video autoplay muted loop playsinline class="w-100 rounded-4 shadow-lg video-radius">
                                                        <source src="assets/images/video/4.mp4" type="video/mp4">
                                                        Your browser does not support the video tag.
                                                    </video> -->
                                                                <img src="assets/images/our-works/reels/Editto-thum-6.png"
                                                                    alt="EatFit Mayank Agarwal 1">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtube.com/shorts/KMZ3RfwoYKQ?si=9sTEADwato5vBHzu"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>

                                                                </div>

                                                            </div>
                                                        </div>
                                                    </div>
                                                    <!-- slide 7  -->
                                                    <div class="swiper-slide video-border">
                                                        <div class="our-work-card">
                                                            <div class="video-wrapper">
                                                                <!-- <video autoplay muted loop playsinline class="w-100 rounded-4 shadow-lg video-radius">
                                                        <source src="assets/images/video/4.mp4" type="video/mp4">
                                                        Your browser does not support the video tag.
                                                    </video> -->
                                                                <img src="assets/images/our-works/reels/Editto-thum-7.png"
                                                                    alt="TravelMart ">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtube.com/shorts/MeIL1EyhSxA?si=8-1zhhJBLofsOLfD"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>

                                                                </div>

                                                            </div>
                                                        </div>
                                                    </div>
                                                    <!-- slide -8 -->
                                                    <div class="swiper-slide video-border">
                                                        <div class="our-work-card">
                                                            <div class="video-wrapper">
                                                                <!-- <video autoplay muted loop playsinline class="w-100 rounded-4 shadow-lg video-radius">
                                                        <source src="assets/images/video/4.mp4" type="video/mp4">
                                                        Your browser does not support the video tag.
                                                    </video> -->
                                                                <img src="assets/images/our-works/reels/Editto-thum-8.png"
                                                                    alt="Absolute Reel ">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtube.com/shorts/mu4NOXRPNOE?si=Yz1hHZHIwmZ-SZMd"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>

                                                                </div>

                                                            </div>
                                                        </div>
                                                    </div>
                                                    <!-- slide -9 -->
                                                    <div class="swiper-slide video-border">
                                                        <div class="our-work-card">
                                                            <div class="video-wrapper">
                                                                <!-- <video autoplay muted loop playsinline class="w-100 rounded-4 shadow-lg video-radius">
                                                        <source src="assets/images/video/4.mp4" type="video/mp4">
                                                        Your browser does not support the video tag.
                                                    </video> -->
                                                                <img src="assets/images/our-works/reels/Editto-thum-9.png"
                                                                    alt="Mia by Tanishq ">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtube.com/shorts/AjIL71159x8?si=CU42Obf98J_x9-D2"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>

                                                                </div>

                                                            </div>
                                                        </div>
                                                    </div>
                                                    <!-- slide -10 -->
                                                    <div class="swiper-slide video-border">
                                                        <div class="our-work-card">
                                                            <div class="video-wrapper">
                                                                <!-- <video autoplay muted loop playsinline class="w-100 rounded-4 shadow-lg video-radius">
                                                        <source src="assets/images/video/4.mp4" type="video/mp4">
                                                        Your browser does not support the video tag.
                                                    </video> -->
                                                                <img src="assets/images/our-works/reels/Editto-thum-10.png"
                                                                    alt="POCO Hardik ">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtube.com/shorts/b5rk3BY5VDU?si=2FWfuBorFTEj4Q5T"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>

                                                                </div>

                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="swiper-button-prev  work-next d-none-mobile"></div>
                                                <div class="swiper-button-next  work-prev d-none-mobile"></div>
                                            </div>
                                        </div>

                                        <div class="compact-reels">

                                            <div class="our-work-slider">
                                                <div class="swiper Reelsswiper work-slider-reels">
                                                    <div class="swiper-wrapper">
                                                        <div class="swiper-slide">
                                                            <div class="our-work-card">
                                                                <img src="assets/images/our-works/podcast/podcast-1.png"
                                                                    alt="Bombay sweets ">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtu.be/EaAPVgSHrZg?si=QvZnjD-8X6BVeO0t"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>

                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="swiper-slide">
                                                            <div class="our-work-card">
                                                                <img src="assets/images/our-works/podcast/podcast-2.png"
                                                                    alt="California burrito">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtu.be/NYZQnFwbuWY?si=BXMx1sZGTHoYB5Yb"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>

                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="swiper-slide">
                                                            <div class="our-work-card">
                                                                <img src="assets/images/our-works/podcast/podcast-3.png"
                                                                    alt="Arambam - Rakul Preet">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtu.be/zMS2JOgRVRo?si=RjtbHsApuIoPUodH"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>

                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="swiper-slide">
                                                            <div class="our-work-card">
                                                                <img src="assets/images/our-works/podcast/podcast-4.png"
                                                                    alt="Knight Frank">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtu.be/ObMl_3PSGTQ?si=WwcElg2y7dr9mlod"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>

                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="swiper-slide">
                                                            <div class="our-work-card">
                                                                <img src="assets/images/our-works/podcast/podcast-5.png"
                                                                    alt="Koriken ">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtu.be/O5sZlRz2FQo?si=dcFwo6vD3-7eExY3"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>

                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="swiper-slide">
                                                            <div class="our-work-card">
                                                                <img src="assets/images/our-works/podcast/podcast-6.png"
                                                                    alt="Mayank Agarwal">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtu.be/STjyWizZb2I?si=sJuOe7TksqjXXUYi"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>

                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="swiper-slide">
                                                            <div class="our-work-card">
                                                                <img src="assets/images/our-works/podcast/podcast-7.png"
                                                                    alt="Koshys Podcast">
                                                                <div class="play-button-overlay">
                                                                    <a class="video-play-btn"
                                                                        href="https://youtu.be/gvQKgmjPNxo?si=Qzp0rjEA8Qo9ieQz"
                                                                        target="_blank">
                                                                        <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                            <circle cx="30" cy="30" r="28" stroke="white"
                                                                                stroke-width="2" />
                                                                            <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                        </svg>
                                                                    </a>

                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                    </div>

                                    <!-- Advanced Video Editing Tab -->
                                    <div class="tab-pane fade" id="advanced" role="tabpanel" aria-labelledby="advanced-tab">



                                        <div class="our-work-slider">
                                            <div class="swiper work-slider-advanced">
                                                <div class="swiper-wrapper">

                                                    <!-- Slide 1 -->
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card position-relative">
                                                            <video autoplay muted loop playsinline
                                                                class="w-100 rounded-4 shadow-lg video-radius">
                                                                <source src="assets/images/video/1.mp4" type="video/mp4">
                                                                Your browser does not support the video tag.
                                                            </video>

                                                            <div class="play-button-overlay">
                                                                <a href="https://www.youtube.com/shorts/EiwcsogwS9M"
                                                                    class="video-play-btn">
                                                                    <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                        <circle cx="30" cy="30" r="28" stroke="white"
                                                                            stroke-width="2" />
                                                                        <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                    </svg>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- Slide 2 -->
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card position-relative">
                                                            <video autoplay muted loop playsinline
                                                                class="w-100 rounded-4 shadow-lg video-radius">
                                                                <source src="assets/images/video/2.mp4" type="video/mp4">
                                                                Your browser does not support the video tag.
                                                            </video>

                                                            <div class="play-button-overlay">
                                                                <a href="https://www.youtube.com/shorts/PDETDr-91Jo"
                                                                    class="video-play-btn">
                                                                    <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                        <circle cx="30" cy="30" r="28" stroke="white"
                                                                            stroke-width="2" />
                                                                        <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                    </svg>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- Slide 3 -->
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card position-relative">
                                                            <video autoplay muted loop playsinline
                                                                class="w-100 rounded-4 shadow-lg video-radius">
                                                                <source src="assets/images/video/3.mp4" type="video/mp4">
                                                                Your browser does not support the video tag.
                                                            </video>

                                                            <div class="play-button-overlay">
                                                                <a href="https://www.youtube.com/shorts/OJxuSpvfayI"
                                                                    class="video-play-btn">
                                                                    <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                        <circle cx="30" cy="30" r="28" stroke="white"
                                                                            stroke-width="2" />
                                                                        <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                    </svg>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- Slide 4 -->
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card position-relative">
                                                            <video autoplay muted loop playsinline
                                                                class="w-100 rounded-4 shadow-lg video-radius">
                                                                <source src="assets/images/video/4.mp4" type="video/mp4">
                                                                Your browser does not support the video tag.
                                                            </video>

                                                            <div class="play-button-overlay">
                                                                <a href="https://www.youtube.com/shorts/sOxloXyOAKA"
                                                                    class="video-play-btn">
                                                                    <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                        <circle cx="30" cy="30" r="28" stroke="white"
                                                                            stroke-width="2" />
                                                                        <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                    </svg>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>

                                                </div>
                                            </div>
                                        </div>



                                        <div class="our-work-slider">
                                            <div class="swiper work-slider-advanced">
                                                <div class="swiper-wrapper">
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card">
                                                            <img src="assets/images/portfolio-1.png" alt="">
                                                            <div class="play-button">
                                                                <a href="https://youtu.be/AzwC6umvd1s" class="vid"><i
                                                                    class="fas fa-play"></i></a>
                                                            </div>
                                                        </div>

                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card">
                                                            <img src="assets/images/portfolio-2.png" alt="">
                                                            <div class="play-button">
                                                                <a href="https://youtu.be/AzwC6umvd1s" class="vid"><i
                                                                    class="fas fa-play"></i></a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card">
                                                            <img src="assets/images/portfolio-3.png" alt="">
                                                            <div class="play-button">
                                                                <a href="https://youtu.be/AzwC6umvd1s" class="vid"><i
                                                                    class="fas fa-play"></i></a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card">
                                                            <img src="assets/images/portfolio-4.png" alt="">
                                                            <div class="play-button">
                                                                <a href="https://youtu.be/AzwC6umvd1s" class="vid"><i
                                                                    class="fas fa-play"></i></a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <!--<div class="swiper-pagination"></div>-->
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Podcast Tab -->
                                    <div class="tab-pane fade" id="podcast" role="tabpanel" aria-labelledby="podcast-tab">
                                        <div class="our-work-slider">
                                            <div class="swiper work-slider-podcast">
                                                <div class="swiper-wrapper">
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card video-border ">
                                                            <video autoplay muted loop playsinline
                                                                class="w-100 rounded-4 shadow-lg  video-radius">
                                                                <source src="assets/images/video/1.mp4" type="video/mp4">
                                                                Your browser does not support the video tag.
                                                            </video>

                                                            <div class="play-button-overlay">
                                                                <a class="video-play-btn"
                                                                    href="https://www.youtube.com/shorts/sOxloXyOAKA">
                                                                    <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                        <circle cx="30" cy="30" r="28" stroke="white"
                                                                            stroke-width="2" />
                                                                        <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                    </svg>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card video-border ">
                                                            <video autoplay muted loop playsinline
                                                                class="w-100 rounded-4 shadow-lg video-radius">
                                                                <source src="assets/images/video/2.mp4" type="video/mp4">
                                                                Your browser does not support the video tag.
                                                            </video>

                                                            <div class="play-button-overlay">
                                                                <a class="video-play-btn"
                                                                    href="https://www.youtube.com/shorts/RMbTtwlGtJg">
                                                                    <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                        <circle cx="30" cy="30" r="28" stroke="white"
                                                                            stroke-width="2" />
                                                                        <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                    </svg>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card video-border ">
                                                            <video autoplay muted loop playsinline
                                                                class="w-100 rounded-4 shadow-lg  video-radius">
                                                                <source src="assets/images/video/3.mp4" type="video/mp4">
                                                                Your browser does not support the video tag.
                                                            </video>
                                                            <div class="play-button-overlay">
                                                                <a class="video-play-btn"
                                                                    href="https://www.youtube.com/shorts/xTORGBCdC4s">
                                                                    <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                        <circle cx="30" cy="30" r="28" stroke="white"
                                                                            stroke-width="2" />
                                                                        <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                    </svg>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card video-border ">
                                                            <video autoplay muted loop playsinline
                                                                class="w-100 rounded-4 shadow-lg video-radius">
                                                                <source src="assets/images/video/4.mp4" type="video/mp4">
                                                                Your browser does not support the video tag.
                                                            </video>

                                                            <div class="play-button-overlay">
                                                                <a class="video-play-btn"
                                                                    href="https://www.youtube.com/shorts/pbhsuYSNSok">
                                                                    <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                        <circle cx="30" cy="30" r="28" stroke="white"
                                                                            stroke-width="2" />
                                                                        <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                    </svg>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <!--<div class="swiper-pagination"></div>-->
                                            </div>
                                        </div>



                                        <div class="our-work-slider">
                                            <div class="swiper work-slider-podcast">
                                                <div class="swiper-wrapper">
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card">
                                                            <img src="assets/images/portfolio-1.png" alt="">
                                                            <div class="play-button">
                                                                <a href="https://www.youtube.com/shorts/7aKsPwH1iss" class="vid"><i
                                                                    class="fas fa-play"></i></a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card">
                                                            <img src="assets/images/portfolio-2.png" alt="">
                                                            <div class="play-button">
                                                                <a href="https://www.youtube.com/shorts/7aKsPwH1iss" class="vid"><i
                                                                    class="fas fa-play"></i></a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card">
                                                            <img src="assets/images/portfolio-3.png" alt="">
                                                            <div class="play-button">
                                                                <a href="https://youtu.be/AzwC6umvd1s" class="vid"><i
                                                                    class="fas fa-play"></i></a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card">
                                                            <img src="assets/images/portfolio-4.png" alt="">
                                                            <div class="play-button">
                                                                <a href="https://youtu.be/AzwC6umvd1s" class="vid"><i
                                                                    class="fas fa-play"></i></a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <!--<div class="swiper-pagination"></div>-->
                                            </div>
                                        </div>

                                    </div>

                                    <!-- Digital Ads Tab -->
                                    <div class="tab-pane fade" id="digital" role="tabpanel" aria-labelledby="digital-tab">
                                        <div class="our-work-slider">
                                            <div class="swiper work-slider-digital">
                                                <div class="swiper-wrapper">
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card video-border ">
                                                            <video autoplay muted loop playsinline
                                                                class="w-100 rounded-4 shadow-lg  video-radius">
                                                                <source src="assets/images/video/1.mp4" type="video/mp4">
                                                                Your browser does not support the video tag.
                                                            </video>

                                                            <div class="play-button-overlay">
                                                                <a class="video-play-btn"
                                                                    href="https://www.youtube.com/shorts/7BGgBvXhXak">
                                                                    <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                        <circle cx="30" cy="30" r="28" stroke="white"
                                                                            stroke-width="2" />
                                                                        <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                    </svg>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card video-border ">
                                                            <video autoplay muted loop playsinline
                                                                class="w-100 rounded-4 shadow-lg  video-radius">
                                                                <source src="assets/images/video/2.mp4" type="video/mp4">
                                                                Your browser does not support the video tag.
                                                            </video>

                                                            <div class="play-button-overlay">
                                                                <a class="video-play-btn"
                                                                    href="https://www.youtube.com/shorts/7BGgBvXhXak">
                                                                    <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                        <circle cx="30" cy="30" r="28" stroke="white"
                                                                            stroke-width="2" />
                                                                        <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                    </svg>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card video-border ">
                                                            <video autoplay muted loop playsinline
                                                                class="w-100 rounded-4 shadow-lg  video-radius">
                                                                <source src="assets/images/video/3.mp4" type="video/mp4">
                                                                Your browser does not support the video tag.
                                                            </video>

                                                            <div class="play-button-overlay">
                                                                <a class="video-play-btn"
                                                                    href="https://www.youtube.com/shorts/IhJBqR5YjCI">
                                                                    <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                        <circle cx="30" cy="30" r="28" stroke="white"
                                                                            stroke-width="2" />
                                                                        <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                    </svg>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card video-border ">
                                                            <video autoplay muted loop playsinline
                                                                class="w-100 rounded-4 shadow-lg  video-radius">
                                                                <source src="assets/images/video/4.mp4" type="video/mp4">
                                                                Your browser does not support the video tag.
                                                            </video>
                                                            <div class="play-button-overlay">
                                                                <a class="video-play-btn"
                                                                    href="https://www.youtube.com/shorts/d5lCk76ueyQ">
                                                                    <svg width="60" height="60" viewBox="0 0 60 60" fill="none">
                                                                        <circle cx="30" cy="30" r="28" stroke="white"
                                                                            stroke-width="2" />
                                                                        <path d="M23 18L23 42L42 30L23 18Z" fill="white" />
                                                                    </svg>
                                                                </a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <!--<div class="swiper-pagination"></div>-->
                                            </div>
                                        </div>


                                        <div class="our-work-slider">
                                            <div class="swiper work-slider-digital">
                                                <div class="swiper-wrapper">
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card">
                                                            <img src="assets/images/portfolio-1.png" alt="">
                                                            <div class="play-button">
                                                                <a href="https://youtu.be/AzwC6umvd1s" class="vid"><i
                                                                    class="fas fa-play"></i></a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card">
                                                            <img src="assets/images/portfolio-2.png" alt="">
                                                            <div class="play-button">
                                                                <a href="https://youtu.be/AzwC6umvd1s" class="vid"><i
                                                                    class="fas fa-play"></i></a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card">
                                                            <img src="assets/images/portfolio-3.png" alt="">
                                                            <div class="play-button">
                                                                <a href="https://youtu.be/AzwC6umvd1s" class="vid"><i
                                                                    class="fas fa-play"></i></a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="swiper-slide">
                                                        <div class="our-work-card">
                                                            <img src="assets/images/portfolio-4.png" alt="">
                                                            <div class="play-button">
                                                                <a href="https://youtu.be/AzwC6umvd1s" class="vid"><i
                                                                    class="fas fa-play"></i></a>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <!--<div class="swiper-pagination"></div>-->
                                            </div>
                                        </div>
                                    </div>

                                </div>
                            </section>

                            <section class="team-cst our-clients bg-white" id="our-work">
                                <div class="container">
                                    <div class="sec-head">
                                        <div class="d-flex align-items-center justify-content-between flex-wrap service-text-title">
                                            <h2 class="fz-46  ls2 title-font mb-3 mb-md-0 text-black clients-sec">Our <span
                                                class="italic-text">Clients </span></h2>

                                        </div>
                                    </div>

                                    <div class="about-us-content mb-50 text-start">
                                        <p class="mb-3 para12">
                                            Our clientele spans startups, established companies, entrepreneurs, and agencies,
                                trusting us to elevate their video productions, podcasts, and advertising campaigns. We
                                deliver polished, engaging content for every platform and audience supporting all
                                visions both big and small.
                                        </p>
                                    </div>


                                    <div class="clients-logos-wrapper">
                                        <div class="clients-logos">
                                            <img src="assets/images/our-clients/1.png" alt="">
                                            <img src="assets/images/our-clients/2.png" alt="">
                                            <img src="assets/images/our-clients/3.png" alt="">
                                            <img src="assets/images/our-clients/4.png" alt="">
                                            <img src="assets/images/our-clients/5.png" alt="">
                                            <img src="assets/images/our-clients/6.png" alt="">
                                            <img src="assets/images/our-clients/7.png" alt="">
                                            <img src="assets/images/our-clients/8.png" alt="">
                                            <img src="assets/images/our-clients/9.png" alt="">
                                            <img src="assets/images/our-clients/10.png" alt="">
                                            <img src="assets/images/our-clients/11.png" alt="">
                                            <img src="assets/images/our-clients/12.png" alt="">
                                            <img src="assets/images/our-clients/13.png" alt="">
                                            <img src="assets/images/our-clients/14.png" alt="">
                                            <img src="assets/images/our-clients/15.png" alt="">
                                            <img src="assets/images/our-clients/16.png" alt="">
                                            <img src="assets/images/our-clients/17.png" alt="">
                                            <img src="assets/images/our-clients/18.png" alt="">
                                            <img src="assets/images/our-clients/19.png" alt="">
                                            <img src="assets/images/our-clients/20.png" alt="">
                                            <img src="assets/images/our-clients/21.png" alt="">
                                            <img src="assets/images/our-clients/22.png" alt="">
                                            <img src="assets/images/our-clients/23.png" alt="">
                                        </div>
                                    </div>
                            </section>

                            <!-- ==================== End Team ==================== -->
                            <!--  ==================== fqa section start ====================  -->

                            <section class="faq-section py-5 bg-white" id="faq">
                                <div class="container faq-container">
                                    <div class="row ">
                                        <!-- Left Section -->
                                        <div class="col-lg-5 col-md-12 mb-4 mb-lg-0 ">
                                            <div class="faq-left-section">
                                                <h2 class="faq-title mb-3 text-black">Have a different question?</h2>
                                                <p class="faq-description mb-4">
                                                    Our team is always ready to help! Contact us anytime for details about services,
                                        pricing, or editing workflows.
                                                </p>
                                                <a href="#contact-us">
                                                    <button class="butn butn-md butn-bord butn-rounded ">Contact Us</button>
                                                </a>
                                            </div>
                                        </div>

                                        <!-- Right Section -->
                                        <div class="col-lg-7 col-md-12">
                                            <div class="accordion faq-accordion" id="faqAccordion">

                                                <!-- FAQ 1 -->
                                                <div class="accordion-item faq-accordion-item">
                                                    <h2 class="accordion-header">
                                                        <button class="accordion-button faq-accordion-button collapsed"
                                                            type="button" data-bs-target="#faq1" aria-expanded="false">
                                                            How many revisions are included?
                                                        </button>
                                                    </h2>
                                                    <div id="faq1" class="accordion-collapse faq-accordion-collapse collapse">
                                                        <div class="accordion-body faq-accordion-body">
                                                            Every Editto package includes at least two free rounds of revisions.
                                                With add on
                                                plans, Editto will help refine your video until you’re happy.
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- FAQ 2 -->
                                                <div class="accordion-item faq-accordion-item">
                                                    <h2 class="accordion-header">
                                                        <button class="accordion-button faq-accordion-button collapsed"
                                                            type="button" data-bs-target="#faq2">
                                                            Who edits my video?
                                                        </button>
                                                    </h2>
                                                    <div id="faq2" class="accordion-collapse faq-accordion-collapse collapse">
                                                        <div class="accordion-body faq-accordion-body">
                                                            Your video is edited by a team of experienced professionals, each
                                                handpicked to
                                                match your style and project goals.
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- FAQ 3 -->
                                                <div class="accordion-item faq-accordion-item">
                                                    <h2 class="accordion-header">
                                                        <button class="accordion-button faq-accordion-button collapsed"
                                                            type="button" data-bs-target="#faq3">
                                                            How fast will I get my video?
                                                        </button>
                                                    </h2>
                                                    <div id="faq3" class="accordion-collapse faq-accordion-collapse collapse">
                                                        <div class="accordion-body faq-accordion-body">
                                                            Simple edits are delivered in 48 hours. Complex projects usually take
                                                3-4 days.
                                                You will be updated at every step.
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- FAQ 4 -->
                                                <div class="accordion-item faq-accordion-item">
                                                    <h2 class="accordion-header">
                                                        <button class="accordion-button faq-accordion-button collapsed"
                                                            type="button" data-bs-target="#faq4">
                                                            Can I specify my video’s style and length?
                                                        </button>
                                                    </h2>
                                                    <div id="faq4" class="accordion-collapse faq-accordion-collapse collapse">
                                                        <div class="accordion-body faq-accordion-body">
                                                            Absolutely. Editto crafts each edit to your style, length preferences,
                                                and
                                                delivery platform requirements.
                                                        </div>
                                                    </div>
                                                </div>
                                                <!-- FQA-5 -->
                                                <div class="accordion-item faq-accordion-item">
                                                    <h2 class="accordion-header">
                                                        <button class="accordion-button faq-accordion-button collapsed"
                                                            type="button" data-bs-target="#faq5">
                                                            Is my footage and data safe?
                                                        </button>
                                                    </h2>
                                                    <div id="faq5" class="accordion-collapse faq-accordion-collapse collapse">
                                                        <div class="accordion-body faq-accordion-body">
                                                            Yes, your content is always protected. Editto uses secure storage,
                                                encryption,
                                                and gives access only to trusted team members.
                                                        </div>
                                                    </div>
                                                </div>
                                                <!-- FQA-6 -->
                                                <div class="accordion-item faq-accordion-item">
                                                    <h2 class="accordion-header">
                                                        <button class="accordion-button faq-accordion-button collapsed"
                                                            type="button" data-bs-target="#faq6">
                                                            What if I’m not satisfied with the first cut?
                                                        </button>
                                                    </h2>
                                                    <div id="faq6" class="accordion-collapse faq-accordion-collapse collapse">
                                                        <div class="accordion-body faq-accordion-body">
                                                            You get free revisions as part of the service. Editto works with you
                                                until the
                                                video feels just right.
                                                        </div>
                                                    </div>
                                                </div>
                                                <!-- FQA-7 -->
                                                <div class="accordion-item faq-accordion-item">
                                                    <h2 class="accordion-header">
                                                        <button class="accordion-button faq-accordion-button collapsed"
                                                            type="button" data-bs-target="#faq7">
                                                            Can I communicate directly with my editor?
                                                        </button>
                                                    </h2>
                                                    <div id="faq7" class="accordion-collapse faq-accordion-collapse collapse">
                                                        <div class="accordion-body faq-accordion-body">
                                                            Editto’s commenting tool lets you share feedback, request changes, and
                                                ask
                                                questions. All in one place for efficient communication.
                                                        </div>
                                                    </div>
                                                </div>
                                                <!-- FQA-8-->
                                                <div class="accordion-item faq-accordion-item">
                                                    <h2 class="accordion-header">
                                                        <button class="accordion-button faq-accordion-button collapsed"
                                                            type="button" data-bs-target="#faq8">
                                                            Have a different question?
                                                        </button>
                                                    </h2>
                                                    <div id="faq8" class="accordion-collapse faq-accordion-collapse collapse">
                                                        <div class="accordion-body faq-accordion-body">
                                                            Our team is always ready to help! Contact us anytime for details about
                                                services,
                                                pricing, or editing workflows.
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </section>
                            <!--  ==================== fqa section End ====================  -->


                            <!-- ==================== Start dark box ==================== -->

                            <section class="contact-sa contact-us section-padding bg-white" id="contact-us">
                                <div class="container">
                                    <div class="box">
                                        <div class="row     ">

                                            <!-- LEFT COLUMN -->
                                            <div class="col-lg-4 col-remove-left-padding">
                                                <div class="info">
                                                    <div class="sec-head">
                                                        <h4 class="mb-20">
                                                            <span class="sub-color">Let’s Collaborate</span>
                                                        </h4>
                                                        <p>
                                                            Your next project deserves expert attention. At Editto, we’re ready to
                                                refine,
                                                enhance, and elevate your content.
                                                        </p>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- RIGHT COLUMN -->
                                            <%-- <div class="col-lg-7 offset-lg-1">--%>
                                            <%-- <div class="contact-form">
                                                    <form method="post">
                                                        <div class="messages"></div>

                                                        <div class="controls row row-remove-left-padding">

                                                            <!-- Input fields -->
                                                            <div class="col-lg-6">
                                                                <div class="form-group mb-30">
                                                                    <label for="form_name">
                                                                        Full Name <span
                                                                            class="star">*</span></label>
                                                                    <input id="form_name" type="text" name="name"
                                                                        placeholder="Your full name" required />
                                                                </div>
                                                            </div>

                                                            <div class="col-lg-6">
                                                                <div class="form-group mb-30">
                                                                    <label for="form_email">
                                                                        Email Address <span
                                                                            class="star">*</span></label>
                                                                    <input id="form_email" type="email" name="email"
                                                                        placeholder="Your email address" required />
                                                                </div>
                                                            </div>

                                                            <div class="col-lg-6">
                                                                <div class="form-group mb-30">
                                                                    <label for="form_subject">
                                                                        Contact No. <span
                                                                            class="star">*</span></label>
                                                                    <input id="form_subject" type="text" name="budget"
                                                                        placeholder="Your mobile No" required />
                                                                </div>
                                                            </div>

                                                            <div class="col-lg-6">
                                                                <div class="form-group mb-30">
                                                                    <label for="form_budget">Area of Subject</label>
                                                                    <input id="form_budget" type="text" name="budget"
                                                                        placeholder="Your area of subject for video" required />
                                                                </div>
                                                            </div>

                                                            
                                                            <div class="col-12">
                                                                <div class="form-group">
                                                                    <label for="form_message">Message</label>
                                                                    <textarea id="form_message" name="message"
                                                                        placeholder="Write your message here..." rows="4"
                                                                        required></textarea>
                                                                </div>

                                                                <div class="mt-60">
                                                                    <button type="submit"
                                                                        class="butn butn-md butn-bord butn-rounded butn-black">
                                                                        <span class="text">Send Your Message</span>
                                                                        <span class="icon invert  ml-10">
                                                                            <img src="assets/images/arrow-top-right.svg" alt="" />
                                                                        </span>
                                                                    </button>
                                                                </div>
                                                            </div>
                                                        </div>
                                                       
                                                    </form>
                                                </div>--%>


                                            <div class="col-lg-7 offset-lg-1">
                                                <div class="contact-form">
                                                    <div id="contact-form">
                                                        <%-- <div class="messages"></div>--%>
                                                        <!-- REPLACE WITH: -->
                                                        <div class="messages form-message" style="display: none;"></div>

                                                        <div class="controls row">

                                                            <div class="col-lg-6">
                                                                <div class="form-group mb-30">
                                                                    <label for="form_name">Full Name <span class="star">*</span></label>
                                                                    <input id="form_name" type="text" name="name"
                                                                        placeholder="Your full name" required />
                                                                </div>
                                                            </div>

                                                            <div class="col-lg-6">
                                                                <div class="form-group mb-30">
                                                                    <label for="form_email">Email Address <span class="star">*</span></label>
                                                                    <input id="form_email" type="email" name="email"
                                                                        placeholder="Your email address" required />
                                                                </div>
                                                            </div>

                                                            <div class="col-lg-6">
                                                                <div class="form-group mb-30">
                                                                    <label for="form_phone">Contact No. <span class="star">*</span></label>
                                                                    <%--<input id="form_phone" type="text" name="phone"
                                                                        placeholder="Your mobile No" required />--%>
                                                                    <input id="form_phone" type="tel" name="phone"
                                                                        placeholder="Your mobile No"
                                                                        inputmode="numeric"
                                                                        maxlength="15"
                                                                        onkeypress="return /[0-9+]/.test(event.key)"
                                                                        required />
                                                                </div>
                                                            </div>

                                                            <div class="col-lg-6">
                                                                <div class="form-group mb-30">
                                                                    <label for="form_subject">Area of Subject</label>
                                                                    <input id="form_subject" type="text" name="subject"
                                                                        placeholder="Your area of subject for video" />
                                                                </div>
                                                            </div>

                                                            <div class="col-12">
                                                                <div class="form-group mb-30">
                                                                    <label for="form_message">Message</label>
                                                                    <textarea id="form_message" name="message"
                                                                        placeholder="Write your message here..."
                                                                        rows="4" required></textarea>
                                                                </div>
                                                            </div>

                                                            <div class="col-12">
                                                                <div class="mt-60">
                                                                    <button type="button" id="contact-submit-btn"
                                                                        class="butn butn-md butn-bord butn-rounded butn-black">
                                                                        <span class="text">Send Your Message</span>
                                                                        <span class="icon invert ml-10">
                                                                            <img src="assets/images/arrow-top-right.svg" alt="" />
                                                                        </span>
                                                                    </button>
                                                                </div>
                                                            </div>

                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- /.col-lg-7 -->

                                        </div>
                                        <!-- /.row -->
                                    </div>
                                    <!-- /.box -->
                                </div>
                                <!-- /.container -->
                            </section>

                            <!-- ==================== End dark box ==================== -->
                        </main>

                        <!-- ==================== Start Footer ==================== -->

                        <footer class="footer-sa">
                            <div class="container section-padding remove-section-padding">
                                <!-- <div class="call-action text-center mb-80">
                      <h2 class="section-title wow fadeInUp">Get in Touch</h2>
                    </div> -->
                                <div class="contact-info">
                                    <div class="row footer-row">
                                        <div class="col-lg-4 d-flex justify-content-center">
                                            <div class="d-flex justify-content-center align-items-center">
                                                <a href="#" class="logo md-mb80">
                                                    <img src="assets/images/editto-logo.png" alt="" />
                                                </a>
                                            </div>
                                        </div>
                                        <div class="col-lg-4 d-flex justify-content-center">
                                            <div class="social-icon  d-flex flex-column">
                                                <div class="item">
                                                    <h3 class="sub-color place-in-center">social</h3>
                                                </div>
                                                <div class="icons ">
                                                    <a href="#0">
                                                        <i class="fa-brands fa-facebook-f"></i>
                                                    </a>
                                                    <a href="https://www.linkedin.com/company/edittostudio/">
                                                        <i class="fa-brands fa-linkedin-in"></i>
                                                    </a>
                                                    <a href="https://www.youtube.com/@EdittoStudio" target="_blank">
                                                        <i class="fa-brands fa-youtube"></i>
                                                    </a>
                                                    <a href="https://www.instagram.com/edittostudio/">
                                                        <i class="fa-brands fa-instagram"></i>
                                                    </a>
                                                </div>



                                            </div>
                                        </div>
                                        <div class="col-lg-4 d-flex justify-content-center">
                                            <div class="  justify-content-center align-items-center">
                                                <div class="item d-flex flex-column  my-auto">
                                                    <h3 class="sub-color place-in-center">inquiry</h3>
                                                    <a href="mailto:connect@edittostudio.com">connect@edittostudio.com</a>

                                                </div>
                                            </div>
                                        </div>

                                    </div>
                                </div>
                            </div>
                            <div class="sub-footer">
                                <div class="container bord-thin-top-light">
                                    <div class="row">
                                        <div class="col-lg-12">
                                            <div class="copy sub-color md-mb50">
                                                <p class="text-white text-center">
                                                    © 2025 Editto All Right Reserved | Website design by
                                        <a href="https://www.nextwebi.com/" class="sub-color"
                                            target="_blank">Nextwebi</a>
                                                </p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </footer>

                        <!-- ==================== End Footer ==================== -->
                    </div>
                </div>
                <!-- jQuery -->
                <script src="common/js/lib/jquery-3.6.0.min.js"></script>
                <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

                <script src="common/js/lib/jquery-migrate-3.4.0.min.js"></script>
                <script>
                    document.addEventListener('DOMContentLoaded', function () {
                        // Get all modal triggers
                        const triggers = document.querySelectorAll('[data-bs-toggle="modal"]');

                        triggers.forEach(trigger => {
                            trigger.addEventListener('click', function () {
                                const targetModalId = trigger.getAttribute('data-bs-target');
                                const modal = document.querySelector(targetModalId);

                                // If the modal is not already a child of <body>, move it
                                if (modal && modal.parentElement !== document.body) {
                                    document.body.appendChild(modal);
                                }
                            });
                        });
                    });

                </script>


                <!-- plugins -->
                <script src="common/js/lib/plugins.js"></script>

                <!-- GSAP -->
                <script src="common/js/gsap_lib/gsap.min.js"></script>
                <script src="common/js/gsap_lib/ScrollSmoother.min.js"></script>
                <script src="common/js/gsap_lib/ScrollTrigger.min.js"></script>
                <script src="common/js/gsap_lib/SplitText.min.js"></script>




                <!-- common scripts -->
                <script src="common/js/common_scripts.js"></script>

                <!-- custom scripts -->
                <!-- <script src="assets/js/hscroll.js"></script> -->
                <script src="assets/js/scripts.js"></script>
                <!-- accordian script -->
                <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>
                <!-- Required: Bootstrap Bundle (includes Popper) -->
                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                <script>
                    document.addEventListener('DOMContentLoaded', function () {
                        const accordionButtons = document.querySelectorAll('.faq-accordion-button');

                        accordionButtons.forEach(button => {
                            button.addEventListener('click', function (e) {
                                e.preventDefault();
                                e.stopPropagation();

                                const targetId = this.getAttribute('data-bs-target');
                                const targetCollapse = document.querySelector(targetId);
                                const isOpen = targetCollapse.classList.contains('show');

                                // Close all accordions first
                                document.querySelectorAll('.faq-accordion-collapse').forEach(collapse => {
                                    collapse.classList.remove('show');
                                });

                                document.querySelectorAll('.faq-accordion-button').forEach(btn => {
                                    btn.classList.add('collapsed');
                                    btn.setAttribute('aria-expanded', 'false');
                                });

                                // If it wasn't open, open it
                                if (!isOpen) {
                                    targetCollapse.classList.add('show');
                                    this.classList.remove('collapsed');
                                    this.setAttribute('aria-expanded', 'true');
                                }
                            });
                        });
                    });
                </script>


                <script>
                    document.addEventListener("DOMContentLoaded", function () {
                        const toggleBtn = document.querySelector(".mobile-toggle");
                        const sidebar = document.querySelector(".mobile-sidebar");
                        const overlay = document.querySelector(".mobile-overlay");
                        const closeBtn = document.querySelector(".close-sidebar");
                        const menuLinks = document.querySelectorAll(".mobile-menu a");
                        const navbar = document.querySelector(".navbar"); // Your header/navbar

                        // Stop script if required elements are missing
                        if (!toggleBtn || !sidebar || !overlay || !closeBtn) {
                            console.error("Mobile menu elements not found.");
                            return;
                        }

                        // Open Sidebar
                        toggleBtn.addEventListener("click", function () {
                            sidebar.classList.add("active");
                            overlay.classList.add("active");
                            document.body.style.overflow = "hidden";

                            // Keep navbar visible above overlay/sidebar if needed
                            if (navbar) {
                                navbar.style.zIndex = "10001";
                            }
                        });

                        // Close Sidebar
                        function closeSidebar() {
                            sidebar.classList.remove("active");
                            overlay.classList.remove("active");
                            document.body.style.overflow = "";

                            // Reset navbar z-index
                            if (navbar) {
                                navbar.style.zIndex = "";
                            }
                        }

                        // Close Events
                        closeBtn.addEventListener("click", closeSidebar);
                        overlay.addEventListener("click", closeSidebar);

                        // Close sidebar when clicking menu links
                        menuLinks.forEach(function (link) {
                            link.addEventListener("click", function () {
                                closeSidebar();
                            });
                        });
                    });
                </script>
                <script src="edittoforms.js"></script>

            </div>
        </form>
    </body>



    <script src="https://cdn.jsdelivr.net/npm/bootstrap@3.4.1/dist/js/bootstrap.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/jquery-scrollit@2.1.0/src/jquery.scrollIt.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <%--<script src="assets/js/pages/default.js"></script>--%>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery.isotope/3.0.6/isotope.pkgd.min.js"></script>
</html>


