<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Manage User | Rapi.in</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin-users.css">

<style>
body {
    margin: 0;
    background:
        linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.45)),
        url("${pageContext.request.contextPath}/assets/img/bg.png");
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

                    <a href="${pageContext.request.contextPath}/admin/add-user.jsp"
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

            <%
                List<String[]> users = (List<String[]>) request.getAttribute("users");

                if (users != null) {
                    for (String[] u : users) {
                        String initial = u[1].substring(0,1).toUpperCase();
            %>
                        <tr>
                            <td data-label="Name">
                                <div class="user-name">
                                    <div class="avatar <%= u[3] %>"><%= initial %></div>
                                    <%= u[1] %>
                                </div>
                            </td>
                            <td data-label="Email"><%= u[2] %></td>
                            <td data-label="Role">
                                <span class="badge <%= "admin".equals(u[3]) ? "badge-admin" : "badge-customer" %>">
                                    <%= u[3] %>
                                </span>
                            </td>
                            <td data-label="Registered"><%= u[4].substring(0,10) %></td>
                            <td data-label="Actions" class="action">
                                <a href="${pageContext.request.contextPath}/admin/edit-user?id=<%= u[0] %>"
                                   class="btn btn-warning">
                                   <strong>Edit</strong>
                                </a>
                                <a href="delete-user?id=<%= u[0] %>"
                                    class="btn btn-danger"
                                    onclick="return confirm('Hapus user ini?')">
                                    <strong>Delete</strong>
                                </a>
                            </td>
                        </tr>
            <%
                    }
                }
            %>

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
