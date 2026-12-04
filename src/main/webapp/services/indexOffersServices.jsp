<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.janani.prettytouch.model.ServiceModel" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Locale" %>
<%@ page import="com.janani.prettytouch.services.ServiceService" %>
<%@ page import="com.janani.prettytouch.util.TypeConverter" %>

<%!
    private String getLuxuryImage(String serviceName) {
        String name = serviceName == null ? "" : serviceName.trim().toLowerCase(Locale.ROOT);

        switch (name) {
            case "hair styling": return "hair-styling.jpg";
            case "hair colouring": return "hair-colouring.jpg";
            case "facials":
            case "facial treatments": return "facial.jpg";
            case "manicure & pedicure": return "nails.jpg";
            case "professional makeup": return "makeup.jpg";
            case "bridal dressing": return "bridal-dressing.jpg";
            case "bridal package": return "bridal.jpg";
            case "spa day": return "spa.jpg";
            case "hair day": return "hair-day.jpg";
            default: return "beauty.jpg";
        }
    }

    private String escapeHtml(String value) {

        if (value == null) {
            return "";
        }

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    List<ServiceModel> offers =
        ServiceService.getInstance()
            .getServiceWithFilter(false, true);

    List<ServiceModel> services =
        ServiceService.getInstance()
            .getServiceWithFilter(true, false);

    String imagePath =
        request.getContextPath() + "/images/";
%>

<style>

    /* ====================================
       PRETTYTOUCH - LUXURY SERVICES
       ==================================== */

    #services.services,
    #offersPage.offers-page {
        padding: 90px 0;
        scroll-margin-top: 90px;
    }

    #services.services {
        background: #FFFAF5;
    }

    #offersPage.offers-page {
        background: #F3E8DF;
    }

    .luxury-section-heading {
        text-align: center;
        max-width: 700px;
        margin: 0 auto 50px;
    }

    .luxury-section-label {
        display: block;
        color: #A65D75;
        font-size: 12px;
        font-weight: 600;
        letter-spacing: 4px;
        text-transform: uppercase;
        margin-bottom: 15px;
    }

    .luxury-section-heading h2 {
        font-family: Georgia, serif;
        font-size: clamp(2rem, 4vw, 3.5rem);
        font-weight: 400;
        color: #3C2922;
        line-height: 1.2;
        margin-bottom: 20px;
    }

    .luxury-section-heading p {
        font-size: 15px;
        color: #80675E;
        line-height: 1.8;
    }


    /* ====================================
       SERVICE GRID
       ==================================== */

    #servicesGrid.services-grid {

        display: grid;

        grid-template-columns:
            repeat(3, minmax(0, 1fr));

        gap: 30px;
    }

    #servicesGrid .service-card {

        display: flex;
        flex-direction: column;

        background: #ffffff;
        border: 1px solid #EBDED4;
        border-radius: 14px;
        overflow: hidden;

        box-shadow:
            0 8px 30px rgba(60, 41, 34, 0.07);

        transition:
            transform 0.4s ease,
            box-shadow 0.4s ease;
    }

    #servicesGrid .service-card:hover {

        transform: translateY(-7px);

        box-shadow:
            0 18px 45px rgba(60, 41, 34, 0.14);
    }


    /* Service Photography */

    #servicesGrid .service-img {

        height: 330px;
        overflow: hidden;
        position: relative;
    }

    #servicesGrid .service-img img {

        width: 100%;
        height: 100%;

        object-fit: cover;
        object-position: center 35%;

        transition: transform 0.7s ease;
    }

    #servicesGrid .service-card:hover
    .service-img img {

        transform: scale(1.06);
    }

    .service-number {

        position: absolute;
        top: 18px;
        left: 18px;

        background: rgba(255, 250, 245, 0.94);

        padding: 9px 14px;

        color: #3C2922;

        font-size: 11px;
        font-weight: 600;
        letter-spacing: 2px;

        border-radius: 4px;
    }


    /* Service Card Content */

    #servicesGrid .service-content {

        flex: 1;

        display: flex;
        flex-direction: column;

        padding: 28px;
    }

    #servicesGrid .service-content h3 {

        font-family: Georgia, serif;

        font-size: 1.8rem;
        font-weight: 400;

        color: #3C2922;

        margin-bottom: 14px;
    }

    #servicesGrid .service-content p {

        color: #80675E;

        font-size: 14px;
        line-height: 1.8;

        margin-bottom: 25px;
    }

    .luxury-price-label {

        display: block;

        color: #92796B;

        font-size: 10px;
        letter-spacing: 2px;
        text-transform: uppercase;

        margin-top: auto;
        margin-bottom: 5px;
    }

    #servicesGrid .price {

        font-family: Georgia, serif;

        font-weight: 400;
        font-size: 1.6rem;

        color: #A65D75;

        margin-bottom: 22px;
    }


    /* Booking Button */

    .luxury-service-button {

        display: block;

        padding: 15px 20px;

        background: #3C2922;
        color: #ffffff;

        border: 1px solid #3C2922;
        border-radius: 4px;

        text-align: center;
        text-decoration: none;

        font-size: 11px;
        font-weight: 600;
        letter-spacing: 2px;

        transition: all 0.3s ease;
    }

    .luxury-service-button:hover {

        background: #A65D75;
        border-color: #A65D75;
        color: #ffffff;
    }


    /* ====================================
       SPECIAL OFFERS
       ==================================== */

    #offerGrid.offer-grid {

        display: grid;

        grid-template-columns:
            repeat(3, minmax(0, 1fr));
        margin: 0 auto;
        gap: 30px;
    }

    #offerGrid .offer-card {

        display: flex;
        flex-direction: column;

        background: #ffffff;

        border: 1px solid #EBD9C9;
        border-radius: 16px;

        overflow: hidden;

        box-shadow:
            0 10px 35px rgba(60, 41, 34, 0.08);

        transition: transform 0.4s ease;
    }

    #offerGrid .offer-card:hover {

        transform: translateY(-6px);
    }


    /* Offer Photography */

    .luxury-offer-image {

        height: 330px;
        position: relative;
        overflow: hidden;
    }

    .luxury-offer-image img {

        width: 100%;
        height: 100%;

        object-fit: cover;
        object-position: center 35%;

        transition: transform 0.7s ease;
    }

    #offerGrid .offer-card:hover
    .luxury-offer-image img {

        transform: scale(1.05);
    }

    .luxury-offer-badge {

        position: absolute;

        top: 20px;
        left: 20px;

        background: #EBD9C9;
        color: #3C2922;

        padding: 10px 18px;

        font-size: 10px;
        font-weight: 600;

        letter-spacing: 2px;

        border-radius: 3px;
    }


    /* Offer Content */

    #offerGrid .offer-card-header {

        background: #ffffff;
        color: #3C2922;

        text-align: left;

        font-family: Georgia, serif;
        font-size: 1.8rem;
        font-weight: 400;

        padding: 28px 28px 10px;
    }

    #offerGrid .offer-card-body {

        flex: 1;

        display: flex;
        flex-direction: column;

        padding: 15px 28px 0;
    }

    #offerGrid .offer-card-body ul {
        list-style: none;
        padding: 0;
        margin-bottom: 25px;
    }

    #offerGrid .offer-card-body ul li {

        position: relative;

        padding-left: 23px;
        margin-bottom: 12px;

        color: #80675E;

        font-size: 14px;
        line-height: 1.7;
    }

    #offerGrid .offer-card-body ul li:before {

        content: "\2713";

        font-family: Arial, sans-serif;

        color: #A65D75;

        position: absolute;
        left: 0;
    }


    /* Offer Prices */

    #offerGrid .offer-price {

        text-align: left;

        font-family: Georgia, serif;

        font-size: 1.8rem;
        font-weight: 400;

        color: #A65D75;

        margin-top: auto;
        margin-bottom: 20px;
    }

    #offerGrid .offer-price span {

        display: block;

        font-family: Arial, sans-serif;

        font-size: 13px;
        color: #92796B;

        text-decoration: line-through;

        margin-left: 0;
        margin-top: 7px;
    }

    #offerGrid .offer-link {

        padding: 0 28px 30px;

        margin-top: 0;
    }

    #offerGrid .offer-link a {

        background: #3C2922;
        color: #ffffff;

        padding: 16px 20px;

        display: block;

        border-radius: 4px;

        font-size: 11px;
        font-weight: 600;
        letter-spacing: 2px;

        text-decoration: none;

        transition: background 0.3s ease;
    }

    #offerGrid .offer-link a:hover {

        background: #A65D75;
        color: #ffffff;
        text-decoration: none;
    }


    /* Empty State */

    .luxury-empty {

        grid-column: 1 / -1;

        background: #ffffff;

        padding: 45px 20px;

        border: 1px solid #EBD9C9;
        border-radius: 12px;

        text-align: center;

        color: #80675E;
    }


    /* ====================================
       RESPONSIVE DESIGN
       ==================================== */

    @media (max-width: 992px) {

        #servicesGrid.services-grid,
        #offerGrid.offer-grid {

            grid-template-columns:
                repeat(2, minmax(0, 1fr));
        }

        #servicesGrid .service-img {

            height: 300px;
        }

        .luxury-offer-image {

            height: 300px;
        }
    }

    @media (max-width: 600px) {

        #services.services,
        #offersPage.offers-page {

            padding: 60px 0;
        }

        #servicesGrid.services-grid,
        #offerGrid.offer-grid {

            grid-template-columns: 1fr;
        }

        .luxury-section-label {

            letter-spacing: 2px;
        }

        .luxury-offer-image {

            height: 320px;
        }
    }

    @media (prefers-reduced-motion: reduce) {

        #servicesGrid .service-card,
        #offerGrid .offer-card,
        #servicesGrid .service-img img,
        .luxury-offer-image img,
        .luxury-service-button {

            transition: none;
        }
    }

