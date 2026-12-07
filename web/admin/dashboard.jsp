<%@ page contentType="text/html; charset=UTF-8" %>
<%
/* ===== SESSION GUARD ADMIN ===== */
if (session.getAttribute("user_id") == null ||
    !"admin".equals(session.getAttribute("user_role"))) {
    response.sendRedirect("../login.jsp");
    return;
}

/* anti back browser */
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
%>

<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | Rapi.in</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    margin: 0;
    background:
        linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.45)),
        url("../assets/img/bg.png");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
}


/* LOGO */
.logo { font-size:28px; font-weight:700; }
.logo .blue { color:blue; }
.logo .red { color:red; }

.hero {
    background-size:cover;
    background-position:center;
    padding-top:60px;
    color:white;
}
/* NAV */
.nav-link-custom {
    color:#000;
    font-weight:600;
    position:relative;
    text-decoration:none;
}
.nav-link-custom.active::after {
    content:"";
    position:absolute;
    bottom:-12px;
    left:0;
    width:100%;
    height:4px;
    background:#0d6efd;
    border-radius:4px;
}


/* STAT CARD */
.stat-card {
    background:white;
    border-radius:18px;
    padding:24px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0 10px 30px rgba(0,0,0,.15);
}
.stat-bar {
    width:8px;
    height:100%;
    border-radius:8px;
}

/* QUICK (SAMA KAYAK STAT CARD) */
.quick-card {
    background: white;
    border-radius: 18px;
    padding: 28px;
    display: flex;
    align-items: center;
    gap: 20px;
    box-shadow: 0 10px 30px rgba(0,0,0,.15);
    transition: .25s;
}

.quick-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 14px 35px rgba(0,0,0,.2);
}

.quick-icon {
    width:60px;
    height:60px;
    border-radius:50%;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:28px;
    background: rgba(13,110,253,.1); /* biru lembut */
}

        /* FOOTER */
        footer {
            background: #2b2d2f;
            color: white;
            margin-top: 0px;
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
<a href="${pageContext.request.contextPath}/admin/dashboard"
   class="nav-link-custom active">Dashboard</a>

<a href="${pageContext.request.contextPath}/admin/order"
   class="nav-link-custom">Order</a>
</div>

<div class="d-flex align-items-center gap-3">
    <a href="../logout" class="btn btn-outline-danger fw-semibold px-3 rounded-pill">
        Logout
    </a>
</div>

</nav>

<section class="hero">
<div class="container">

<h1 class="text-center fw-bold mb-5">Admin Dashboard</h1>

</div>
</section>

<!-- HERO / STAT -->
<section class="container my-5">
    <div class="p-4 rounded-4">
        <div class="row g-4">
    <!-- TOTAL CUSTOMER -->
    <div class="col-md-4">
        <div class="stat-card">
            <div>
                <p class="text-muted mb-1">Total Customer</p>
                <h2 class="fw-bold text-warning">${totalCustomer}</h2>
            </div>
            <div class="stat-bar bg-primary"></div>
        </div>
    </div>

    <!-- ORDER HARI INI -->
    <div class="col-md-4">
        <div class="stat-card">
            <div>
                <p class="text-muted mb-1">Orderan Hari Ini</p>
                <h2 class="fw-bold text-danger">${totalOrderToday}</h2>
            </div>
            <div class="stat-bar bg-warning"></div>
        </div>
    </div>

    <!-- PENDAPATAN -->
    <div class="col-md-4">
        <div class="stat-card">
            <div>
                <p class="text-muted mb-1">Pendapatan Hari Ini</p>
                <h2 class="fw-bold text-primary">
                    Rp ${totalRevenueToday}
                </h2>
            </div>
            <div class="stat-bar bg-danger"></div>
        </div>
    </div>
        </div>
    </div>
</section>

<section class="container my-5">
    <div class="row g-4 p-4 rounded-4 bg-white shadow">
        <h4 class="fw-bold mb-4">Cetak Report Hari Ini</h4>
        <a href="${pageContext.request.contextPath}/admin/report-hari-ini"
           class="btn btn-success">
           Cetak
        </a>
    </div>
</section>

<!-- QUICK MANAGEMENT -->
<section class="container my-5">

<div class="row g-4 p-4 rounded-4 bg-white shadow">

<h4 class="fw-bold mb-4">Quick Management</h4>

    <!-- MANAGE USER -->
    <div class="col-md-6">
        <a href="${pageContext.request.contextPath}/admin/users" class="text-decoration-none text-dark">
            <div class="quick-card">
                <div class="quick-icon border border-primary text-primary">👥</div>
                <div>
                    <h5 class="fw-bold text-primary">Manage User</h5>
                    <p class="mb-0 text-muted">
                        Edit or delete customer accounts.
                    </p>
                </div>
            </div>
        </a>
    </div>

    <!-- MANAGE ORDER -->
    <div class="col-md-6">
        <a href="${pageContext.request.contextPath}/admin/order" class="text-decoration-none text-dark">
            <div class="quick-card">
                <div class="quick-icon border border-warning text-warning">📦</div>
                <div>
                    <h5 class="fw-bold text-warning">Manage Order</h5>
                    <p class="mb-0 text-muted">
                        Edit, update, and delete orders.
                    </p>
                </div>
            </div>
        </a>
    </div>

</div>
</section>

<!-- FOOTER -->
<footer>
    <div class="container py-5">
<hr>
        <div class="mark">
            © 2025 Rapi.in | Developed by Team
        </div>
    </div>
</footer>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
