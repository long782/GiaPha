<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Đăng ký - Gia phả nhà họ Nguyễn</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <style>
    body {
      background-color: #f8f9fa;
      font-family: "Segoe UI", sans-serif;
    }

    .navbar {
      background: linear-gradient(90deg, #007bff, #6610f2);
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);
    }

    .navbar-brand {
      display: flex;
      align-items: center;
      font-weight: 600;
      font-size: 1.3rem;
      color: white !important;
    }

    .navbar-brand img {
      width: 45px;
      height: 45px;
      border-radius: 50%;
      border: 2px solid white;
      margin-right: 10px;
      object-fit: cover;
    }

    .register-container {
      max-width: 450px;
      margin: 70px auto;
      background: white;
      padding: 30px 40px;
      border-radius: 10px;
      box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
    }

    .btn-gradient {
      background: linear-gradient(90deg, #007bff, #6610f2);
      color: white;
      border: none;
    }

    .btn-gradient:hover {
      opacity: 0.9;
    }

    footer {
      text-align: center;
      padding: 15px;
      background-color: #f1f1f1;
      margin-top: 50px;
      font-size: 0.9rem;
      color: #666;
    }
  </style>
</head>

<body>
  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container-fluid">
      <a class="navbar-brand" href="#">
        <img src="logo-giapha.png" alt="Logo" />
        Gia phả
      </a>
      <div class="text-white fw-semibold">Welcome, user</div>
    </div>
  </nav>

  <!-- Form đăng ký -->
  <div class="register-container">
    <h4 class="text-center mb-4">Đăng ký tài khoản</h4>
    <form action="TrangChu.jsp">
      <div class="mb-3">
        <label for="username" class="form-label">Tên đăng nhập</label>
        <input type="text" class="form-control" id="username" placeholder="Nhập tên đăng nhập" required />
      </div>
      <div class="mb-3">
        <label for="password" class="form-label">Mật khẩu</label>
        <input type="password" class="form-control" id="password" placeholder="Nhập mật khẩu" required />
      </div>
      <div class="mb-3">
        <label for="confirm" class="form-label">Nhập lại mật khẩu</label>
        <input type="password" class="form-control" id="confirm" placeholder="Nhập lại mật khẩu" required />
      </div>
      <button type="submit" class="btn btn-gradient w-100">Đăng ký</button>
    </form>
    <p class="text-center mt-3 mb-0">
      Đã có tài khoản?
      <a href="login.html" class="text-decoration-none">Đăng nhập</a>
    </p>
  </div>


</body>
</html>
