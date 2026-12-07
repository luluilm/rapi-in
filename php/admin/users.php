<?php
require __DIR__ . '/../includes/bootstrap.php';
require_admin();

$users = db()->query('SELECT id, name, email, role, created_at FROM users ORDER BY created_at DESC')->fetchAll();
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
        <div class="col-12">
            <div class="manage-container">
                <div class="manage-header">

                    <input type="text"
                           id="searchInput"
                           class="search-box"
                           placeholder="Search users...">

                    <a href="add-user.php"
                       class="btn btn-primary">
                        + Add New User
                    </a>

                </div>

                <br><br>

                <table class="user-table" id="userTable">
                    <thead>
                        <tr>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Role</th>
                            <th>Registered</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>

            <?php foreach ($users as $u): $initial = strtoupper(mb_substr($u['name'], 0, 1)); ?>
                        <tr>
                            <td data-label="Name">
                                <div class="user-name">
                                    <div class="avatar <?= e($u['role']) ?>"><?= e($initial) ?></div>
                                    <?= e($u['name']) ?>
                                </div>
                            </td>
                            <td data-label="Email"><?= e($u['email']) ?></td>
                            <td data-label="Role">
                                <span class="badge <?= $u['role'] === 'admin' ? 'badge-admin' : 'badge-customer' ?>">
                                    <?= e($u['role']) ?>
                                </span>
                            </td>
                            <td data-label="Registered"><?= e(substr($u['created_at'], 0, 10)) ?></td>
                            <td data-label="Actions" class="action">
                                <a href="edit-user.php?id=<?= (int) $u['id'] ?>"
                                   class="btn btn-warning">
                                   <strong>Edit</strong>
                                </a>
                                <a href="delete-user.php?id=<?= (int) $u['id'] ?>"
                                    class="btn btn-danger"
                                    onclick="return confirm('Hapus user ini?')">
                                    <strong>Delete</strong>
                                </a>
                            </td>
                        </tr>
            <?php endforeach; ?>

                    </tbody>
                </table>
            </div>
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
