<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.janani.prettytouch.model.UserModel" %>
<%@ page import="com.janani.prettytouch.constVar.GlobalConst" %>

<link rel="icon" type="image/png" href="<%=request.getContextPath()%>/images/favicon.png?v=1">
<link rel="stylesheet"
      href="<%=request.getContextPath()%>/css/bootstrap/css/bootstrap.min.css">


<link rel="stylesheet"
      href="<%=request.getContextPath()%>/css/master.css">


<link rel="stylesheet"
      href="<%=request.getContextPath()%>/css/fontawesome/css/all.min.css">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
      rel="stylesheet">

<script src="<%=request.getContextPath()%>/js/jQuery/jquery-3.7.1.min.js"></script>

<script src="<%=request.getContextPath()%>/css/bootstrap/js/bootstrap.min.js"></script>

<%
    UserModel logUser =
        (UserModel) session.getAttribute("user");

    String contextPath =
        request.getContextPath();

    String pathUrl =
        request.getRequestURI().contains("index.jsp") ||
        request.getRequestURI().equalsIgnoreCase(contextPath + "/")
        ? ""
        : contextPath + "/index.jsp";

    boolean isCustomer =
        logUser != null &&
        GlobalConst.USER_TYPE_USER.equalsIgnoreCase(
            logUser.getRole()
        );

    boolean isAdmin =
        logUser != null &&
        GlobalConst.USER_TYPE_ADMIN.equalsIgnoreCase(
            logUser.getRole()
        );
%>

