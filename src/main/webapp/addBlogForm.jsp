<%@page import="java.util.List"%>
<%@page import="com.infoviaan.dao.CategoryDao"%>
<%@page import="com.infoviaan.model.Category"%>

<%
CategoryDao dao = new CategoryDao();
List<Category> categories = dao.getAllCategories();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>Add Blog</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">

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
	padding:40px 20px;
	display:flex;
	align-items:center;
	justify-content:center;
}

.blog-form-container{
	width:100%;
	max-width:900px;
	background:rgba(255,255,255,0.08);
	backdrop-filter:blur(12px);
	padding:35px;
	border-radius:22px;
	color:white;
	border:1px solid rgba(255,255,255,0.1);
	box-shadow:0 10px 30px rgba(0,0,0,0.4);
}

.form-title{
	font-size:34px;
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

.form-control,
.form-select{
	background:rgba(255,255,255,0.08);
	border:1px solid rgba(255,255,255,0.15);
	color:white;
	border-radius:12px;
	padding:12px;
}

.form-control:focus,
.form-select:focus{
	background:rgba(255,255,255,0.12);
	color:white;
	box-shadow:none;
	border-color:#38bdf8;
}

.form-control::placeholder{
	color:#cbd5e1;
}

textarea{
	resize:none;
}

/* DROPDOWN FIX */
.form-select option{
	background:#0f172a;
	color:white;
}

.btn-submit{
	width:100%;
	padding:14px;
	border:none;
	border-radius:12px;
	background:linear-gradient(135deg,#06b6d4,#3b82f6);
	color:white;
	font-weight:600;
	font-size:16px;
	transition:0.3s;
}

.btn-submit:hover{
	transform:translateY(-2px);
	box-shadow:0 8px 20px rgba(59,130,246,0.4);
}

.back-btn{
	text-decoration:none;
	color:white;
	display:inline-block;
	margin-bottom:20px;
	font-weight:500;
}

.back-btn:hover{
	color:#38bdf8;
}

.alert{
	border-radius:12px;
}

</style>

</head>

<body>

<div class="blog-form-container">

	<a href="addBlog.jsp" class="back-btn">
		<i class="fas fa-arrow-left"></i>
		Back to Blogs
	</a>

	<h1 class="form-title">
		Add New Blog
	</h1>

	<p class="form-subtitle">
		Create and publish a technical article.
	</p>

	<!-- Success Message -->
	<%
	String msg = request.getParameter("msg");
	String error = request.getParameter("error");

	if(msg != null){
	%>

	<div class="alert alert-success">
		<%=msg%>
	</div>

	<%
	}

	if(error != null){
	%>

	<div class="alert alert-danger">
		<%=error%>
	</div>

	<%
	}
	%>

	<form action="${pageContext.request.contextPath}/addBlog"
		method="post">

		<!-- TITLE -->
		<div class="mb-4">

			<label class="form-label">
				Blog Title
			</label>

			<input type="text"
				name="title"
				class="form-control"
				placeholder="Enter blog title"
				required>

		</div>

		<!-- SUMMARY -->
		<div class="mb-4">

			<label class="form-label">
				Summary
			</label>

			<textarea
				name="summary"
				rows="3"
				class="form-control"
				placeholder="Short summary"></textarea>

		</div>

		<!-- CONTENT -->
		<div class="mb-4">

			<label class="form-label">
				Blog Content
			</label>

			<textarea
				name="content"
				rows="8"
				class="form-control"
				placeholder="Write detailed content..."
				required></textarea>

		</div>

		<div class="row">

			<!-- DIFFICULTY -->
			<div class="col-md-4 mb-4">

				<label class="form-label">
					Difficulty
				</label>

				<select
					name="difficultyLevel"
					class="form-select">

					<option value="Beginner">
						Beginner
					</option>

					<option value="Intermediate">
						Intermediate
					</option>

					<option value="Advanced">
						Advanced
					</option>

				</select>

			</div>

			<!-- READ TIME -->
			<div class="col-md-4 mb-4">

				<label class="form-label">
					Read Time
				</label>

				<input type="number"
					name="readTime"
					class="form-control"
					placeholder="Minutes"
					required>

			</div>

			<!-- CATEGORY -->
			<div class="col-md-4 mb-4">

				<label class="form-label">
					Category
				</label>

				<select
					name="categoryId"
					class="form-select"
					required>

					<option value="">
						Select Category
					</option>

					<%
					for(Category cat : categories){
					%>

					<option value="<%=cat.getCategoryId()%>">

						<%=cat.getName()%>

					</option>

					<%
					}
					%>

				</select>

			</div>

		</div>

		<!-- THUMBNAIL -->
		<div class="mb-4">

			<label class="form-label">
				Thumbnail URL
			</label>

			<input type="text"
				name="thumbnailUrl"
				class="form-control"
				placeholder="Enter image URL">

		</div>

		<button type="submit"
			class="btn-submit">

			<i class="fas fa-plus-circle"></i>

			Add Blog

		</button>

	</form>

</div>

</body>
</html>