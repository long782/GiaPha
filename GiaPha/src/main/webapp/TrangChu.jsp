<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Danh sách gia phả</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet" />
<style>
body {
	background-color: #f8f9fa;
	font-family: "Segoe UI", sans-serif;
	overflow-x: hidden;
}

/* Navbar gradient */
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

.navbar .fw-semibold {
	font-size: 1rem;
}

/* Nội dung */
.content {
	padding: 30px 60px;
}

.add-btn {
	float: right;
	background-color: #198754;
	color: white;
	font-size: 0.9rem;
	border-radius: 20px;
	padding: 5px 12px;
	border: none;
}

.add-btn:hover {
	background-color: #157347;
}

/* Thẻ gia phả */
.family-card {
	width: 220px;
	background: white;
	border-radius: 10px;
	box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
	padding: 10px;
	text-align: center;
	transition: transform 0.2s;
}

.family-card:hover {
	transform: translateY(-5px);
}

.family-card img {
	width: 200px;
	height: 120px;
	border-radius: 8px;
	object-fit: cover;
	background-color: #dee2e6;
}

.card-container {
	display: flex;
	flex-wrap: wrap;
	gap: 20px;
	margin-top: 20px;
}

footer {
	text-align: center;
	padding: 15px;
	background-color: #f1f1f1;
	margin-top: 40px;
	font-size: 0.9rem;
	color: #666;
}
</style>
</head>

<body>
	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-dark">
		<div class="container-fluid">
			<a class="navbar-brand" href="#"> <img src="logo-giapha.png"
				alt="Logo" /> Gia phả
			</a>
			<div class="text-white fw-semibold">Welcome, user</div>
		</div>
	</nav>

	<!-- Nội dung -->
	<div class="content">
		<div class="d-flex justify-content-between align-items-center mb-3">
			<h4>Gia phả của tôi</h4>
			<button class="add-btn fs-6" >+ Thêm gia phả</button>
		</div>

		<div class="card-container">
			<!-- Gia phả 1 -->
			<a href="GiaPha.jsp" class="text-decoration-none text-dark">
				<div class="family-card">
					<img src="bia-giapha.png" alt="Ảnh gia phả" />
					<h6 class="mt-2 fw-semibold">Tên gia phả</h6>
					<p class="mb-0">Số thế hệ: 1</p>
					<p class="mb-0">Số thành viên: 10</p>
				</div>
			</a>

			<!-- Gia phả 2 -->
			<a href="GiaPha.jsp" class="text-decoration-none text-dark">
				<div class="family-card">
					<img src="bia-giapha.png" alt="Ảnh gia phả" />
					<h6 class="mt-2 fw-semibold">Tên gia phả</h6>
					<p class="mb-0">Số thế hệ: 1</p>
					<p class="mb-0">Số thành viên: 10</p>
				</div>
			</a>


			<!-- Gia phả 3 -->
			<a href="GiaPha.jsp" class="text-decoration-none text-dark">
				<div class="family-card">
					<img src="bia-giapha.png" alt="Ảnh gia phả" />
					<h6 class="mt-2 fw-semibold">Tên gia phả</h6>
					<p class="mb-0">Số thế hệ: 1</p>
					<p class="mb-0">Số thành viên: 10</p>
				</div>
			</a>


			<!-- Gia phả 4 -->
			<a href="GiaPha.jsp" class="text-decoration-none text-dark">
				<div class="family-card">
					<img src="bia-giapha.png" alt="Ảnh gia phả" />
					<h6 class="mt-2 fw-semibold">Tên gia phả</h6>
					<p class="mb-0">Số thế hệ: 1</p>
					<p class="mb-0">Số thành viên: 10</p>
				</div>
			</a>

		</div>
	</div>


	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