<style>

    /* ====================================
       PRETTYTOUCH LUXURY NAVIGATION
       ==================================== */

    #luxury-header {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;

        background: rgba(255, 250, 245, 0.98);

        border-bottom: 1px solid #EBD9C9;

        box-shadow:
            0 4px 25px rgba(60, 41, 34, 0.06);

        z-index: 1000;
    }

    #luxury-header .header-container {
        max-width: 1500px;
        width: 100%;

        padding: 18px 30px;
        margin: auto;

        display: flex;
        align-items: center;
        justify-content: space-between;

        gap: 25px;
    }


    /* Brand Logo */

    .luxury-brand {
        display: flex;
        flex-direction: column;

        flex-shrink: 0;

        text-decoration: none;
    }

    .luxury-brand:hover {
        text-decoration: none;
    }

    .brand-name {
        font-family: Georgia, serif;
        font-size: 30px;
        font-weight: 400;

        line-height: 1.2;
        letter-spacing: -1px;

        color: #3C2922;
    }

    .brand-dot {
        color: #A65D75;
    }

    .brand-caption {
        font-size: 8px;
        font-weight: 500;
        letter-spacing: 3px;
        color: #92796B;

        margin-top: 5px;
    }


    /* Navigation Links */

    #luxury-header #nav-menu {
        display: flex;
        align-items: center;
        flex-wrap: wrap;

        gap: 20px;

        margin: 0;
        padding: 0;
    }

    #luxury-header #nav-menu > li {
        margin: 0;
        position: relative;
    }

    #luxury-header #nav-menu > li > a {
        color: #3C2922;

        font-size: 12px;
        font-weight: 500;

        text-decoration: none;
        white-space: nowrap;

        transition: color 0.3s ease;
    }

    #luxury-header #nav-menu > li > a:hover {
        color: #A65D75;
    }


    /* Book Appointment Button */

    #luxury-header #nav-menu .nav-booking {
        display: inline-block;

        padding: 13px 20px;

        background: #3C2922;
        border: 1px solid #3C2922;

        color: #FFFFFF;

        font-size: 10px;
        font-weight: 600;
        letter-spacing: 1.5px;

        border-radius: 3px;

        transition: all 0.3s ease;
    }

    #luxury-header #nav-menu .nav-booking:hover {
        background: #A65D75;
        border-color: #A65D75;
        color: #FFFFFF;
    }


    /* Login and Logout */

    #luxury-header #nav-menu .nav-account {
        display: inline-flex;
        align-items: center;
        gap: 7px;

        color: #A65D75;

        font-weight: 600;
    }


    /* Admin Dropdown */

    #luxury-header .dropdown-menu {
        background: #FFFAF5;

        border: 1px solid #EBD9C9;
        border-radius: 8px;

        min-width: 235px;

        padding: 12px;

        left: auto;
        right: 0;

        box-shadow:
            0 12px 35px rgba(60, 41, 34, 0.12);
    }

    #luxury-header .dropdown-menu li {
        padding: 0;
        margin: 0;
    }

    #luxury-header .dropdown-menu li a {
        display: block;

        padding: 11px 12px;

        font-size: 12px;
        color: #3C2922;

        border-radius: 4px;

        text-decoration: none;
    }

    #luxury-header .dropdown-menu li a:hover {
        background: #F3E4DC;
        color: #A65D75;
    }

    #luxury-header .dropdown.open > .dropdown-menu {
        display: block;
    }


    /* Mobile Menu */

    #luxury-header .mobile-menu {
        display: none;

        border: none;
        background: transparent;

        color: #3C2922;
        font-size: 24px;

        cursor: pointer;
    }


    /* ====================================
       LUXURY LOGIN MODAL
       ==================================== */

    #login-modal {
        display: none;

        position: fixed;
        inset: 0;

        width: 100%;
        height: 100%;

        background:
            rgba(35, 24, 20, 0.70);

        overflow-y: auto;

        z-index: 3000;
    }

    #login-modal .modal-content {
        position: relative;

        display: grid;
        grid-template-columns: 0.9fr 1fr;

        width: 92%;
        max-width: 900px;

        padding: 0;
        margin: 7vh auto;

        background: #FFFAF5;

        border: none;
        border-radius: 16px;

        overflow: hidden;

        box-shadow:
            0 25px 80px rgba(0, 0, 0, 0.25);

        animation: luxuryLoginIn 0.4s ease;
    }

    @keyframes luxuryLoginIn {
        from {
            opacity: 0;
            transform: translateY(20px);
        }

        to {
            opacity: 1;
            transform: translateY(0);
        }
    }


    /* Login Photography */

    .luxury-login-photo {
        min-height: 550px;
        position: relative;

        background:
            linear-gradient(
                transparent 45%,
                rgba(60, 41, 34, 0.65)
            ),
            url('<%=contextPath%>/images/beauty.jpg');

        background-size: cover;
        background-position: center;
    }

    .login-photo-caption {
        position: absolute;

        left: 30px;
        right: 30px;
        bottom: 35px;

        color: #FFFFFF;
    }

    .login-photo-caption h3 {
        font-family: Georgia, serif;

        font-size: 35px;
        font-weight: 400;

        line-height: 1.2;
        margin-bottom: 12px;

        color: #FFFFFF;
    }

    .login-photo-caption p {
        font-size: 12px;
        letter-spacing: 2px;
        color: #F5E8DF;
    }


    /* Login Form Content */

    #login-modal .login-form {
        padding: 55px 35px 40px;
    }

    .login-eyebrow {
        display: block;

        font-size: 10px;
        letter-spacing: 3px;
        font-weight: 600;

        color: #A65D75;

        margin-bottom: 14px;
    }

    #login-modal .login-form h2 {
        font-family: Georgia, serif;

        font-size: 39px;
        font-weight: 400;

        text-align: left;

        color: #3C2922;

        margin-bottom: 10px;
    }

    .login-description {
        color: #92796B;

        font-size: 13px;
        line-height: 1.7;

        margin-bottom: 30px;
    }

    #login-modal .form-group {
        margin-bottom: 22px;
    }

    #login-modal .form-group label {
        font-size: 12px;
        font-weight: 500;

        color: #3C2922;

        margin-bottom: 9px;
    }

    #login-modal .form-group input {
        width: 100%;

        padding: 14px;

        background: #FFFFFF;

        border: 1px solid #DDCFC5;
        border-radius: 5px;

        color: #3C2922;

        font-size: 13px;

        transition: all 0.3s ease;
    }

    #login-modal .form-group input:focus {
        border-color: #A65D75;
        outline: none;

        box-shadow:
            0 0 0 3px rgba(166, 93, 117, 0.10);
    }


    /* Show and Hide Password */

    .password-wrapper {
        position: relative;
    }

    #login-modal #password {
        padding-right: 45px;
    }

    #toggle-password {
        position: absolute;
        top: 50%;
        right: 14px;

        transform: translateY(-50%);

        border: none;
        background: transparent;

        color: #92796B;
        cursor: pointer;
    }


    /* Login Button */

    #login-modal .login-btn {
        width: 100%;

        padding: 15px;

        background: #3C2922;
        color: #FFFFFF;

        border: none;
        border-radius: 4px;

        font-size: 11px;
        font-weight: 600;
        letter-spacing: 2px;

        cursor: pointer;

        transition: all 0.3s ease;
    }

    #login-modal .login-btn:hover {
        background: #A65D75;
        color: #FFFFFF;
    }

    #login-modal .login-btn:disabled {
        opacity: 0.6;
        cursor: not-allowed;
    }


    /* Login Messages */

    #loginerror {
        display: none;

        background: #FCE8E8;
        border: 1px solid #EBC2C2;

        color: #A13A3A;

        padding: 12px;
        margin-bottom: 20px;

        font-size: 12px;
        line-height: 1.6;

        border-radius: 5px;
    }

    .login-success-message {
        background: #E8F3E9;
        color: #326B39;

        padding: 12px;
        margin-bottom: 20px;

        font-size: 12px;

        border-radius: 5px;
    }


    /* Create Account Link */

    #login-modal .signup-link {
        margin-top: 25px;

        text-align: center;

        font-size: 12px;
        color: #92796B;
    }

    #login-modal .signup-link a {
        color: #A65D75;
        font-weight: 600;
        text-decoration: none;
    }

    #login-modal .signup-link a:hover {
        text-decoration: underline;
    }


    /* Modal Close Button */

    #login-modal .close-login {
        position: absolute;

        top: 15px;
        right: 18px;

        background: transparent;
        border: none;

        color: #3C2922;

        font-size: 28px;
        cursor: pointer;

        z-index: 2;
    }


    /* ====================================
       RESPONSIVE NAVIGATION
       ==================================== */

    @media (max-width: 1150px) {

        #luxury-header .header-container {
            padding: 15px 20px;
        }

        #luxury-header .mobile-menu {
            display: block;
        }

        #luxury-header #nav-menu {
            position: absolute;

            top: 100%;
            left: 0;

            display: none;

            width: 100%;
            height: auto;
            max-height: calc(100vh - 90px);

            overflow-y: auto;

            flex-direction: column;
            flex-wrap: nowrap;
            align-items: stretch;

            padding: 20px 30px;

            background: #FFFAF5;

            border-top: 1px solid #EBD9C9;

            gap: 0;

            box-shadow:
                0 15px 30px rgba(60, 41, 34, 0.10);
        }

        #luxury-header #nav-menu.active {
            display: flex;
        }

        #luxury-header #nav-menu > li {
            padding: 12px 0;
        }

        #luxury-header #nav-menu > li > a {
            display: block;
        }

        #luxury-header .dropdown-menu {
            position: static;

            width: 100%;

            box-shadow: none;
            margin-top: 12px;
        }

        #luxury-header .dropdown:not(.open)
        > .dropdown-menu {
            display: none;
        }
    }

    @media (max-width: 700px) {

        #login-modal .modal-content {
            grid-template-columns: 1fr;

            max-width: 430px;
            margin: 20px auto;
        }

        .luxury-login-photo {
            min-height: 210px;
            background-position: center 30%;
        }

        .login-photo-caption {
            bottom: 20px;
            left: 20px;
        }

        .login-photo-caption h3 {
            font-size: 25px;
        }

        #login-modal .login-form {
            padding: 30px 25px;
        }

        #login-modal .login-form h2 {
            font-size: 32px;
        }

        #login-modal .close-login {
            color: #FFFFFF;
            background: rgba(60, 41, 34, 0.6);

            width: 35px;
            height: 35px;

            border-radius: 50%;
            line-height: 1;
        }
    }

    @media (prefers-reduced-motion: reduce) {

        #login-modal .modal-content {
            animation: none;
        }
    }


    /* Boutique navigation â€” header only */
    #luxury-header {
        background: #FFFAF5;
        border-bottom: 2px solid #D8B99A;
    }
    #luxury-header .header-container {
        max-width: 1800px;
        padding: 15px 4%;
        gap: 30px;
    }
    #luxury-header .brand-name { font-size: 42px; line-height: 1.05; }
    #luxury-header .brand-caption { font-size: 10px; letter-spacing: 3.5px; }
    #luxury-header #nav-menu { list-style: none; gap: 15px; }
    #luxury-header #nav-menu > li { list-style: none; }
    #luxury-header #nav-menu > li > a {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 9px;
        padding: 13px 12px;
        font-size: 16px;
        font-weight: 500;
        line-height: 1.4;
        position: relative;
        transition: color .25s ease, background .25s ease;
    }
    #luxury-header #nav-menu > li > a:not(.nav-account):not(.nav-booking)::after {
        content: '';
        position: absolute;
        bottom: 5px;
        left: 12px;
        right: 12px;
        height: 2px;
        background: #B89570;
        transform: scaleX(0);
        transition: transform .25s ease;
    }
    #luxury-header #nav-menu > li > a:hover { color: #834459; }
    #luxury-header #nav-menu > li > a:hover::after,
    #luxury-header #nav-menu > li > a.nav-current::after { transform: scaleX(1); }
    #luxury-header #nav-menu > li > a:focus-visible {
        outline: 2px solid #A65D75;
        outline-offset: 3px;
    }
    #luxury-header #nav-menu > li > a.nav-account {
        background: #F0DDE2;
        border: 1px solid #CBA3AE;
        color: #71384A;
        padding: 13px 23px;
        border-radius: 999px;
        font-weight: 600;
    }
    #luxury-header #nav-menu > li > a.nav-account:hover {
        background: #E6C8D1;
        color: #71384A;
    }
    #luxury-header #nav-menu > li > a.nav-booking {
        background: #3C2922;
        border: 1px solid #3C2922;
        color: #FFFAF5;
        padding: 15px 27px;
        font-size: 16px;
        font-weight: 600;
        letter-spacing: .3px;
        border-radius: 999px;
        box-shadow: 0 5px 14px rgba(60,41,34,.15);
    }
    #luxury-header #nav-menu > li > a.nav-booking:hover {
        background: #68483B;
        border-color: #68483B;
        color: #FFFAF5;
    }
    #luxury-header .mobile-menu {
        width: 46px;
        height: 46px;
        border: 1px solid #D8B99A;
        border-radius: 50%;
        font-size: 21px;
    }
    @media (min-width: 1151px) and (max-width: 1500px) {
        #luxury-header .header-container { padding: 15px 2%; gap: 16px; }
        #luxury-header #nav-menu { gap: 5px; }
        #luxury-header #nav-menu > li > a { padding: 12px 8px; }
        #luxury-header #nav-menu > li > a.nav-account,
        #luxury-header #nav-menu > li > a.nav-booking { padding: 12px 16px; }
    }
    @media (max-width: 1150px) {
        #luxury-header .header-container { padding: 12px 20px; }
        #luxury-header .brand-name { font-size: 34px; }
        #luxury-header .brand-caption { font-size: 9px; }
        #luxury-header #nav-menu { gap: 4px; }
        #luxury-header #nav-menu > li { padding: 3px 0; }
        #luxury-header #nav-menu > li > a {
            display: flex;
            justify-content: flex-start;
            width: 100%;
            box-sizing: border-box;
        }
        #luxury-header #nav-menu > li > a.nav-account,
        #luxury-header #nav-menu > li > a.nav-booking { justify-content: center; }
    }
    @media (prefers-reduced-motion: reduce) {
        #luxury-header #nav-menu > li > a,
        #luxury-header #nav-menu > li > a::after { transition: none; }
    }

