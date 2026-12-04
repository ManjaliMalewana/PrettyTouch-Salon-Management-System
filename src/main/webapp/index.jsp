<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>PrettyTouch | Luxury Beauty & Wellness</title>

    <style>

        /* ==============================
           GLOBAL HOMEPAGE STYLING
           ============================== */

        html {
            scroll-behavior: smooth;
        }

        body {
            background: #FFFAF5;
            color: #3C2922;
        }

        section[id] {
            scroll-margin-top: 100px;
        }

        .btn {
            display: inline-block;
            background: #A65D75;
            color: #ffffff;
            padding: 14px 32px;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            font-size: 15px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .btn:hover {
            background: #834459;
            color: #ffffff;
            transform: translateY(-3px);
        }

        /* ==============================
           CINEMATIC HERO SLIDESHOW
           ============================== */

        #home.luxury-hero {
            position: relative;
            isolation: isolate;
            min-height: 100vh;
            overflow: hidden;

            background: #30211C;

            display: flex;
            align-items: center;
            justify-content: center;

            padding: 130px 25px 100px;
            text-align: center;
        }

        .luxury-backgrounds {
            position: absolute;
            inset: 0;
            overflow: hidden;
            z-index: -2;
        }

        .luxury-slide {
            position: absolute;
            inset: 0;

            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;

            opacity: 0;
            transform: scale(1);

            transition:
                opacity 1.8s ease-in-out,
                transform 8s ease-out;
        }

        .luxury-slide.is-active {
            opacity: 1;
            transform: scale(1.06);
        }

        .luxury-overlay {
            position: absolute;
            inset: 0;

            background: linear-gradient(
                rgba(30, 20, 15, 0.40),
                rgba(30, 20, 15, 0.55)
            );

            z-index: -1;
            pointer-events: none;
        }

        /* ==============================
           FIXED HERO CONTENT
           ============================== */

        .luxury-hero-content {
            position: relative;
            max-width: 850px;
            color: #ffffff;
            z-index: 1;
            animation: luxuryFadeIn 1.2s ease;
        }

        .luxury-label {
            display: inline-block;
            font-size: 12px;
            font-weight: 500;
            letter-spacing: 6px;
            color: #F4DFCA;
        }

        .luxury-hero h1 {
            font-family: Georgia, serif;
            font-size: clamp(3rem, 8vw, 7rem);
            font-weight: 400;
            letter-spacing: 3px;
            margin: 15px 0;
            line-height: 1.2;
            color: #ffffff;
        }

        .luxury-line {
            width: 80px;
            height: 1px;
            background: #D8B99A;
            margin: 25px auto;
        }

        .luxury-hero h2 {
            font-family: Georgia, serif;
            font-size: clamp(1.5rem, 3vw, 2.5rem);
            font-weight: 400;
            color: #F4DFCA;
            margin-bottom: 20px;
        }

        .luxury-hero p {
            max-width: 580px;
            margin: 0 auto 35px;
            color: #F8F2ED;
            font-size: 16px;
            line-height: 1.9;
        }

        .luxury-actions {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 18px;
        }

        .luxury-book,
        .luxury-explore {
            display: inline-block;
            padding: 16px 28px;
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 2px;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .luxury-book {
            background: #EBD9C9;
            border: 1px solid #EBD9C9;
            color: #382730;
        }

        .luxury-book:hover {
            background: #ffffff;
            color: #382730;
            transform: translateY(-3px);
            text-decoration: none;
        }

        .luxury-explore {
            background: transparent;
            border: 1px solid #EBD9C9;
            color: #ffffff;
        }

        .luxury-explore:hover {
            background: #EBD9C9;
            color: #382730;
            transform: translateY(-3px);
            text-decoration: none;
        }

        /* ==============================
           SLIDESHOW ARROWS
           ============================== */

        .hero-arrow {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);

            width: 46px;
            height: 46px;

            display: flex;
            align-items: center;
            justify-content: center;

            background: rgba(255, 255, 255, 0.08);
            color: #ffffff;

            border: 1px solid
                rgba(255, 255, 255, 0.55);

            border-radius: 50%;
            cursor: pointer;

            z-index: 3;

            transition: background 0.3s ease;
        }

        .hero-arrow:hover {
            background: rgba(255, 255, 255, 0.25);
        }

        .hero-prev {
            left: 35px;
        }

        .hero-next {
            right: 35px;
        }

        /* ==============================
           SLIDESHOW INDICATORS
           ============================== */

        .hero-controls {
            position: absolute;
            bottom: 30px;
            left: 50%;
            transform: translateX(-50%);

            display: flex;
            align-items: center;
            gap: 16px;

            z-index: 4;
        }

        .hero-dot {
            width: 24px;
            height: 24px;
            padding: 0;

            background: transparent;
            border: none;
            cursor: pointer;

            display: grid;
            place-items: center;
        }

        .hero-dot::after {
            content: '';
            display: block;

            width: 8px;
            height: 8px;

            background: transparent;
            border: 1px solid #EBD9C9;
            border-radius: 50%;

            transition: all 0.3s ease;
        }

        .hero-dot.is-active::after {
            background: #EBD9C9;
            transform: scale(1.3);
        }

        .hero-arrow:focus-visible,
        .hero-dot:focus-visible {
            outline: 2px solid #ffffff;
            outline-offset: 4px;
        }

        @keyframes luxuryFadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* ==============================
           FEATURE STRIP
           ============================== */

        .feature-strip {
            background: #3C2922;
            color: #ffffff;
            padding: 38px 20px;
        }

        .feature-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);

            max-width: 1100px;
            margin: auto;
            gap: 25px;

            text-align: center;
        }

        .feature-item i {
            color: #EBD9C9;
            font-size: 28px;
            margin-bottom: 12px;
        }

        .feature-item h3 {
            color: #ffffff;
            font-size: 17px;
            font-weight: 500;
            margin-bottom: 6px;
        }

        .feature-item p {
            color: #E4D3D7;
            font-size: 13px;
        }

        /* ==============================
           ABOUT SECTION
           ============================== */

        .about {
            background: #FFFAF5;
            padding: 90px 0;
        }

        .about-content {
            display: flex;
            align-items: center;
            gap: 40px;
        }

        .about-text {
            flex: 1;
        }

        .eyebrow {
            color: #A65D75;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 15px;
            display: block;
        }

        .about-text h3 {
            font-family: Georgia, serif;
            font-size: clamp(2rem, 4vw, 3rem);
            color: #3C2922;
            line-height: 1.3;
            font-weight: 400;
            margin-bottom: 25px;
        }

        .about-text p {
            line-height: 1.9;
            color: #765E55;
            margin-bottom: 25px;
        }

        .about-image {
            flex: 1;
        }

        .about-image img {
            width: 100%;
            border-radius: 16px;

            box-shadow:
                0 15px 40px rgba(60, 41, 34, 0.12);
        }

        /* ==============================
           SERVICE CARDS
           ============================== */

        .service-card,
        .offer-card {
            border-radius: 18px;
            overflow: hidden;
            border: 1px solid #F0E3DF;

            box-shadow:
                0 10px 35px rgba(56, 39, 48, 0.07);

            transition:
                transform 0.3s ease,
                box-shadow 0.3s ease;
        }

        .service-card:hover,
        .offer-card:hover {
            transform: translateY(-6px);

            box-shadow:
                0 15px 40px rgba(56, 39, 48, 0.12);
        }

        .service-img {
            height: 280px;
            overflow: hidden;
        }

        .service-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        /* ==============================
           BEAUTY APPOINTMENT BANNER
           ============================== */

        .appointment-banner {
            display: grid;
            grid-template-columns: 1fr 1fr;
            background: #F3E4DC;
            overflow: hidden;
        }

        .appointment-photo {
            min-height: 480px;
            position: relative;
        }

        .appointment-photo img {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center;
        }

        .appointment-content {
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            justify-content: center;

            padding: 65px;
        }

        .appointment-content h2 {
            font-family: Georgia, serif;
            font-size: clamp(2rem, 4vw, 3.5rem);
            font-weight: 400;
            color: #3C2922;
            line-height: 1.3;
            margin-bottom: 20px;
        }

        .appointment-content p {
            max-width: 500px;
            margin-bottom: 30px;
            color: #76545D;
            line-height: 1.9;
        }

        .appointment-content .btn {
            background: #3C2922;
            border-radius: 4px;
            padding: 16px 30px;
            font-size: 13px;
            letter-spacing: 1px;
        }

        .appointment-content .btn:hover {
            background: #A65D75;
        }

        /* ==============================
           CONTACT SECTION
           ============================== */

        #contact.contact-info {
            background: #F3E8DF;
            padding: 100px 24px;
            color: #3C2922;
        }
        #contact .container { max-width: 1320px; width: 100%; margin: auto; }
        #contact .contact-heading { text-align: center; margin: 0 auto 48px; }
        #contact .contact-heading h2 {
            font: 400 clamp(2.3rem, 4vw, 3.6rem)/1.18 Georgia, serif;
            color: #3C2922; margin: 16px 0;
        }
        #contact .contact-heading h2 em { color: #A65D75; font-weight: 400; }
        #contact .contact-line { width: 65px; height: 1px; background: #B89570; margin: 24px auto; }
        #contact .contact-heading p { color: #765E55; font-size: 15px; line-height: 1.8; }
        #contact .info-grid {
            display: grid; grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 22px; margin: 0;
        }
        #contact .info-card {
            min-width: 0; min-height: 235px; margin: 0;
            display: flex; flex-direction: column; align-items: center;
            justify-content: center; text-align: center;
            background: #FFFAF5; border: 1px solid #DCC4AF;
            border-radius: 20px; padding: 30px 16px;
            box-shadow: 0 8px 24px rgba(60,41,34,.06);
            transition: transform .3s ease, box-shadow .3s ease;
        }
        #contact .info-card:hover { transform: translateY(-5px); box-shadow: 0 14px 32px rgba(60,41,34,.12); }
        #contact .info-icon {
            display: grid; place-items: center; width: 58px; height: 58px;
            background: #EBD9C9; color: #765447; border-radius: 50%;
            font-size: 23px; margin: 0 auto 22px;
        }
        #contact .info-card h3 { font: 400 1.5rem/1.25 Georgia, serif; color: #3C2922; margin: 0 0 12px; }
        #contact .info-card p { color: #765E55; font-size: 14px; line-height: 1.75; margin: 0; overflow-wrap: anywhere; }
        #contact .contact-cta { text-align: center; margin-top: 44px; }
        #contact .contact-cta p { font: italic 20px/1.6 Georgia, serif; color: #765E55; margin-bottom: 18px; }
        #contact .contact-book {
            display: inline-flex; align-items: center; justify-content: center; gap: 14px;
            background: #3C2922; color: #FFFAF5; border: 1px solid #3C2922;
            padding: 16px 30px; border-radius: 50px; text-decoration: none;
            font-size: 14px; font-weight: 600; transition: background .3s, transform .3s;
        }
        #contact .contact-book:hover { background: #A65D75; border-color: #A65D75; transform: translateY(-2px); }
        #contact .contact-book:focus-visible { outline: 2px solid #834459; outline-offset: 4px; }
        @media (max-width: 1050px) { #contact .info-grid { grid-template-columns: repeat(2,minmax(0,1fr)); } }
        @media (max-width: 560px) {
            #contact.contact-info { padding: 65px 16px; }
            #contact .info-grid { grid-template-columns: 1fr; }
            #contact .info-card { min-height: 205px; }
        }
        @media (prefers-reduced-motion: reduce) {
            #contact .info-card, #contact .contact-book { transition: none; }
            #contact .info-card:hover, #contact .contact-book:hover { transform: none; }
        }

        /* ==============================
           MOBILE RESPONSIVENESS
           ============================== */

        @media (max-width: 992px) {

            .appointment-content {
                padding: 40px;
            }

            .about-content {
                flex-direction: column;
            }

            .about-text {
                padding-right: 0;
            }

            .hero-prev {
                left: 12px;
            }

            .hero-next {
                right: 12px;
            }
        }

        @media (max-width: 768px) {

            #home.luxury-hero {
                min-height: 90vh;
                padding: 120px 35px 100px;
            }

            .luxury-label {
                letter-spacing: 3px;
                font-size: 10px;
            }

            .luxury-hero h1 {
                letter-spacing: 1px;
            }

            .luxury-actions {
                flex-direction: column;
                align-items: center;
            }

            .hero-arrow {
                width: 28px;
                height: 28px;
                font-size: 10px;
            }

            .hero-prev {
                left: 5px;
            }

            .hero-next {
                right: 5px;
            }

            .hero-controls {
                bottom: 25px;
                gap: 8px;
            }

            .feature-grid {
                grid-template-columns: 1fr;
                gap: 30px;
            }

            .appointment-banner {
                grid-template-columns: 1fr;
            }

            .appointment-photo {
                min-height: 380px;
            }

            .appointment-content {
                padding: 45px 25px;
                align-items: center;
                text-align: center;
            }

            .services-grid,
            .info-grid,
            .offer-grid {
                grid-template-columns: 1fr;
            }

            .about {
                padding: 60px 0;
            }
        }

        @media (prefers-reduced-motion: reduce) {

            html {
                scroll-behavior: auto;
            }

            .luxury-slide,
            .luxury-slide.is-active {
                transform: none;
                transition: none;
            }

            .luxury-hero-content {
                animation: none;
            }

            .luxury-book,
            .luxury-explore,
            .service-card,
            .offer-card,
            .btn {
                transition: none;
            }
        }


        /* Scroll reveal: only enabled after JavaScript initializes. */
        body { overflow-x: clip; }
        .pt-reveal {
            opacity: 0;
            translate: var(--pt-x, 0px) var(--pt-y, 32px);

        }
        .pt-reveal.pt-visible, .pt-reveal:focus-within {
            opacity: 1;
            translate: 0 0;
            animation: ptReveal 850ms cubic-bezier(.22,.61,.36,1) both;
            animation-delay: var(--pt-delay, 0ms);
        }
        .pt-reveal:focus-within { animation: none; }
        @keyframes ptReveal {
            from { opacity: 0; translate: var(--pt-x, 0px) var(--pt-y, 32px); }
            to { opacity: 1; translate: 0 0; }
        }
        @media (prefers-reduced-motion: reduce) {
            .pt-reveal { opacity: 1 !important; translate: none !important; transition: none !important; animation: none !important; }
        }


        /* Boutique About section â€” scoped to avoid affecting other pages. */
        #about.about {
            background: linear-gradient(115deg, #FFFAF5 10%, #F4E7DB 100%);
            padding: clamp(64px, 7vw, 112px) 0;
            overflow: hidden;
        }
        #about .container { max-width: 1240px; width: 100%; padding: 0 32px; margin: auto; }
        #about .about-content { display: grid; grid-template-columns: .9fr 1.1fr; gap: clamp(36px, 6vw, 90px); align-items: center; }
        #about .about-text, #about .about-image { min-width: 0; padding: 0; }
        #about .eyebrow { font-size: 11px; letter-spacing: 3px; color: #914C63; margin-bottom: 22px; }
        #about h2 { font: 400 clamp(36px, 4vw, 60px)/1.12 Georgia, serif; color: #3C2922; margin: 0 0 24px; text-align: left; }
        #about h2 em { font-weight: 400; color: #A65D75; }
        #about .pt-about-rule { width: 72px; height: 1px; background: #B89570; margin-bottom: 26px; }
        #about .about-text p { font-size: 15px; line-height: 1.85; color: #765E55; margin: 0 0 18px; }
        #about .about-text .pt-about-lead { font: 400 23px/1.45 Georgia, serif; color: #3C2922; }
        #about .pt-about-cta { display: inline-flex; align-items: center; justify-content: center; gap: 28px; padding: 15px 25px; border: 1px solid #3C2922; border-radius: 40px; background: #3C2922; color: #FFFAF5; font-size: 14px; font-weight: 500; text-decoration: none; margin-top: 12px; transition: background .3s, color .3s; }
        #about .pt-about-cta:hover { background: #EBD9C9; color: #3C2922; }
        #about .pt-about-cta:focus-visible { outline: 2px solid #A65D75; outline-offset: 4px; }
        #about .pt-about-frame { position: relative; padding: 9px; border: 1px solid #B89570; border-radius: 120px 120px 12px 12px; background: #FFFAF5; box-shadow: 0 22px 55px rgba(60,41,34,.13); overflow: hidden; }
        #about .pt-about-frame img { display: block; width: 100%; height: clamp(320px, 32vw, 490px); object-fit: cover; border-radius: 110px 110px 7px 7px; box-shadow: none; }
        #about .pt-about-caption { position: absolute; bottom: 9px; left: 9px; right: 9px; padding: 46px 24px 22px; background: linear-gradient(transparent, rgba(40,25,19,.84)); color: white; border-radius: 0 0 7px 7px; }
        #about .pt-about-caption span { display: block; color: #F4DFCA; font-size: 10px; letter-spacing: 3px; margin-bottom: 8px; }
        #about .pt-about-caption strong { display: block; font: 400 clamp(22px, 2.3vw, 32px)/1.2 Georgia, serif; }
        #about .pt-about-detail { text-align: right; margin-top: 16px; color: #765E55; font-size: 10px; text-transform: uppercase; letter-spacing: 2px; }
        #about .pt-about-detail span { color: #B89570; margin: 0 6px; }
        @media (max-width: 850px) {
            #about .about-content { grid-template-columns: 1fr; gap: 36px; }
            #about .container { padding: 0 24px; }
            #about .pt-about-frame { border-radius: 80px 80px 12px 12px; }
            #about .pt-about-frame img { border-radius: 70px 70px 7px 7px; }
        }
        @media (prefers-reduced-motion: reduce) { #about .pt-about-cta { transition: none; } }

    </style>
<link rel="icon" type="image/png" href="<%=request.getContextPath()%>/images/favicon.png?v=3">
</head>

<body>

<!-- HEADER -->

<jsp:include page="root/header.jsp"/>

<!-- ==============================
     CINEMATIC LUXURY HERO
     ============================== -->

<section class="luxury-hero"
         id="home"
         aria-label="PrettyTouch beauty salon">

    <!-- BACKGROUND PHOTOGRAPHS -->

    <div class="luxury-backgrounds"
         aria-hidden="true">

        <!-- SLIDE 01: LUXURY SALON -->

        <div class="luxury-slide is-active"
             style="background-image:
             url('<%=request.getContextPath()%>/images/salon-hero.jpg');">
        </div>

        <!-- SLIDE 02: FLORAL BEAUTY -->

        <div class="luxury-slide"
             style="background-image:
             url('<%=request.getContextPath()%>/images/beauty.jpg');">
        </div>

        <!-- SLIDE 03: SALON RECEPTION -->

        <div class="luxury-slide"
             style="background-image:
             url('<%=request.getContextPath()%>/images/salon-about.jpg');">
        </div>

        <!-- SLIDE 04: HAIR BEAUTY -->

        <div class="luxury-slide"
             style="background-image:
             url('<%=request.getContextPath()%>/images/hair-styling.jpg');">
        </div>

    </div>

    <!-- DARK OVERLAY -->

    <div class="luxury-overlay"
         aria-hidden="true">
    </div>

    <!-- FIXED HERO TEXT -->

    <div class="luxury-hero-content">

        <span class="luxury-label">
            BEAUTY Â· ELEGANCE Â· WELLNESS
        </span>

        <h1>PrettyTouch</h1>

        <div class="luxury-line"></div>

        <h2>The Art of Beautiful Living</h2>

        <p>
            A sanctuary of beauty, confidence and relaxation.
            Discover a luxurious experience designed just for you.
        </p>

        <div class="luxury-actions">

            <a href="<%=request.getContextPath()%>/appointment/createAppointment.jsp"
               class="luxury-book">

                BOOK AN APPOINTMENT

            </a>

            <a href="#services"
               class="luxury-explore">

                EXPLORE SERVICES

            </a>

        </div>

    </div>

    <!-- PREVIOUS SLIDE -->

    <button type="button"
            class="hero-arrow hero-prev"
            id="heroPrev"
            aria-label="Previous photograph">

        <i class="fas fa-chevron-left"
           aria-hidden="true"></i>

    </button>

    <!-- NEXT SLIDE -->

    <button type="button"
            class="hero-arrow hero-next"
            id="heroNext"
            aria-label="Next photograph">

        <i class="fas fa-chevron-right"
           aria-hidden="true"></i>

    </button>

    <!-- SLIDESHOW CONTROLS -->

    <div class="hero-controls">

        <button type="button"
                class="hero-dot is-active"
                data-slide="0"
                aria-label="Show photograph 1"
                aria-pressed="true">
        </button>

        <button type="button"
                class="hero-dot"
                data-slide="1"
                aria-label="Show photograph 2"
                aria-pressed="false">
        </button>

        <button type="button"
                class="hero-dot"
                data-slide="2"
                aria-label="Show photograph 3"
                aria-pressed="false">
        </button>

        <button type="button"
                class="hero-dot"
                data-slide="3"
                aria-label="Show photograph 4"
                aria-pressed="false">
        </button>

    </div>

</section>

<!-- ==============================
     FEATURE HIGHLIGHTS
     ============================== -->

<section class="feature-strip">

    <div class="feature-grid">

        <div class="feature-item">

            <i class="fas fa-spa"></i>

            <h3>Premium Beauty</h3>

            <p>
                Professional beauty and wellness services
            </p>

        </div>

        <div class="feature-item">

            <i class="fas fa-calendar-check"></i>

            <h3>Effortless Booking</h3>

            <p>
                Book your appointments with ease
            </p>

        </div>

        <div class="feature-item">

            <i class="fas fa-heart"></i>

            <h3>Personalized Care</h3>

            <p>
                Beauty treatments tailored to you
            </p>

        </div>

    </div>

</section>

<!-- ==============================
     ABOUT US
     ============================== -->

<section class="about" id="about" aria-labelledby="pt-about-title">
    <div class="container">
        <div class="about-content">
            <div class="about-text">
                <span class="eyebrow">The PrettyTouch Experience</span>
                <h2 id="pt-about-title">Beauty crafted<br> <em>around you.</em></h2>
                <div class="pt-about-rule" aria-hidden="true"></div>
                <p class="pt-about-lead">A little luxury. A moment for yourself.</p>
                <p>At PrettyTouch, beauty is more than appearance. It is confidence, self-care and feeling your best.</p>
                <p>Discover personalized beauty treatments, thoughtful care and a welcoming space designed around you.</p>
                <a href="#services" class="pt-about-cta">Explore Our Services <span aria-hidden="true">&#8594;</span></a>
            </div>
            <div class="about-image">
                <div class="pt-about-frame">
                    <img src="<%=request.getContextPath()%>/images/salon-about.jpg"
                         alt="PrettyTouch luxury salon reception" loading="lazy">
                    <div class="pt-about-caption"><span>THE ART OF SELF-CARE</span><strong>Your beauty sanctuary.</strong></div>
                </div>
                <div class="pt-about-detail" aria-hidden="true">Beauty &amp; Wellness <span> / </span> PrettyTouch</div>
            </div>
        </div>
    </div>
</section>

<!-- ==============================
     DYNAMIC SERVICES AND OFFERS
     ============================== -->

<jsp:include page="services/indexOffersServices.jsp"/>

<!-- ==============================
     BEAUTY APPOINTMENT BANNER
     ============================== -->

<section class="appointment-banner">

    <div class="appointment-photo">

        <img
            src="<%=request.getContextPath()%>/images/beauty.jpg"
            alt="PrettyTouch floral beauty portrait"
            loading="lazy">

    </div>

    <div class="appointment-content">

        <span class="eyebrow">

            Make Time For Yourself

        </span>

        <h2>

            Beautifully,<br>
            effortlessly, you.

        </h2>

        <p>

            A little self-care goes a long way.
            Discover personalized beauty treatments,
            exceptional styling and moments of relaxation
            at PrettyTouch.

        </p>

        <a href="<%=request.getContextPath()%>/appointment/createAppointment.jsp"
           class="btn">

            BOOK YOUR EXPERIENCE

        </a>

    </div>

</section>

<!-- CUSTOMER FEEDBACK -->

<div id="pt-feedback-reveal">
    <jsp:include page="feedback/showFeedbacks.jsp"/>
</div>

<!-- ==============================
     CONTACT INFORMATION
     ============================== -->

<section class="contact-info" id="contact">
    <div class="container">
        <div class="contact-heading">
            <span class="eyebrow">We Would Love To Meet You</span>
            <h2>Your Beauty Journey <em>Begins Here.</em></h2>
            <div class="contact-line" aria-hidden="true"></div>
            <p>A moment of beauty, relaxation and care awaits you.</p>
        </div>
        <div class="info-grid">
            <div class="info-card">
                <div class="info-icon"><i class="fas fa-map-marker-alt" aria-hidden="true"></i></div>
                <h3>Visit Our Salon</h3>
                <p>123 Beauty Street</p>
                <p>Hansi Town, HS 12345</p>
            </div>
            <div class="info-card">
                <div class="info-icon"><i class="fas fa-phone" aria-hidden="true"></i></div>
                <h3>Give Us a Call</h3>
                <p>(123) 456-7890</p>
            </div>
            <div class="info-card">
                <div class="info-icon"><i class="fas fa-envelope" aria-hidden="true"></i></div>
                <h3>Write to Us</h3>
                <p>info@prettytouch.com</p>
            </div>
            <div class="info-card">
                <div class="info-icon"><i class="fas fa-clock" aria-hidden="true"></i></div>
                <h3>Opening Hours</h3>
                <p>Monday - Sunday</p>
                <p>9:00 AM - 7:00 PM</p>
            </div>
        </div>
        <div class="contact-cta">
            <p>Make a little time for yourself.</p>
            <a class="contact-book" href="<%=request.getContextPath()%>/appointment/createAppointment.jsp">
                Book Your Experience <i class="fas fa-arrow-right" aria-hidden="true"></i>
            </a>
        </div>
    </div>
</section>

<!-- FOOTER -->

<jsp:include page="root/footer.jsp"/>

<!-- ==============================
     CINEMATIC SLIDESHOW JAVASCRIPT
     ============================== -->

<script>
(function () {
    const hero = document.getElementById('home');
    const slides = hero.querySelectorAll('.luxury-slide');
    const dots = hero.querySelectorAll('.hero-dot');
    const previousButton = document.getElementById('heroPrev');
    const nextButton = document.getElementById('heroNext');
    if (!slides.length) return;

    let currentSlide = 0;
    let timer = null;
    let hovering = false;
    let focused = false;
    const slideDuration = 6000;

    function showSlide(index) {
        currentSlide = (index + slides.length) % slides.length;
        slides.forEach(function (slide, i) {
            slide.classList.toggle('is-active', i === currentSlide);
        });
        dots.forEach(function (dot, i) {
            const active = i === currentSlide;
            dot.classList.toggle('is-active', active);
            dot.setAttribute('aria-pressed', String(active));
        });
    }

    function restartTimer() {
        clearInterval(timer);
        timer = null;
        if (!document.hidden && !hovering && !focused && slides.length > 1) {
            timer = setInterval(function () {
                showSlide(currentSlide + 1);
            }, slideDuration);
        }
    }

    previousButton.addEventListener('click', function () {
        showSlide(currentSlide - 1);
        restartTimer();
    });
    nextButton.addEventListener('click', function () {
        showSlide(currentSlide + 1);
        restartTimer();
    });
    dots.forEach(function (dot) {
        dot.addEventListener('click', function () {
            showSlide(Number(dot.dataset.slide));
            restartTimer();
        });
    });

    // Pause on hover or keyboard focus without a visible play/pause icon.
    hero.addEventListener('mouseenter', function () {
        hovering = true;
        restartTimer();
    });
    hero.addEventListener('mouseleave', function () {
        hovering = false;
        restartTimer();
    });
    hero.addEventListener('focusin', function () {
        focused = true;
        restartTimer();
    });
    hero.addEventListener('focusout', function (event) {
        focused = hero.contains(event.relatedTarget);
        restartTimer();
    });
    document.addEventListener('visibilitychange', restartTimer);
    showSlide(0);
    restartTimer();
})();
</script>


<script>
(function () {
    if (!('IntersectionObserver' in window) ||
        window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;

    const observer = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
            if (entry.isIntersecting) {
                entry.target.classList.add('pt-visible');
            } else {
                // Reset only after leaving the viewport buffer.
                // Re-entering from either direction plays the animation again.
                entry.target.classList.remove('pt-visible');
            }
        });
    }, { threshold: 0, rootMargin: '40px 0px 40px 0px' });

    function reveal(selector, x, y, stagger) {
        document.querySelectorAll(selector).forEach(function (element, index) {
            element.style.setProperty('--pt-x', x + 'px');
            element.style.setProperty('--pt-y', y + 'px');
            element.style.setProperty('--pt-delay', Math.min(index % 3 * stagger, 240) + 'ms');
            element.classList.add('pt-reveal');
            observer.observe(element);
        });
    }

    reveal('.feature-item', 0, 28, 100);
    reveal('.about-text', -28, 0, 0);
    reveal('.about-image', 28, 0, 0);
    reveal('.luxury-section-heading', 0, 28, 0);
    reveal('#servicesGrid .service-card', 0, 36, 120);
    reveal('#offerGrid .offer-card', 0, 36, 120);
    reveal('.appointment-photo', -28, 0, 0);
    reveal('.appointment-content', 28, 0, 0);
    reveal('#pt-feedback-reveal .section-title, #ratingsGrid', 0, 28, 0);
    reveal('.contact-heading', 0, 28, 0);
    reveal('#contact .info-card', 0, 28, 100);
    reveal('#contact .contact-cta', 0, 28, 0);
    reveal('footer', 0, 20, 0);
})();
</script>

</body>
</html>
