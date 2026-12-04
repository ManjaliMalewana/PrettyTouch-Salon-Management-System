
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<style>

    /* ====================================
       PRETTYTOUCH - LUXURY FOOTER
       ==================================== */

    #luxury-footer {
        background: #30211C;
        color: #D5C5BC;
        padding: 75px 0 0;
        position: relative;
    }

    #luxury-footer .footer-container {
        display: grid;

        grid-template-columns:
            1.4fr 0.8fr 1fr 1fr;

        gap: 45px;
        margin-bottom: 50px;
    }


    /* Brand Identity */

    .footer-brand {
        display: inline-block;
        text-decoration: none;
        margin-bottom: 20px;
    }

    .footer-brand-name {
        display: block;

        font-family: Georgia, serif;
        font-size: 38px;
        font-weight: 400;
        letter-spacing: -1px;

        color: #EBD9C9;
    }

    .footer-brand-dot {
        color: #A65D75;
    }

    .footer-brand-caption {
        display: block;

        color: #C9A78C;

        font-size: 9px;
        font-weight: 500;
        letter-spacing: 3px;

        margin-top: 6px;
    }

    #luxury-footer .footer-brand:hover {
        text-decoration: none;
    }

    .footer-brand-description {
        font-size: 13px;
        line-height: 1.9;
        color: #D5C5BC;
        max-width: 320px;
    }


    /* Footer Section Headings */

    #luxury-footer .footer-col h3 {
        font-family: Georgia, serif;
        font-size: 22px;
        font-weight: 400;

        color: #EBD9C9;

        margin-bottom: 25px;
        padding-bottom: 14px;

        position: relative;
    }

    #luxury-footer .footer-col h3:after {
        content: '';

        position: absolute;
        bottom: 0;
        left: 0;

        width: 35px;
        height: 1px;

        background: #C9A78C;
    }


    /* Footer Navigation */

    #luxury-footer .footer-col ul {
        list-style: none;
        padding: 0;
        margin: 0;
    }

    #luxury-footer .footer-col ul li {
        margin-bottom: 14px;
    }

    #luxury-footer .footer-col ul li a {
        color: #D5C5BC;

        font-size: 13px;
        font-weight: 400;

        text-decoration: none;

        transition: all 0.3s ease;
    }

    #luxury-footer .footer-col ul li a:hover {
        color: #EBD9C9;
        transform: translateX(5px);
    }


    /* Contact Details */

    .footer-contact-item {
        display: flex;
        align-items: flex-start;
        gap: 12px;

        margin-bottom: 18px;
    }

    .footer-contact-item i {
        color: #C9A78C;
        font-size: 15px;
        margin-top: 4px;
        flex-shrink: 0;
    }

    .footer-contact-item p,
    .footer-contact-item a {
        color: #D5C5BC;

        font-size: 13px;
        line-height: 1.8;

        margin: 0;
        text-decoration: none;

        overflow-wrap: anywhere;
    }

    .footer-contact-item a:hover {
        color: #EBD9C9;
    }


    /* Opening Hours */

    .footer-opening-hours {
        font-size: 13px;
        line-height: 1.9;

        color: #D5C5BC;
        margin-bottom: 25px;
    }

    .footer-opening-hours strong {
        color: #EBD9C9;
        font-weight: 500;
    }


    /* Appointment Button */

    .footer-book-button {
        display: inline-block;

        padding: 15px 20px;

        background: transparent;
        color: #EBD9C9;

        border: 1px solid #C9A78C;
        border-radius: 3px;

        font-size: 10px;
        font-weight: 600;
        letter-spacing: 1.5px;

        text-align: center;
        text-decoration: none;

        transition: all 0.3s ease;
    }

    .footer-book-button:hover {
        background: #EBD9C9;
        color: #30211C;

        text-decoration: none;
        transform: translateY(-3px);
    }


    /* Bottom Copyright Section */

    #luxury-footer .footer-bottom {
        display: flex;
        align-items: center;
        justify-content: space-between;

        flex-wrap: wrap;
        gap: 15px;

        border-top:
            1px solid rgba(235, 217, 201, 0.18);

        padding: 25px 0;

        font-size: 11px;
        color: #C9A78C;
    }

    #luxury-footer .footer-bottom p {
        margin: 0;
        color: #C9A78C;
        font-size: 11px;
    }

    .footer-love i {
        color: #A65D75;
        margin: 0 3px;
    }


    /* Back To Top Button */

    .footer-back-top {
        display: inline-flex;
        align-items: center;
        gap: 8px;

        color: #EBD9C9;

        font-size: 11px;
        text-decoration: none;

        transition: color 0.3s ease;
    }

    .footer-back-top:hover {
        color: #FFFFFF;
        text-decoration: none;
    }


    /* ====================================
       RESPONSIVE FOOTER
       ==================================== */

    @media (max-width: 1100px) {

        #luxury-footer .footer-container {

            grid-template-columns:
                repeat(2, minmax(0, 1fr));

            gap: 40px;
        }
    }

    @media (max-width: 600px) {

        #luxury-footer {
            padding-top: 50px;
        }

        #luxury-footer .footer-container {

            grid-template-columns: 1fr;

            gap: 35px;
            margin-bottom: 35px;
        }

        .footer-brand-name {
            font-size: 34px;
        }

        #luxury-footer .footer-bottom {
            flex-direction: column;
            text-align: center;
        }
    }

    @media (prefers-reduced-motion: reduce) {

        #luxury-footer a {
            transition: none;
        }
    }