</style>


<!-- ====================================
     LUXURY NAVIGATION BAR
     ==================================== -->

<header id="luxury-header">

    <div class="header-container">

        <!-- BRAND -->

        <a href="<%=pathUrl%>#home"
           class="luxury-brand">

            <span class="brand-name">

                PrettyTouch<span class="brand-dot">.</span>

            </span>

            <span class="brand-caption">

                BEAUTY &amp; WELLNESS

            </span>

        </a>


        <!-- NAVIGATION -->

        <nav aria-label="Main navigation">

            <ul id="nav-menu">

                <li>
                    <a href="<%=pathUrl%>#home">
                        Home
                    </a>
                </li>

                <li>
                    <a href="<%=pathUrl%>#about">
                        About
                    </a>
                </li>

                <li>
                    <a href="<%=pathUrl%>#services">
                        Services
                    </a>
                </li>

                <li>
                    <a href="<%=pathUrl%>#offersPage">
                        Offers
                    </a>
                </li>


                <!-- CUSTOMER NAVIGATION -->

                <% if (isCustomer) { %>

                <li>
                    <a href="<%=contextPath%>/feedback/createFeedback.jsp">
                        Feedback
                    </a>
                </li>

                <li>
                    <a href="<%=contextPath%>/user/signUp.jsp">
                        My Profile
                    </a>
                </li>

                <li>
                    <a href="<%=contextPath%>/appointment/appointments.jsp">
                        My Appointments
                    </a>
                </li>

                <% } %>


                <!-- ADMIN NAVIGATION -->

                <% if (isAdmin) { %>

                <li class="dropdown" id="admin-dropdown">

                    <a href="#"
                       id="admin-toggle"
                       aria-expanded="false">

                        Admin Panel

                        <i class="fas fa-chevron-down"></i>

                    </a>

                    <ul class="dropdown-menu">

                        <li>
                            <a href="<%=contextPath%>/appointment/createAppointment.jsp">
                                Create Appointment
                            </a>
                        </li>

                        <li>
                            <a href="<%=contextPath%>/appointment/appointments.jsp">
                                Manage Appointments
                            </a>
                        </li>

                        <li>
                            <a href="<%=contextPath%>/payment/payment.jsp">
                                Payments
                            </a>
                        </li>

                        <li>
                            <a href="<%=contextPath%>/payment/report.jsp">
                                Payment Reports
                            </a>
                        </li>

                        <li>
                            <a href="<%=contextPath%>/user/userManage.jsp">
                                Manage Users
                            </a>
                        </li>

                        <li>
                            <a href="<%=contextPath%>/user/signUp.jsp">
                                Create User
                            </a>
                        </li>

                        <li>
                            <a href="<%=contextPath%>/services/serviceManage.jsp">
                                Manage Services
                            </a>
                        </li>

                        <li>
                            <a href="<%=contextPath%>/services/createService.jsp">
                                Create Service
                            </a>
                        </li>

                        <li>
                            <a href="<%=contextPath%>/feedback/manageFeedback.jsp">
                                Manage Reviews
                            </a>
                        </li>

                    </ul>

                </li>

                <% } %>


                <!-- LOGIN / LOGOUT -->

                <% if (logUser == null) { %>

                <li>

                    <a href="#"
                       id="login-btn"
                       class="nav-account">

                        <i class="far fa-user"></i>

                        Login

                    </a>

                </li>

                <% } else { %>

                <li>

                    <a href="<%=contextPath%>/user/logout"
                       class="nav-account">

                        <i class="fas fa-sign-out-alt"></i>

                        Logout

                    </a>

                </li>

                <% } %>


                <!-- BOOKING BUTTON -->

                <li>

                    <a href="<%=contextPath%>/appointment/createAppointment.jsp"
                       id="booking-link"
                       class="nav-booking">

                        Book Now <i class="fas fa-arrow-right" aria-hidden="true"></i>

                    </a>

                </li>

            </ul>

        </nav>


        <!-- MOBILE MENU BUTTON -->

        <button type="button"
                class="mobile-menu"
                id="mobile-menu"
                aria-label="Toggle navigation"
                aria-controls="nav-menu"
                aria-expanded="false">

            <i class="fas fa-bars"></i>

        </button>

    </div>