</style>


<!-- ====================================
     OUR SIGNATURE SERVICES
     ==================================== -->

<section class="services" id="services">

    <div class="container">

        <div class="luxury-section-heading">

            <span class="luxury-section-label">

                Curated Especially For You

            </span>

            <h2>Our Signature Services</h2>

            <p>

                Discover a collection of personalized
                beauty treatments designed to enhance
                your natural elegance and confidence.

            </p>

        </div>


        <div class="services-grid" id="servicesGrid">

            <%
                if (services.isEmpty()) {
            %>

                <div class="luxury-empty">

                    No Services Available

                </div>

            <%
                } else {

                    for (int i = 0;
                         i < services.size();
                         i++) {

                        ServiceModel model =
                            services.get(i);

                        String serviceName =
                            TypeConverter.replaceNull(
                                model.getServiceName()
                            );

                        String localImage =
                            getLuxuryImage(serviceName);
            %>


            <div class="service-card"
                 id="<%=escapeHtml(serviceName.replace(" ", "-"))%>">

                <div class="service-img">

                    <img
                        src="<%=imagePath + localImage%>"
                        alt="<%=escapeHtml(serviceName)%>"
                        loading="lazy">

                    <span class="service-number">

                        <%=String.format("%02d", i + 1)%>

                    </span>

                </div>


                <div class="service-content">

                    <h3>

                        <%=escapeHtml(serviceName)%>

                    </h3>

                    <p>

                        <%=escapeHtml(
                            TypeConverter.replaceNull(
                                model.getDescription()
                            )
                        )%>

                    </p>

                    <span class="luxury-price-label">

                        Starting From

                    </span>

                    <span class="price">

                        LKR.
                        <%=String.format(
                            Locale.US, "%,.2f",
                            model.getRealPrice()
                        )%>

                    </span>

                    <a
                        href="<%=request.getContextPath()
                            + "/appointment/createAppointment.jsp?id="
                            + model.getId()%>"

                        class="luxury-service-button">

                        BOOK YOUR EXPERIENCE

                    </a>

                </div>

            </div>


            <%
                    }
                }
            %>

        </div>

    </div>

