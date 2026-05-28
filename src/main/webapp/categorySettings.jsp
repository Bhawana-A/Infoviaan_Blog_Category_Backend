<%@page import="java.util.List"%>
<%@page import="com.infoviaan.dao.CategoryDao"%>
<%@page import="com.infoviaan.model.Category"%>

<%
CategoryDao dao = new CategoryDao();

List<Category> categories =
dao.getAllCategories();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Category Settings</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">

<style>
body {
	background: #0f172a;
	color: white;
	font-family: Arial;
	padding: 40px;
}

.table-container {
	background: #1e293b;
	padding: 30px;
	border-radius: 20px;
}

.table {
	color: white;
}

.table thead {
	background: #334155;
}

.btn-edit {
	background: #2563eb;
	color: white;
	border: none;
}

.btn-delete {
	background: #dc2626;
	color: white;
	border: none;
}

.btn-add {
	background: #16a34a;
	color: white;
	border: none;
}

.icon-box {
	font-size: 20px;
}

.back-btn {
	text-decoration: none;
	color: white;
	display: inline-block;
	margin-bottom: 30px;
	font-size: 15px;
}

.back-btn:hover {
	color: #38bdf8;
}
</style>

</head>

<body>

	<div class="container">


		<a href="addBlog.jsp" class="back-btn"> <i
			class="fas fa-arrow-left"></i> Back to Home

		</a>

		<div class="table-container">

			<div class="d-flex justify-content-between align-items-center mb-4">

				<h2>

					<i class="fa-solid fa-gear"></i> Category Settings

				</h2>

				<button class="btn btn-add"
					onclick="window.location.href='addCategory.jsp'">

					<i class="fa-solid fa-plus"></i> Add Category

				</button>

			</div>

			<table class="table table-bordered table-hover align-middle">

				<thead>

					<tr>

						<th>ID</th>

						<th>Icon</th>

						<th>Name</th>

						<th>Description</th>

						<th width="180">Action</th>

					</tr>

				</thead>

				<tbody>

					<%
			for(Category cat : categories){
			%>

					<tr>

						<td><%=cat.getCategoryId()%></td>

						<td class="icon-box"><i class="<%=cat.getIconClass()%>"></i>

						</td>

						<td><%=cat.getName()%></td>

						<td><%=cat.getDescription()%></td>

						<td>

							<div class="d-flex gap-2">

								<a href="editCategory.jsp?id=<%=cat.getCategoryId()%>"
									class="btn btn-edit btn-sm"> <i class="fa-solid fa-pen"></i>

									Edit

								</a> <a href="deleteCategory?id=<%=cat.getCategoryId()%>"
									class="btn btn-delete btn-sm"
									onclick="return confirm('Delete this category?')"> <i
									class="fa-solid fa-trash"></i> Delete

								</a>

							</div>

						</td>

					</tr>

					<%
			}
			%>

				</tbody>

			</table>

		</div>

	</div>

</body>
</html>