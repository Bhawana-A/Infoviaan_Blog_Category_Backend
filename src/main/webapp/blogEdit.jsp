<%@page import="com.infoviaan.dao.CategoryDao"%>
<%@page import="com.infoviaan.model.Category"%>
<%@page import="java.util.List"%>
<%@page import="com.infoviaan.dao.BlogDao"%>
<%@page import="com.infoviaan.model.Blog"%>

<%
int id = Integer.parseInt(request.getParameter("id"));

BlogDao blogDao = new BlogDao();

Blog blog = blogDao.getBlogById(id);

CategoryDao categoryDao = new CategoryDao();

List<Category> categories = categoryDao.getAllCategories();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>Edit Blog</title>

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
	padding:40px 20px;
	display:flex;
	align-items:center;
	justify-content:center;
}

.edit-container{
	width:100%;
	max-width:950px;
	background:rgba(255,255,255,0.08);
	backdrop-filter:blur(10px);
	padding:35px;
	border-radius:20px;
	color:white;
	border:1px solid rgba(255,255,255,0.1);
	box-shadow:0 10px 30px rgba(0,0,0,0.3);
}

.page-title{
	font-size:34px;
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
	background:rgba(255,255,255,0.1);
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

.form-select option{
	background:#0f172a;
	color:white;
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

</style>

</head>
<body>

	<div class="edit-container">

		<a href="second_p.jsp" class="back-btn">

			<i class="fas fa-arrow-left"></i>

			Back to Blogs

		</a>

		<h1 class="page-title">

			Edit Blog

		</h1>

		<p class="page-subtitle">

			Update your technical article details.

		</p>

		<form action="${pageContext.request.contextPath}/updateBlog" method="post">

			<!-- Hidden Blog ID -->
			<input type="hidden"
				name="blogId"
				value="<%=blog.getBlogId()%>">

			<!-- Title -->
			<div class="mb-4">

				<label class="form-label">

					Blog Title

				</label>

				<input type="text"
					name="title"
					class="form-control"
					value="<%=blog.getTitle()%>"
					required>

			</div>

			<!-- Summary -->
			<div class="mb-4">

				<label class="form-label">

					Summary

				</label>

				<textarea
					name="summary"
					rows="3"
					class="form-control"><%=blog.getSummary()%></textarea>

			</div>

			<!-- Content -->
			<div class="mb-4">

				<label class="form-label">

					Blog Content

				</label>

				<textarea
					name="content"
					rows="8"
					class="form-control"
					required><%=blog.getContent()%></textarea>

			</div>

			<div class="row">

				<!-- Difficulty -->
				<div class="col-md-4 mb-4">

					<label class="form-label">

						Difficulty Level

					</label>

					<select
						name="difficultyLevel"
						class="form-select">

						<option value="Beginner"
						<%=blog.getDifficultyLevel().equals("Beginner") ? "selected" : ""%>>

							Beginner

						</option>

						<option value="Intermediate"
						<%=blog.getDifficultyLevel().equals("Intermediate") ? "selected" : ""%>>

							Intermediate

						</option>

						<option value="Advanced"
						<%=blog.getDifficultyLevel().equals("Advanced") ? "selected" : ""%>>

							Advanced

						</option>

					</select>

				</div>

				<!-- Read Time -->
				<div class="col-md-4 mb-4">

					<label class="form-label">

						Read Time

					</label>

					<input type="number"
						name="readTime"
						class="form-control"
						value="<%=blog.getReadTime()%>"
						required>

				</div>

				<!-- Category -->
				<div class="col-md-4 mb-4">

					<label class="form-label">

						Category

					</label>

					<select
						name="categoryId"
						class="form-select"
						required>

						<%
						for(Category cat : categories){
						%>

						<option
							value="<%=cat.getCategoryId()%>"
							<%=blog.getCategoryId() == cat.getCategoryId() ? "selected" : ""%>>

							<%=cat.getName()%>

						</option>

						<%
						}
						%>

					</select>

				</div>

			</div>

			<!-- Thumbnail -->
			<div class="mb-4">

				<label class="form-label">

					Thumbnail URL

				</label>

				<input type="text"
					name="thumbnailUrl"
					class="form-control"
					value="<%=blog.getThumbnailUrl()%>">

			</div>

			<!-- Update Button -->
			<button type="submit"
				class="btn-update">

				<i class="fas fa-pen-to-square"></i>

				Update Blog

			</button>

		</form>

	</div>

</body>
</html>