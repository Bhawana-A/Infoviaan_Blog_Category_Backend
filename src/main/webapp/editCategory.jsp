<%@page import="com.infoviaan.dao.CategoryDao"%>
<%@page import="com.infoviaan.model.Category"%>

<%
int id = Integer.parseInt(request.getParameter("id"));

CategoryDao dao = new CategoryDao();

Category category = dao.getCategoryById(id);
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>Edit Category</title>

<!-- Bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">

<!-- Google Font -->
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
	rel="stylesheet">

<style>

*{
	margin:0;
	padding:0;
	box-sizing:border-box;
	font-family:'Inter',sans-serif;
}

body{
	background:linear-gradient(135deg,#0f172a,#1e293b);
	min-height:100vh;
	display:flex;
	align-items:center;
	justify-content:center;
	padding:30px;
}

.edit-box{
	width:100%;
	max-width:700px;
	background:rgba(255,255,255,0.08);
	backdrop-filter:blur(10px);
	padding:35px;
	border-radius:22px;
	border:1px solid rgba(255,255,255,0.1);
	color:white;
	box-shadow:0 10px 30px rgba(0,0,0,0.3);
}

.page-title{
	font-size:32px;
	font-weight:700;
	margin-bottom:10px;
}

.page-subtitle{
	color:#cbd5e1;
	margin-bottom:30px;
}

.form-label{
	font-weight:600;
	margin-bottom:8px;
}

.form-control{
	background:rgba(255,255,255,0.08);
	border:1px solid rgba(255,255,255,0.15);
	color:white;
	border-radius:12px;
	padding:12px;
}

.form-control:focus{
	background:rgba(255,255,255,0.1);
	color:white;
	box-shadow:none;
	border-color:#38bdf8;
}

.form-control::placeholder{
	color:#cbd5e1;
}

.btn-update{
	width:100%;
	padding:14px;
	border:none;
	border-radius:12px;
	background:linear-gradient(135deg,#2563eb,#1d4ed8);
	color:white;
	font-weight:600;
	font-size:16px;
	transition:0.3s;
}

.btn-update:hover{
	transform:translateY(-2px);
	box-shadow:0 8px 20px rgba(37,99,235,0.4);
}

.back-btn{
	text-decoration:none;
	color:white;
	display:inline-block;
	margin-bottom:20px;
}

.back-btn:hover{
	color:#38bdf8;
}

.icon-preview{
	width:70px;
	height:70px;
	border-radius:16px;
	background:#1e293b;
	display:flex;
	align-items:center;
	justify-content:center;
	font-size:28px;
	margin:auto;
	margin-top:15px;
}

</style>

</head>

<body>

<div class="edit-box">

	<a href="categorySettings.jsp"
		class="back-btn">

		<i class="fas fa-arrow-left"></i>

		Back to Categories

	</a>

	<h1 class="page-title">

		Edit Category

	</h1>

	<p class="page-subtitle">

		Update category details below.

	</p>

	<form
		action="${pageContext.request.contextPath}/updateCategoryServlet"
		method="post">

		<!-- Hidden ID -->
		<input type="hidden"
			name="categoryId"
			value="<%=category.getCategoryId()%>">

		<!-- Name -->
		<div class="mb-4">

			<label class="form-label">

				Category Name

			</label>

			<input
				type="text"
				name="name"
				class="form-control"
				value="<%=category.getName()%>"
				required>

		</div>

		<!-- Description -->
		<div class="mb-4">

			<label class="form-label">

				Description

			</label>

			<textarea
				name="description"
				rows="4"
				class="form-control"
				required><%=category.getDescription()%></textarea>

		</div>

		<!-- Icon -->
		<div class="mb-4">

			<label class="form-label">

				Font Awesome Icon Class

			</label>

			<input
				type="text"
				name="iconClass"
				class="form-control"
				value="<%=category.getIconClass()%>"
				required>

			<div class="icon-preview">

				<i class="<%=category.getIconClass()%>"></i>

			</div>

		</div>

		<!-- Button -->
		<button
			type="submit"
			class="btn-update">

			<i class="fa-solid fa-pen-to-square"></i>

			Update Category

		</button>

	</form>

</div>

</body>
</html>