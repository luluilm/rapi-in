<?php require __DIR__ . '/includes/bootstrap.php'; ?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Rapi.in | Home</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            margin: 0;
        }

        /* LOGO */
        .logo {
            font-size: 28px;
            font-weight: 700;
        }
        .logo .blue { color: blue; }
        .logo .red { color: red; }

        /* NAVBAR */
        .nav-link-custom {
            color: #000;
            font-weight: 600;
            position: relative;
            text-decoration: none;
        }

        .nav-link-custom.active::after {
            content: "";
            position: absolute;
            bottom: -12px;
            left: 0;
            width: 100%;
            height: 4px;
            background: #0d6efd;
            border-radius: 4px;
        }

        /* HERO */
        .hero {
            background:
                linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.45)),
                url("assets/img/bg.png");
            background-size: cover;
            background-position: center;
            min-height: 90vh;
            color: white;
            display: flex;
            align-items: center;
        }

        /* FEATURE */
        .feature-card {
            background-color: #ffffff;
            color: #212529;
            border-radius: 16px;
            padding: 30px;
            height: 100%;
            box-shadow:
                0 12px 30px rgba(0, 0, 0, 0.12),
                0 6px 12px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        /* BUTTON */
        .btn-register {
            background: #ffd54f;
            font-weight: 600;
            border-radius: 30px;
            padding: 8px 22px;
        }

        /* FOOTER */
        footer {
            background: #2b2d2f;
            color: white;
            margin-top: 80px;
        }
        
        .mark {
            background : #2b2d2f;
            color : white;
            text-align : center;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar bg-white shadow-sm px-5 py-3 d-flex justify-content-between">

    <div class="d-flex align-items-center gap-4">
        <div class="logo">
            <span class="blue">Rapi</span><span class="red">.in</span>
        </div>

        <a href="index.php" class="nav-link-custom active">
            Home
        </a>
    </div>

    <div class="d-flex align-items-center gap-4">
        <a href="login.php" class="nav-link-custom">Log in</a>
        <a href="register.php" class="btn btn-register">Register</a>
    </div>

</nav>

<!-- HERO -->
<section class="hero">
    <div class="container">
        <p class="fw-light  display-5 fst-italic">Solusi cleaning service praktis!!</p>
        <h1 class="fw-bold">
            Kami Bersihin, Kamu Santai
        </h1>
        <p class="mt-3">
            Layanan cleaning service instan untuk anak kost dan hunian kecil.<br>
            Pesan gampang, datang cepat, hasil bersih maksimal.
        </p>
    </div>
</section>

<!-- FEATURE -->
<section class="container my-5">
    <div class="row g-4">

        <div class="col-md-4">
            <div class="feature-card text-center">
                <h5>⏱ Tepat Waktu & Andal</h5>
                <p class="mt-3">
                    Cleaner datang sesuai jadwal dan kerja cepat tanpa ribet.
                    Kamu tinggal santai, kost langsung beres.
                </p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="feature-card text-center">
                <h5>🧹 Cleaner Terpercaya</h5>
                <p class="mt-3">
                    Tim cleaner terlatih dan terverifikasi.
                    Aman, sopan, dan hasil bersih maksimal.
                </p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="feature-card text-center">
                <h5>⭐ Kualitas Terbaik</h5>
                <p class="mt-3">
                    Standar kebersihan terjaga di setiap layanan.
                    Bersih rapi, kelihatan dan kerasa bedanya.
                </p>
            </div>
        </div>

    </div>
</section>

<!-- FOOTER -->
<footer>
    <div class="container py-5">
        <div class="row">

            <div class="col-md-6">
                <h5>
                    <span class="text-primary">Rapi</span><span class="text-danger">.in</span>
                </h5>
                <p class="fw-bold mt-3">Head Office</p>
                <p>Rapi.in Cleaning Service</p>
                <p>Jl. Contoh No. 88, Bandung</p>
                <p>Email: support@rapiin.com</p>
                <p>Phone: 0812-3456-7890</p>
            </div>

            <div class="col-md-6">
                <h5>Find Us on Maps</h5>
                <iframe
                    src="https://www.google.com/maps?q=bandung&output=embed"
                    width="100%"
                    height="250"
                    style="border:0;"
                    loading="lazy">
                </iframe>
            </div>

        </div>
<hr>
        <div class="mark">
            © 2025 Rapi.in | Developed by Team
        </div>
    </div>
</footer>

</body>
</html>
