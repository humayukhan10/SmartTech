<%@ Page Title="About SmartTech" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="smarttech.aspx.cs" Inherits="Smart_Tech.smarttech" %>

<asp:Content ID="Content1" ContentPlaceHolderID="headContent" runat="server">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@700&display=swap" rel="stylesheet">

    <style>
        body {
            background: #f2faff;
            font-family: Arial;
        }

        .section-title {
            font-family: 'Orbitron', sans-serif;
            text-align: center;
            font-size: 2rem;
            color: #007bff;
            margin-bottom: 30px;
            text-shadow: 0 0 10px #00cfff, 0 0 20px #00f0ff;
        }

        /* HERO */
        .hero-section {
            padding: 120px 20px;
            text-align: center;
            background: linear-gradient(rgba(0, 0, 50, 0.3), rgba(0, 0, 90, 0.4)), url('images/tech-banner.jpg') center/cover;
            border-radius: 25px;
            box-shadow: 0 0 50px #00cfff50;
            color: white;
            margin-bottom: 40px;
        }

        .hero-section h1 {
            font-size: 3.2rem;
            font-family: 'Orbitron';
            text-shadow: 0 0 15px #00eaff;
        }

        /* SHOP NOW BUTTON (Bootstrap Style) */
        .btn-shop-now {
            font-size: 1.3rem;
            padding: 12px 40px;
            border-radius: 40px;
        }

        /* FEATURES */
        .feature-box {
            background: white;
            padding: 25px;
            border-radius: 20px;
            text-align: center;
            width: 280px;
            box-shadow: 0 0 25px #00cfff20;
            transition: 0.3s;
        }

        .feature-box:hover {
            transform: translateY(-8px);
            box-shadow: 0 0 40px #00dfff70;
        }

        .feature-box i {
            font-size: 45px;
            color: #007bff;
            margin-bottom: 15px;
        }

        /* WHY CHOOSE US */
        .why-box {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 0 20px #00dfff30;
            text-align: center;
            transition: 0.3s;
        }

        .why-box:hover {
            transform: scale(1.07);
        }

        .why-box i {
            font-size: 50px;
            color: #007bff;
        }

        /* TESTIMONIAL */
        .testimonial-box {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 0 20px #00cfff30;
            transition: 0.3s;
        }

        .testimonial-box:hover {
            transform: translateY(-8px);
        }

        /* COUNTERS */
        .counter-section {
            background: linear-gradient(45deg, #007bff70, #00e0ff70);
            padding: 50px;
            border-radius: 20px;
            text-align: center;
            color: white;
        }

        .counter-number {
            font-size: 3.2rem;
            font-weight: bold;
            text-shadow: 0 0 15px #000;
        }

        /* NEWSLETTER */
        .newsletter {
            background: white;
            padding: 40px;
            margin-top: 40px;
            border-radius: 20px;
            box-shadow: 0 0 25px #00cfff20;
        }

        /* FOOTER */
        .footer {
            background: #001f3f;
            color: white;
            padding: 40px 20px;
            margin-top: 40px;
        }

        .footer a {
            color: #00eaff;
            text-decoration: none;
        }

        .footer a:hover { text-decoration: underline; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <!-- HERO SECTION -->
    <section class="hero-section">
        <h1>Welcome to SmartTech</h1>
        <p>Your one-stop shop for premium electronic gadgets & accessories.</p>

        <!-- Clean Bootstrap Shop Now Button -->
        <a href="Products.aspx" class="btn btn-primary btn-shop-now">
            Shop Now
        </a>
    </section>


    <!-- FEATURES -->
    <div class="container text-center mb-5">
        <h2 class="section-title">Why Shop With Us?</h2>

        <div class="d-flex justify-content-center flex-wrap gap-4">
            <div class="feature-box">
                <i class="bi bi-truck"></i>
                <h5>Fast Delivery</h5>
                <p>Super-quick doorstep delivery nationwide.</p>
            </div>

            <div class="feature-box">
                <i class="bi bi-shield-lock"></i>
                <h5>Secure Shopping</h5>
                <p>100% secure payment & trusted checkout.</p>
            </div>

            <div class="feature-box">
                <i class="bi bi-award"></i>
                <h5>Premium Quality</h5>
                <p>Top branded products with warranty.</p>
            </div>
        </div>
    </div>

    <!-- ABOUT -->
    <div class="container about-section my-5 p-4 bg-white rounded shadow">
        <h2 class="section-title">About SmartTech</h2>
        <p>SmartTech brings you the latest technology with unbeatable prices.</p>
        <p>We offer premium laptops, smartphones, gaming devices, smart home equipment & more.</p>
        <p>Our goal is to make shopping easy, fast & secure for everyone.</p>
    </div>

    <!-- WHY CHOOSE US -->
    <div class="container my-5">
        <h2 class="section-title">Why Choose SmartTech?</h2>

        <div class="row g-4">
            <div class="col-md-3"><div class="why-box"><i class="bi bi-currency-dollar"></i><h5>Best Prices</h5></div></div>
            <div class="col-md-3"><div class="why-box"><i class="bi bi-gear"></i><h5>Latest Tech</h5></div></div>
            <div class="col-md-3"><div class="why-box"><i class="bi bi-people"></i><h5>Trusted by Thousands</h5></div></div>
            <div class="col-md-3"><div class="why-box"><i class="bi bi-headset"></i><h5>24/7 Support</h5></div></div>
        </div>
    </div>

    <!-- TESTIMONIALS -->
    <div class="container my-5">
        <h2 class="section-title">What Our Customers Say</h2>

        <div class="row g-4">
            <div class="col-md-4"><div class="testimonial-box"><p>"Amazing quality products and super fast delivery!"</p><strong>– Rahul Sharma</strong></div></div>
            <div class="col-md-4"><div class="testimonial-box"><p>"SmartTech is my favorite gadget store!"</p><strong>– Priya Verma</strong></div></div>
            <div class="col-md-4"><div class="testimonial-box"><p>"Customer support is excellent."</p><strong>– Amit Gupta</strong></div></div>
        </div>
    </div>

    <!-- COUNTERS -->
    <div class="container counter-section">
        <div class="row">
            <div class="col-md-4"><h2 class="counter-number">10,000+</h2><p>Happy Customers</p></div>
            <div class="col-md-4"><h2 class="counter-number">1500+</h2><p>Products</p></div>
            <div class="col-md-4"><h2 class="counter-number">99%</h2><p>Positive Reviews</p></div>
        </div>
    </div>

    <!-- NEWSLETTER -->
    <div class="container newsletter text-center">
        <h3 class="section-title">Subscribe to our Newsletter</h3>
        <input type="email" class="form-control w-50 mx-auto" placeholder="Enter your email">
        <button class="btn btn-primary mt-3">Subscribe</button>
    </div>

   

</asp:Content>