</header>


<!-- ====================================
     LUXURY LOGIN WINDOW
     ==================================== -->

<% if (logUser == null) { %>

<div id="login-modal"
     class="modal"
     role="dialog"
     aria-modal="true"
     aria-labelledby="login-heading">

    <div class="modal-content">

        <button type="button"
                class="close-login"
                id="close-login"
                aria-label="Close login">

            &times;

        </button>


        <!-- BEAUTY PHOTOGRAPH -->

        <div class="luxury-login-photo">

            <div class="login-photo-caption">

                <h3>
                    Beautifully,<br>
                    effortlessly, you.
                </h3>

                <p>THE PRETTYTOUCH EXPERIENCE</p>

            </div>

        </div>


        <!-- LOGIN FORM -->

        <div class="login-form">

            <span class="login-eyebrow">

                YOUR BEAUTY JOURNEY

            </span>

            <h2 id="login-heading">Welcome back.</h2>

            <p class="login-description">

                Sign in to your PrettyTouch account
                and continue your beauty journey.

            </p>


            <!-- ERROR MESSAGE -->

            <div id="loginerror"
                 role="alert">
            </div>


            <!-- REGISTRATION SUCCESS -->

            <% if ("true".equalsIgnoreCase(
                    request.getParameter("login"))) { %>

                <div class="login-success-message">

                    Your account has been created
                    successfully. Please sign in.

                </div>

            <% } %>


            <form id="login-form"
                  method="post"
                  action="<%=contextPath%>/user/login">

                <div class="form-group">

                    <label for="username">

                        Username

                    </label>

                    <input type="text"
                           id="username"
                           name="username"
                           placeholder="Enter your username"
                           autocomplete="username"
                           required>

                </div>


                <div class="form-group">

                    <label for="password">

                        Password

                    </label>

                    <div class="password-wrapper">

                        <input type="password"
                               id="password"
                               name="password"
                               placeholder="Enter your password"
                               autocomplete="current-password"
                               required>

                        <button type="button"
                                id="toggle-password"
                                aria-label="Show password">

                            <i class="far fa-eye"></i>

                        </button>

                    </div>

                </div>


                <button type="submit"
                        class="btn login-btn"
                        id="login-submit">

                    SIGN IN

                </button>


                <div class="signup-link">

                    New to PrettyTouch?

                    <a href="<%=contextPath%>/user/signUp.jsp"
                       id="signup-link">

                        Create an account

                    </a>

                </div>

            </form>

        </div>

    </div>

</div>

<% } %>


