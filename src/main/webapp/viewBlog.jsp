<%@page import="com.infoviaan.dao.BlogDao"%>
<%@page import="com.infoviaan.model.Blog"%>

<%
String idStr = request.getParameter("id");

if(idStr == null){
	response.sendRedirect("index.jsp");
	return;
}

int blogId = Integer.parseInt(idStr);

BlogDao dao = new BlogDao();

Blog blog = dao.getBlogById(blogId);

if(blog == null){
	response.sendRedirect("index.jsp");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>

	<%= blog.getTitle() %>

</title>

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
	background:#0f172a;
	color:white;
}

.blog-wrapper{
	max-width:1000px;
	margin:auto;
	padding:50px 20px;
}

.back-btn{
	text-decoration:none;
	color:white;
	display:inline-block;
	margin-bottom:30px;
	font-size:15px;
}

.back-btn:hover{
	color:#38bdf8;
}

.blog-card{

	background:rgba(255,255,255,0.05);

	padding:40px;

	border-radius:24px;

	box-shadow:0 10px 30px rgba(0,0,0,0.3);
}

.blog-thumbnail{

	width:180px;

	height:180px;

	object-fit:cover;

	border-radius:20px;

	display:block;

	margin:auto;

	margin-bottom:30px;

	border:3px solid rgba(255,255,255,0.1);
}

.blog-title{

	font-size:42px;

	font-weight:700;

	text-align:center;

	margin-bottom:20px;
}

.blog-summary{

	text-align:center;

	font-size:18px;

	color:#cbd5e1;

	line-height:1.9;

	margin-bottom:30px;
}

.blog-meta{

	display:flex;

	justify-content:center;

	gap:20px;

	flex-wrap:wrap;

	margin-bottom:40px;
}

.meta-box{

	background:rgba(255,255,255,0.08);

	padding:12px 20px;

	border-radius:14px;

	font-size:15px;
}

.blog-content{

	background:rgba(255,255,255,0.03);

	padding:35px;

	border-radius:20px;

	line-height:2.1;

	font-size:18px;

	color:#e2e8f0;

	white-space:pre-line;
}

</style>

</head>

<body>

	<div class="blog-wrapper">

		<a href="addBlog.jsp"
			class="back-btn">

			<i class="fas fa-arrow-left"></i>

			Back to Home

		</a>

		<div class="blog-card">

			<!-- Thumbnail -->
			<img
				src="<%= blog.getThumbnailUrl() %>"
				class="blog-thumbnail">

			<!-- Title -->
			<h1 class="blog-title">

				<%= blog.getTitle() %>

			</h1>

			<!-- Summary -->
			<p class="blog-summary">

				<%= blog.getSummary() %>

			</p>

			<!-- Meta -->
			<div class="blog-meta">

				<div class="meta-box">

					<i class="fas fa-layer-group"></i>

					<%= blog.getDifficultyLevel() %>

				</div>

				<div class="meta-box">

					<i class="fas fa-clock"></i>

					<%= blog.getReadTime() %> min read

				</div>

			</div>

			<!-- Full Content -->
			<div class="blog-content">

				<%= blog.getContent() %>

			</div>

		</div>

	</div>

</body>
</html> 