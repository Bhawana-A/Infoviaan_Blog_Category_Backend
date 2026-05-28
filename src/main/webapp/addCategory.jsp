<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Add Category</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" />

<!-- Google Font -->
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
	rel="stylesheet">

<style>

*{
	margin:0;
	padding:0;
	box-sizing:border-box;
	font-family: 'Inter', sans-serif;
}

body{
	background: linear-gradient(135deg,#0f172a,#1e293b);
	min-height:100vh;
	display:flex;
	align-items:center;
	justify-content:center;
	padding:40px 20px;
}

.form-container{
	width:100%;
	max-width:650px;
	background: rgba(255,255,255,0.08);
	backdrop-filter: blur(10px);
	border:1px solid rgba(255,255,255,0.1);
	border-radius:20px;
	padding:35px;
	color:white;
	box-shadow:0 10px 30px rgba(0,0,0,0.3);
}

.form-title{
	font-size:32px;
	font-weight:700;
	margin-bottom:10px;
}

.form-subtitle{
	color:#cbd5e1;
	margin-bottom:30px;
}

.form-label{
	font-weight:600;
	margin-bottom:8px;
}

.form-control{
	background: rgba(255,255,255,0.08);
	border:1px solid rgba(255,255,255,0.15);
	color:white;
	padding:12px;
	border-radius:12px;
}

.form-control:focus{
	background: rgba(255,255,255,0.1);
	color:white;
	box-shadow:none;
	border-color:#38bdf8;
}

.form-control::placeholder{
	color:#cbd5e1;
}

.btn-submit{
	width:100%;
	padding:14px;
	border:none;
	border-radius:12px;
	background: linear-gradient(135deg,#06b6d4,#3b82f6);
	color:white;
	font-weight:600;
	font-size:16px;
	transition:0.3s;
}

.btn-submit:hover{
	transform:translateY(-2px);
	box-shadow:0 8px 20px rgba(59,130,246,0.4);
}

.icon-preview{
	font-size:30px;
	margin-top:15px;
	color:#38bdf8;
}

.back-btn{
	text-decoration:none;
	color:white;
	display:inline-block;
	margin-bottom:20px;
	font-size:14px;
}

.back-btn:hover{
	color:#38bdf8;
}

</style>

</head>
<body>

	<div class="form-container">

		<a href="index.jsp" class="back-btn">
			<i class="fas fa-arrow-left"></i> Back to Home
		</a>

		<h1 class="form-title">Add New Category</h1>

		<p class="form-subtitle">
			Create a new programming category for your learning platform.
		</p>

		<form action="${pageContext.request.contextPath}/admin/addCategory"
			method="post">

			<!-- Category Name -->
			<div class="mb-4">
				<label class="form-label">Category Name</label>

				<input type="text"
					name="categoryName"
					class="form-control"
					placeholder="Enter category name"
					required>
			</div>

			<!-- Description -->
			<div class="mb-4">
				<label class="form-label">Description</label>

				<textarea
					name="categoryDesc"
					class="form-control"
					rows="4"
					placeholder="Enter category description"></textarea>
			</div>

			<!-- Icon Class -->
			<div class="mb-4">

				<label class="form-label">Font Awesome Icon</label>

				<input type="text"
					name="categoryIcon"
					id="iconInput"
					class="form-control"
					placeholder="Example: fas fa-server"
					onkeyup="previewIcon()">

				<div class="icon-preview">
					<i id="previewIcon" class="fas fa-icons"></i>
				</div>

				<small class="text-light">
					Examples:
					fas fa-server,
					fas fa-database,
					fas fa-brain
				</small>

			</div>

			<!-- Submit Button -->
			<button type="submit" class="btn-submit">
				<i class="fas fa-plus-circle"></i>
				Add Category
			</button>

		</form>

	</div>

<script>

function previewIcon(){

	let iconClass =
		document.getElementById("iconInput").value;

	let icon =
		document.getElementById("previewIcon");

	icon.className = iconClass;
}

</script>

</body>
</html>