</style>


<!-- ====================================
     PRETTYTOUCH LUXURY FOOTER
     ==================================== -->

<footer id="luxury-footer">

    <div class="container">

        <div class="footer-container">


            <!-- BRAND INFORMATION -->

            <div class="footer-col">

                <a href="<%=request.getContextPath()%>/index.jsp#home"
                   class="footer-brand">

                    <span class="footer-brand-name">

                        PrettyTouch<span class="footer-brand-dot">.</span>

                    </span>

                    <span class="footer-brand-caption">

                        BEAUTY &amp; WELLNESS

                    </span>

                </a>

                <p class="footer-brand-description">

                    Your sanctuary for beauty, confidence
                    and everyday elegance.

                    Discover personalized beauty treatments,
                    exceptional styling and moments of
                    relaxation designed just for you.

                </p>

                <p class="footer-brand-description">

                    Beautifully, effortlessly, you.

                </p>

            </div>


            <!-- QUICK LINKS -->

            <div class="footer-col">

                <h3>Explore</h3>

                <ul>

                    <li>
                        <a href="<%=request.getContextPath()%>/index.jsp#home">
                            Home
                        </a>
                    </li>

                    <li>
                        <a href="<%=request.getContextPath()%>/index.jsp#about">
                            Our Story
                        </a>
                    </li>

                    <li>
                        <a href="<%=request.getContextPath()%>/index.jsp#services">
                            Signature Services
                        </a>
                    </li>

                    <li>
                        <a href="<%=request.getContextPath()%>/index.jsp#offersPage">
                            Exclusive Offers
                        </a>
                    </li>

                    <li>
                        <a href="<%=request.getContextPath()%>/appointment/createAppointment.jsp">
                            Book an Appointment
                        </a>
                    </li>

                </ul>

            </div>


            <!-- CONTACT INFORMATION -->

            <div class="footer-col">

                <h3>Get in Touch</h3>

                <div class="footer-contact-item">

                    <i class="fas fa-map-marker-alt"></i>

                    <p>
                        123 Beauty Street,<br>
                        Hansi Town, HS 12345
                    </p>

                </div>

                <div class="footer-contact-item">

                    <i class="fas fa-phone"></i>

                    <p>(123) 456-7890</p>

                </div>

                <div class="footer-contact-item">

                    <i class="fas fa-envelope"></i>

                    <p>info@prettytouch.com</p>

                </div>

            </div>


            <!-- OPENING HOURS -->

            <div class="footer-col">

                <h3>Visit Our Salon</h3>

                <div class="footer-opening-hours">

                    <p>

                        <strong>Monday - Sunday</strong>

                        <br>

                        9:00 AM - 7:00 PM

                    </p>

                    <p>

                        Make time for yourself.
                        Your next beauty moment awaits.

                    </p>

                </div>

                <a href="<%=request.getContextPath()%>/appointment/createAppointment.jsp"
                   class="footer-book-button">

                    RESERVE YOUR MOMENT

                </a>

            </div>

        </div>


        <!-- COPYRIGHT -->

        <div class="footer-bottom">

            <p>

                &copy; <%=java.time.Year.now().getValue()%>
                PrettyTouch. All Rights Reserved.

            </p>

            <p class="footer-love">

                Designed with

                <i class="fas fa-heart"></i>

                for your beauty.

            </p>

            <a href="<%=request.getContextPath()%>/index.jsp#home"
               class="footer-back-top">

                Back to Home

                <i class="fas fa-arrow-up"></i>

            </a>

        </div>

    </div>

</footer>