<!-- ====================================
     NAVIGATION AND LOGIN JAVASCRIPT
     ==================================== -->

<script>

(function () {

    /* Mobile Navigation */

    const mobileMenuBtn =
        document.getElementById('mobile-menu');

    const navMenu =
        document.getElementById('nav-menu');

    function closeMobileMenu() {

        navMenu.classList.remove('active');

        mobileMenuBtn.innerHTML =
            '<i class="fas fa-bars"></i>';

        mobileMenuBtn.setAttribute(
            'aria-expanded', 'false'
        );
    }

    if (mobileMenuBtn && navMenu) {

        mobileMenuBtn.addEventListener(
            'click', function () {

                const isOpen =
                    navMenu.classList.toggle('active');

                mobileMenuBtn.innerHTML =
                    isOpen
                    ? '<i class="fas fa-times"></i>'
                    : '<i class="fas fa-bars"></i>';

                mobileMenuBtn.setAttribute(
                    'aria-expanded',
                    String(isOpen)
                );
            }
        );

        navMenu.querySelectorAll('a')
            .forEach(function (link) {

                link.addEventListener(
                    'click', function () {

                        if (link.id !== 'admin-toggle') {
                            closeMobileMenu();
                        }
                    }
                );

            });
    }



    /* Highlight the current homepage section without altering navigation URLs. */
    const sectionLinks = Array.from(document.querySelectorAll(
        '#luxury-header #nav-menu > li > a[href*="#"]'
    )).filter(function (link) {
        return ['#home', '#about', '#services', '#offersPage'].includes(link.hash)
            && link.pathname === window.location.pathname
            && document.getElementById(link.hash.substring(1));
    });
    function updateNavigationHighlight() {
        let current = null;
        const header = document.getElementById('luxury-header');
        const threshold = (header ? header.offsetHeight : 80) + 40;
        sectionLinks.forEach(function (link) {
            const section = document.getElementById(link.hash.substring(1));
            if (section && section.getBoundingClientRect().top <= threshold) {
                current = link;
            }
        });
        sectionLinks.forEach(function (link) {
            link.classList.toggle('nav-current', link === current);
            if (link === current) link.setAttribute('aria-current', 'location');
            else link.removeAttribute('aria-current');
        });
    }
    if (sectionLinks.length) {
        window.addEventListener('scroll', updateNavigationHighlight, {passive: true});
        window.addEventListener('resize', updateNavigationHighlight);
        window.addEventListener('hashchange', updateNavigationHighlight);
        updateNavigationHighlight();
    }

    /* Admin Dropdown */

    const adminToggle =
        document.getElementById('admin-toggle');

    const adminDropdown =
        document.getElementById('admin-dropdown');

    if (adminToggle && adminDropdown) {

        adminToggle.addEventListener(
            'click', function (event) {

                event.preventDefault();

                const isOpen =
                    adminDropdown.classList.toggle('open');

                adminToggle.setAttribute(
                    'aria-expanded',
                    String(isOpen)
                );
            }
        );

        document.addEventListener(
            'click', function (event) {

                if (!adminDropdown.contains(event.target)) {

                    adminDropdown.classList.remove('open');

                    adminToggle.setAttribute(
                        'aria-expanded', 'false'
                    );
                }
            }
        );
    }


    /* Login Elements */

    const loginBtn =
        document.getElementById('login-btn');

    const loginModal =
        document.getElementById('login-modal');

    const closeLogin =
        document.getElementById('close-login');

    const loginForm =
        document.getElementById('login-form');

    const usernameInput =
        document.getElementById('username');

    const passwordInput =
        document.getElementById('password');

    const togglePassword =
        document.getElementById('toggle-password');

    const errorBox =
        document.getElementById('loginerror');

    const submitButton =
        document.getElementById('login-submit');


    /* Open Login Window */

    function openLoginModal() {

        if (!loginModal) {
            return;
        }

        loginModal.style.display = 'block';

        document.body.style.overflow = 'hidden';

        if (usernameInput) {
            usernameInput.focus();
        }
    }


    /* Close Login Window */

    function closeLoginModal() {

        if (!loginModal) {
            return;
        }

        loginModal.style.display = 'none';

        document.body.style.overflow = '';

        if (loginBtn) {
            loginBtn.focus();
        }
    }


    if (loginBtn && loginModal) {

        loginBtn.addEventListener(
            'click', function (event) {

                event.preventDefault();

                openLoginModal();
            }
        );
    }

    if (closeLogin) {

        closeLogin.addEventListener(
            'click', closeLoginModal
        );
    }

    if (loginModal) {

        window.addEventListener(
            'click', function (event) {

                if (event.target === loginModal) {
                    closeLoginModal();
                }
            }
        );

        document.addEventListener(
            'keydown', function (event) {

                if (event.key === 'Escape' &&
                    loginModal.style.display === 'block') {

                    closeLoginModal();
                }
            }
        );
    }


    /* Automatically Open Login */

    <% if (logUser == null &&
          (request.getRequestURI().contains(
              "/appointment/createAppointment.jsp"
           ) ||
           "true".equalsIgnoreCase(
              request.getParameter("login")
           ))) { %>

        openLoginModal();

    <% } %>


    /* Show / Hide Password */

    if (togglePassword && passwordInput) {

        togglePassword.addEventListener(
            'click', function () {

                const isHidden =
                    passwordInput.type === 'password';

                passwordInput.type =
                    isHidden ? 'text' : 'password';

                togglePassword.innerHTML =
                    isHidden
                    ? '<i class="far fa-eye-slash"></i>'
                    : '<i class="far fa-eye"></i>';

                togglePassword.setAttribute(
                    'aria-label',
                    isHidden
                    ? 'Hide password'
                    : 'Show password'
                );
            }
        );
    }


    /* Display Login Error */

    function showLoginError(message) {

        if (errorBox) {

            errorBox.textContent = message;

            errorBox.style.display = 'block';
        }
    }


    /* Login Form Submission */

    if (loginForm) {

        loginForm.addEventListener(
            'submit', function (event) {

                event.preventDefault();

                if (errorBox) {
                    errorBox.style.display = 'none';
                }

                submitButton.disabled = true;

                submitButton.textContent =
                    'SIGNING IN...';

                $.ajax({

                    url: '<%=contextPath%>/user/login',

                    type: 'POST',

                    data: {

                        username: usernameInput.value,

                        password: passwordInput.value
                    },

                    success: function (response) {

                        if (response &&
                            response.msg === "login success") {

                            window.location.reload();

                        } else {

                            showLoginError(

                                response && response.msg
                                ? response.msg
                                : 'Unable to sign in. Please try again.'

                            );
                        }
                    },

                    error: function (xhr, status, error) {

                        showLoginError(
                            'Unable to connect to the server. Please try again.'
                        );

                        console.error(
                            'Login request failed:',
                            status,
                            error
                        );
                    },

                    complete: function () {

                        submitButton.disabled = false;

                        submitButton.textContent =
                            'SIGN IN';
                    }

                });
            }
        );
    }

})();

</script>

