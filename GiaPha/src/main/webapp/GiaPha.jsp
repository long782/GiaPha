<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Gia phả nhà họ Nguyễn</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

  <style>
    body {
      background-color: #f8f9fa;
      font-family: "Segoe UI", sans-serif;
      overflow-x: hidden;
    }

    /* Navbar gradient */
    .navbar {
      background: linear-gradient(90deg, #007bff, #6610f2);
      box-shadow: 0 2px 6px rgba(0,0,0,0.2);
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
    }

    /* Layout */
    .main-container {
      display: flex;
      min-height: calc(100vh - 120px);
    }

    .sidebar {
      background-color: #000;
      color: white;
      width: 230px;
      display: flex;
      flex-direction: column;
      padding-top: 20px;
    }

    .list-group-item {
      background-color: #000;
      color: white;
      border: none;
      width: 100%;
    }

    .list-group-item:hover {
      background-color: #333;
      color: white;
    }

    .list-group-item.active {
      background-color: #555;
      border: none;
    }

    /* Nút xóa gia phả màu đỏ */
    .list-group-item.delete {
      color: #ff4d4d;
    }

    .list-group-item.delete:hover {
      background-color: #660000;
      color: #fff;
    }

    .content {
      flex: 1;
      padding: 30px;
      background-color: #f8f9fa;
      position: relative;
    }

    /* Thành viên */
    .member {
      width: 100px;
      height: 150px;
      border: 3px solid #6c757d;
      border-radius: 8px;
      background-color: white;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: flex-start;
      margin: 0 15px;
      box-shadow: 0 2px 5px rgba(0,0,0,0.1);
      padding-top: 5px;
    }

    .member img {
      width: 90px;
      height: 100px;
      object-fit: cover;
      border-radius: 5px;
    }

    .male { border-color: #007bff; }
    .female { border-color: #e83e8c; }

    .generation {
      display: flex;
      justify-content: center;
      align-items: center;
      flex-wrap: nowrap;
      margin: 50px 0;
      position: relative;
    }

    svg {
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      pointer-events: none;
    }

    footer {
      background: #222;
      color: white;
      text-align: center;
      padding: 10px 0;
      font-size: 0.9rem;
    }

    /* Quản lý thành viên */
    .search-bar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 20px;
    }

    .search-input {
      position: relative;
      width: 300px;
    }

    .search-input input {
      width: 100%;
      padding: 8px 35px 8px 10px;
      border: 1px solid #ccc;
      border-radius: 5px;
    }

    .search-input i {
      position: absolute;
      right: 10px;
      top: 50%;
      transform: translateY(-50%);
      color: #888;
    }

    table {
      background: white;
      border-radius: 8px;
      overflow: hidden;
    }

    /* --- Quản lý sự kiện --- */
    .event-header {
      display: flex;
      justify-content: flex-end;
      margin-bottom: 20px;
    }

    .event-card {
      background: #fff;
      border: 1px solid #ccc;
      border-radius: 8px;
      padding: 12px 16px;
      margin-bottom: 15px;
      position: relative;
      text-align: left;
    }

    .event-card h5 {
      font-weight: 600;
      font-size: 1.1rem;
      margin-bottom: 4px;
    }

    .event-card p {
      margin: 0;
      font-size: 0.9rem;
      color: #555;
    }

    .event-card .date {
      position: absolute;
      right: 10px;
      bottom: 8px;
      font-size: 0.85rem;
      color: #777;
    }

    .event-card .close-btn {
      position: absolute;
      top: 8px;
      right: 10px;
      border: none;
      background: none;
      color: #000;
      font-size: 1.2rem;
      cursor: pointer;
    }
  </style>
</head>
<body>

  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container-fluid">
      <a class="navbar-brand" href="#">
        <img src="logo-giapha.png" alt="Logo">
        Gia phả nhà họ Nguyễn
      </a>
      <div class="text-white fw-semibold">Welcome, user</div>
    </div>
  </nav>

  <!-- Main container -->
  <div class="main-container">
    <!-- Sidebar -->
    <div class="sidebar">
      <div class="list-group w-100">
        <a href="#" class="list-group-item list-group-item-action active" data-page="giaPha"><i class="bi bi-diagram-3 me-2"></i>Xem gia phả</a>
        <a href="#" class="list-group-item list-group-item-action" data-page="quanLyThanhVien"><i class="bi bi-people me-2"></i>Quản lý thành viên</a>
        <a href="#" class="list-group-item list-group-item-action" data-page="quanLySuKien"><i class="bi bi-calendar-event me-2"></i>Quản lý sự kiện</a>
        <a href="#" class="list-group-item list-group-item-action" data-page="quanLyQuyen"><i class="bi bi-shield-lock me-2"></i>Quản lý quyền truy cập</a>
        <a href="#" class="list-group-item list-group-item-action delete"><i class="bi bi-trash me-2"></i>Xóa gia phả</a>
        <a href="#" class="list-group-item list-group-item-action"><i class="bi bi-house-door me-2"></i>Quay lại trang chủ</a>
      </div>
    </div>

    <!-- Content -->
    <div class="content" id="mainContent">
      <!-- Trang xem gia phả -->
      <div id="page-giaPha">
        <h3 class="mb-4">Sơ đồ gia phả</h3>
        <svg id="connector"></svg>

        <!-- Thế hệ 1 -->
        <div class="generation" id="gen1">
          <div class="member female">
            <img src="woman.png" alt="Bà A">
            <p>Trần A</p>
          </div>
          <div class="member male">
            <img src="man.png" alt="Ông B">
            <p>Nguyễn B</p>
          </div>
        </div>

        <!-- Thế hệ 2 -->
        <div class="generation" id="gen2">
          <div class="member male" id="con1">
            <img src="man.png" alt="Con 1">
            <p>Nguyễn C</p>
          </div>

          <div class="d-flex align-items-center justify-content-center" id="con2pair">
            <div class="member male" id="con2">
              <img src="man.png" alt="Con 2">
              <p>Nguyễn D</p>
            </div>
            <div class="member female" id="voCon2">
              <img src="woman.png" alt="Vợ con 2">
              <p>Lê E</p>
            </div>
          </div>

          <div class="member male" id="con3">
            <img src="man.png" alt="Con 3">
            <p>Nguyễn F</p>
          </div>
        </div>

        <!-- Thế hệ 3 -->
        <div class="generation" id="gen3">
          <div class="member male" id="chau1">
            <img src="man.png" alt="Cháu của con 2">
            <p>Nguyễn G</p>
          </div>
        </div>
      </div>

      <!-- Trang quản lý thành viên -->
      <div id="page-quanLyThanhVien" style="display:none;">
        <h3 class="mb-4">Quản lý thành viên</h3>
        <div class="search-bar">
          <div class="search-input">
            <input type="text" placeholder="Tìm kiếm thành viên...">
            <i class="bi bi-search"></i>
          </div>
          <button class="btn btn-primary">+ Thêm thành viên</button>
        </div>

        <table class="table table-bordered table-striped">
          <thead class="table-dark">
            <tr>
              <th>Họ tên</th>
              <th>Giới tính</th>
              <th>Ngày sinh</th>
              <th>Ngày mất</th>
              <th>Nơi sinh</th>
              <th>Địa chỉ</th>
              <th>Thế hệ</th>
              <th>Hành động</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td>Nguyễn Văn A</td>
              <td>Nam</td>
              <td>1930</td>
              <td>2001</td>
              <td>Nam Định</td>
              <td>TP.HCM</td>
              <td>1</td>
              <td>
                <button class="btn btn-sm btn-warning me-1"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-sm btn-danger"><i class="bi bi-trash"></i></button>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Trang quản lý sự kiện -->
      <div id="page-quanLySuKien" style="display:none;">
        <h3 class="mb-4">Quản lý sự kiện</h3>
        <div class="event-header">
          <button class="btn btn-primary">+ Thêm sự kiện</button>
        </div>

        <div id="eventList">
          <div class="event-card">
            <button class="close-btn">&times;</button>
            <h5>Tiêu đề sự kiện</h5>
            <p>Nội dung sự kiện</p>
            <div class="date">20/2/2002</div>
          </div>
          <div class="event-card">
            <button class="close-btn">&times;</button>
            <h5>Tiêu đề sự kiện</h5>
            <p>Nội dung sự kiện</p>
            <div class="date">15/6/2010</div>
          </div>
          <div class="event-card">
            <button class="close-btn">&times;</button>
            <h5>Tiêu đề sự kiện</h5>
            <p>Nội dung sự kiện</p>
            <div class="date">1/1/2020</div>
          </div>
        </div>
      </div>

      <!-- Trang quản lý quyền truy cập -->
      <div id="page-quanLyQuyen" style="display:none;">
        <h3 class="mb-4">Quản lý quyền truy cập</h3>
        <div class="search-bar">
          <div class="search-input">
            <input type="text" placeholder="Tìm kiếm tài khoản...">
            <i class="bi bi-search"></i>
          </div>
          <button class="btn btn-primary">+ Thêm tài khoản</button>
        </div>

        <table class="table table-bordered table-striped">
          <thead class="table-dark">
            <tr>
              <th>Tài khoản</th>
              <th>Quyền</th>
              <th>Hành động</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td>user1</td>
              <td>Quản trị viên</td>
              <td>
                <button class="btn btn-sm btn-warning me-1"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-sm btn-danger"><i class="bi bi-trash"></i></button>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

    </div>
  </div>



  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

  <script>
    // Chuyển giữa các trang
    document.querySelectorAll('.list-group-item[data-page]').forEach(item => {
      item.addEventListener('click', function(e) {
        e.preventDefault();
        document.querySelectorAll('.list-group-item').forEach(i => i.classList.remove('active'));
        this.classList.add('active');

        const page = this.getAttribute('data-page');
        document.querySelectorAll('#mainContent > div').forEach(div => div.style.display = 'none');
        document.getElementById('page-' + page).style.display = 'block';

        if (page === 'giaPha') drawConnections();
      });
    });

    // Vẽ sơ đồ gia phả
    function drawConnections() {
      const svg = document.getElementById("connector");
      if (!svg) return;
      svg.innerHTML = "";

      const svgRect = svg.getBoundingClientRect();
      const gen1 = document.getElementById("gen1");
      const gen2 = document.getElementById("gen2");
      const g1members = gen1.querySelectorAll(".member");
      const female = g1members[0].getBoundingClientRect();
      const male = g1members[1].getBoundingClientRect();

      const midY = (female.top + female.bottom) / 2 - svgRect.top;
      const midXLeft = female.right - svgRect.left;
      const midXRight = male.left - svgRect.left;
      const coupleMidX = (female.right + male.left) / 2 - svgRect.left;

      drawLine(midXLeft, midY, midXRight, midY, 3);

      const gen2Top = gen2.getBoundingClientRect().top - svgRect.top - 10;
      drawLine(coupleMidX, midY, coupleMidX, gen2Top, 2);

      const g2members = gen2.querySelectorAll("#con1, #con2, #con3");
      const firstChild = g2members[0].getBoundingClientRect();
      const lastChild = g2members[g2members.length - 1].getBoundingClientRect();
      const yHorizontal = gen2Top;
      drawLine(firstChild.left + firstChild.width/2 - svgRect.left, yHorizontal,
               lastChild.left + lastChild.width/2 - svgRect.left, yHorizontal, 2);

      g2members.forEach(child => {
        const rect = child.getBoundingClientRect();
        const cx = rect.left + rect.width/2 - svgRect.left;
        drawLine(cx, yHorizontal, cx, rect.top - svgRect.top, 2);
      });

      // Con 2 & vợ
      const con2 = document.getElementById("con2").getBoundingClientRect();
      const voCon2 = document.getElementById("voCon2").getBoundingClientRect();
      const midYCouple = (con2.top + con2.bottom) / 2 - svgRect.top;
      drawLine(con2.right - svgRect.left, midYCouple,
               voCon2.left - svgRect.left, midYCouple, 3);

      const coupleMidX2 = (con2.right + voCon2.left) / 2 - svgRect.left;
      const gen3 = document.getElementById("gen3");
      const gen3Top = gen3.getBoundingClientRect().top - svgRect.top - 10;

      drawLine(coupleMidX2, midYCouple, coupleMidX2, gen3Top, 2);
      const chau1 = document.getElementById("chau1").getBoundingClientRect();
      const cx = chau1.left + chau1.width/2 - svgRect.left;
      drawLine(coupleMidX2, gen3Top, cx, gen3Top, 2);
      drawLine(cx, gen3Top, cx, chau1.top - svgRect.top, 2);

      function drawLine(x1, y1, x2, y2, w) {
        const line = document.createElementNS("http://www.w3.org/2000/svg", "line");
        line.setAttribute("x1", x1);
        line.setAttribute("y1", y1);
        line.setAttribute("x2", x2);
        line.setAttribute("y2", y2);
        line.setAttribute("stroke", "#333");
        line.setAttribute("stroke-width", w);
        svg.appendChild(line);
      }
    }

    window.addEventListener("load", drawConnections);
    window.addEventListener("resize", drawConnections);
  </script>
</body>
</html>