</section>


<!-- ====================================
     EXCLUSIVE OFFERS
     ==================================== -->

<section class="offers-page" id="offersPage">

    <div class="container">


        <div class="luxury-section-heading">

            <span class="luxury-section-label">

                A Little Extra Luxury

            </span>

            <h2>Exclusive Beauty Packages</h2>

            <p>

                Indulge in our specially curated beauty
                experiences and enjoy exceptional care
                at exclusive prices.

            </p>

        </div>


        <div class="offer-grid" id="offerGrid">

            <%
                if (offers.isEmpty()) {
            %>

                <div class="luxury-empty">

                    No Special Offers Available

                </div>

            <%
                } else {

                    for (int i = 0;
                         i < offers.size();
                         i++) {

                        ServiceModel model =
                            offers.get(i);

                        String offerName =
                            TypeConverter.replaceNull(
                                model.getServiceName()
                            );

                        String offerImage =
                            getLuxuryImage(offerName);
            %>


            <div class="offer-card">


                <div class="luxury-offer-image">

                    <img
                        src="<%=imagePath + offerImage%>"
                        alt="<%=escapeHtml(offerName)%>"
                        loading="lazy">

                    <span class="luxury-offer-badge">

                        SPECIAL OFFER

                    </span>

                </div>


                <div class="offer-card-header">

                    <%=escapeHtml(offerName)%>

                </div>


                <div class="offer-card-body">

                    <ul>

                        <%
                            String[] pArray =
                                TypeConverter.replaceNull(
                                    model.getDescription()
                                ).split("\r?\n");

                            for (String item : pArray) {

                                if (!item.trim().isEmpty()) {
                        %>

                            <li>

                                <%=escapeHtml(item)%>

                            </li>

                        <%
                                }
                            }
                        %>

                    </ul>


                    <div class="offer-price">

                        LKR.
                        <%=String.format(
                            Locale.US, "%,.2f",
                            model.getRealPrice()
                        )%>

                        <% if (model.getPrintPrice()
                                > model.getRealPrice()) { %>

                        <span>

                            LKR.
                            <%=String.format(
                                Locale.US, "%,.2f",
                                model.getPrintPrice()
                            )%>

                        </span>

                        <% } %>

                    </div>

                </div>


                <div class="offer-link">

                    <a
                        href="<%=request.getContextPath()
                            + "/appointment/createAppointment.jsp?id="
                            + model.getId()%>">

                        RESERVE YOUR PACKAGE

                    </a>

                </div>

            </div>


            <%
                    }
                }
            %>

        </div>

    </div>

</section>
