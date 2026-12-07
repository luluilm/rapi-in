<?php
require __DIR__ . '/includes/bootstrap.php';

$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $user = User::login(db(), $_POST['email'] ?? '', $_POST['password'] ?? '');
    if ($user) {
        session_regenerate_id(true);
        $_SESSION['user_id'] = $user->getId();
        $_SESSION['user_name'] = $user->getName();
        $_SESSION['user_email'] = $user->getEmail();
        $_SESSION['user_role'] = $user->getRole();
        redirect($user->getRole() === 'admin' ? 'admin/dashboard.php' : 'dashboard.php');
    }
    $error = 'Email atau password salah!';
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Login | Rapi.in</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
        }

        .auth-container {
            min-height: 100vh;
        }

        .auth-left {
            background:
                linear-gradient(rgba(0,0,0,0.55), rgba(0,0,0,0.55)),
                url("assets/img/bg.png");
            background-size: cover;
            background-position: center;
            color: white;
        }

        .auth-left-content {
            padding: 60px;
        }

        .auth-right {
            padding: 60px;
        }

        .logo {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 30px;
        }

        .error {
            color: red;
            font-size: 14px;
        }
    </style>
</head>

<body>

<div class="container-fluid auth-container">
    <div class="row min-vh-100">

        <!-- KIRI -->
        <div class="col-md-6 d-none d-md-flex align-items-center auth-left">
            <div class="auth-left-content">
                <p class="fst-italic">Solusi cleaning service praktis!!</p>
                <h1 class="fw-bold">Kami Bersihin, Kamu Santai</h1>
                <p>
                    Layanan cleaning service instan untuk anak kost
                    dan hunian kecil.
                </p>
            </div>
        </div>

        <!-- KANAN -->
        <div class="col-md-6 auth-right d-flex align-items-center">
            <div class="w-100" style="max-width: 420px;">

                <div class="logo text-primary">
                    Rapi<span style="color:red;">.in</span>
                </div>

                <form action="login.php" method="post">

                    <label class="fw-semibold">Email Address</label>
                    <input type="email" name="email" class="form-control mb-3" required>

                    <label class="fw-semibold">Password</label>
                    <input type="password" name="password" class="form-control mb-3" required>

                    <button class="btn btn-primary w-100 mt-2">
                        Login
                    </button>

                    <p class="error mt-2"><?= e($error) ?></p>

                    <p class="mt-3 text-center">
                        Belum punya akun?
                        <a href="register.php">Daftar disini</a>
                    </p>

                </form>
            </div>
        </div>

    </div>
</div>

</body>
</html>
