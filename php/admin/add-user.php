<?php
require __DIR__ . '/../includes/bootstrap.php';
require_admin();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $password = $_POST['password'] ?? '';
    if ($password !== ($_POST['confirm_password'] ?? '')) {
        redirect('add-user.php?error=password');
    }
    try {
        $ps = db()->prepare('INSERT INTO users (name, email, password, role, created_at) VALUES (?, ?, ?, ?, NOW())');
        $ps->execute([trim($_POST['name'] ?? ''), trim($_POST['email'] ?? ''), $password,
                      ($_POST['role'] ?? '') === 'admin' ? 'admin' : 'customer']);
    } catch (PDOException $ex) {
        redirect('add-user.php?error=email');
    }
    redirect('users.php');
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Add User | Rapi.in</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet" href="../assets/css/admin-users.css">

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
<a href="dashboard.php"
   class="nav-link-custom active">Dashboard</a>

<a href="order.php"
   class="nav-link-custom">Order</a>
</div>

<div class="d-flex align-items-center gap-3">
    <a href="../logout.php" class="btn btn-outline-danger fw-semibold px-3 rounded-pill">
        Logout
    </a>
</div>

</nav>

<section class="hero">
<div class="container">

<h1 class="text-center fw-bold mb-5">Manage User</h1>

</div>
</section>

<section class="container my-5">
    <div class="row g-4 p-4 rounded-4 bg-white shadow">
    <h3 class="mb-4">Add New User</h3>

    <div class="card shadow p-4">
        <form action="add-user.php" method="post">

            <!-- NAME & EMAIL -->
            <div class="row mb-3">
                <div class="col-md-6">
                    <label class="form-label">Name</label>
                    <input type="text" name="name" class="form-control" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Email</label>
                    <input type="email" name="email" class="form-control" required>
                </div>
            </div>

            <!-- ROLE -->
            <div class="mb-3">
                <label class="form-label">Role</label>
                <select name="role" class="form-select">
                    <option value="customer">Customer</option>
                </select>
                <small class="text-muted">Admin role cannot be created manually.</small>
            </div>

            <hr>

            <!-- PASSWORD -->
            <div class="row mb-4">
                <div class="col-md-6">
                    <label class="form-label">Password</label>
                    <input type="password" name="password" class="form-control" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Confirm Password</label>
                    <input type="password" name="confirm_password" class="form-control" required>
                </div>
            </div>

            <!-- BUTTON -->
            <div class="d-flex justify-content-end gap-2">
                <a href="users.php" class="btn btn-secondary">Cancel</a>
                <button type="submit" class="btn btn-primary">Create User</button>
            </div>

        </form>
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
