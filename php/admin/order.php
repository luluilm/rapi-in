<?php
require __DIR__ . '/../includes/bootstrap.php';
require_admin();

$orders = db()->query('
    SELECT o.id, u.name AS user_name, o.nama_layanan, o.jenis_layanan, o.status
    FROM orders o
    JOIN users u ON o.user_id = u.id
    WHERE DATE(o.created_at) = CURDATE()
    ORDER BY o.created_at DESC
')->fetchAll();
?>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Manage User | Rapi.in</title>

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
   class="nav-link-custom">Dashboard</a>

<a href="order.php"
   class="nav-link-custom active">Order</a>

</div>

<div class="d-flex align-items-center gap-3">
    <a href="../logout.php" class="btn btn-outline-danger fw-semibold px-3 rounded-pill">
        Logout
    </a>
</div>

</nav>

<section class="hero">
<div class="container">

<h1 class="text-center fw-bold mb-5">Manage Order</h1>

</div>
</section>

<section class="container my-5">
    <div class="row g-4 p-4 rounded-4 bg-white shadow">
        <div class="manage-container">
<table class="table table-striped">
<thead>
<tr>
<th>User</th>
<th>Layanan</th>
<th>Jenis</th>
<th>Status</th>
<th>Aksi</th>
</tr>
</thead>
<tbody>
<?php if ($orders): foreach ($orders as $o): ?>

<tr>
    <td><?= e($o['user_name']) ?></td> <!-- user -->
    <td><?= e($o['nama_layanan']) ?></td> <!-- layanan -->
    <td><?= e($o['jenis_layanan']) ?></td> <!-- jenis -->
    <td><?= e($o['status']) ?></td> <!-- status -->
    <td>
        <form action="update-order.php" method="post">
            <input type="hidden" name="order_id" value="<?= (int) $o['id'] ?>">

            <select name="status" class="form-select form-select-sm">
                <option <?= $o['status'] === '(1) on_progress' ? 'selected' : '' ?>>(1) on_progress</option>
                <option <?= $o['status'] === '(2) diproses' ? 'selected' : '' ?>>(2) diproses</option>
                <option <?= $o['status'] === '(3) selesai' ? 'selected' : '' ?>>(3) selesai</option>
            </select>

            <button class="btn btn-primary btn-sm mt-1">
                Update
            </button>
        </form>
    </td>
</tr>

<?php endforeach; else: ?>
<tr>
    <td colspan="5" class="text-center text-muted">
        Tidak ada order
    </td>
</tr>
<?php endif; ?>
</tbody>

</table>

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
<script>
document.getElementById("searchInput").addEventListener("keyup", function () {
    const keyword = this.value.toLowerCase();
    const rows = document.querySelectorAll("#userTable tbody tr");

    rows.forEach(row => {
        const text = row.innerText.toLowerCase();
        row.style.display = text.includes(keyword) ? "" : "none";
    });
});
</script>

</body>
</html>
