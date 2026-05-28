<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@page import="java.util.List"%>
<%@page import="com.infoviaan.dao.BlogDao"%>
<%@page import="com.infoviaan.model.Blog"%>
<%@page import="com.infoviaan.dao.CategoryDao"%>
<%@page import="com.infoviaan.model.Category"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8" name="viewport"
	content="width=device-width, initial-scale=1.0">
<title>Academic Precision in Programming - Infoviaan</title>
<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
	crossorigin="anonymous">

<!-- Font Awesome -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css"
	integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw=="
	crossorigin="anonymous" referrerpolicy="no-referrer" />

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com" rel="preconnect" />
<link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect" />
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&amp;display=swap"
	rel="stylesheet" />

<!-- Custom CSS -->
<link rel="stylesheet" href="second_p.css">






<!-- Fetch Blog and categorys data  -->
<%
BlogDao blogDao = new BlogDao();

CategoryDao categoryDao = new CategoryDao();

List<Category> categories = categoryDao.getAllCategories();

String catId = request.getParameter("category");

String difficulty = request.getParameter("difficulty");

List<Blog> blogs;

if (catId != null && difficulty != null) {

	blogs = blogDao.getBlogsByCategoryAndDifficulty(Integer.parseInt(catId), difficulty);

} else if (catId != null) {

	blogs = blogDao.getBlogsByCategory(Integer.parseInt(catId));

} else if (difficulty != null) {

	blogs = blogDao.getBlogsByDifficulty(difficulty);

} else {

	blogs = blogDao.getAllBlogs();
}
%>

</head>
<body>
	<!-- header section starts here -->
	<header class="header-gradient text-white position-relative z-3">
		<div class="container-fluid px-5 mx-auto  py-5">
			<div class="d-flex align-items-center justify-content-between px-3">
				<div>
					<h1 class="fs-1 fw-bold mb-2">Academic Precision in
						Programming</h1>
					<p class="fs-6 opacity-75 text-white" style="width: 800px;">Explore
						our curated collection of technical documentation and rigorous
						assessments. Master languages through a structured,
						documentary-style learning environment.</p>
				</div>
				<div class="d-none d-md-block">
					<div class="rounded-circle glass p-1 float-animation"
						style="width: 128px; height: 128px;">
						<div
							class="w-100 h-100 rounded-circle d-flex align-items-center justify-content-center">
							<i class="fas fa-code fs-1"></i>
						</div>
					</div>
				</div>
			</div>
		</div>
	</header>
	<!-- header section ends here -->


	<div class="containers">
		<div class="main-layout">
			<!-- Sidebar -->
			<aside class="sidebar">
				<div class="sidebar-section">

					<h3>Difficulty Level</h3>

					<div class="difficulty-options">

						<button
							class="option-btn <%="Beginner".equalsIgnoreCase(difficulty) ? "active" : ""%>"
							onclick="window.location.href='addBlog.jsp?difficulty=Beginner<%=catId != null ? "&category=" + catId : ""%>'">

							<i class="fas fa-seedling"></i> Beginner

						</button>


						<button
							class="option-btn <%="Intermediate".equalsIgnoreCase(difficulty) ? "active" : ""%>"
							onclick="window.location.href='addBlog.jsp?difficulty=Intermediate<%=catId != null ? "&category=" + catId : ""%>'">

							<i class="fas fa-chart-line"></i> Intermediate

						</button>


						<button
							class="option-btn <%="Advanced".equalsIgnoreCase(difficulty) ? "active" : ""%>"
							onclick="window.location.href='addBlog.jsp?difficulty=Advanced<%=catId != null ? "&category=" + catId : ""%>'">

							<i class="fas fa-rocket"></i> Advanced

						</button>

					</div>

				</div>

				<div class="sidebar-section">

					<h3>Categories</h3>

					<button class="btn btn-sm btn-light"
						onclick="window.location.href='categorySettings.jsp'">

						<i class="fa-solid fa-gear"></i>

					</button>

					<button class="option-btn m-2 add-category-btn"
						onclick="window.location.href='addCategory.jsp'">ADD
						CATEGORY</button>

					<div class="topic-options">

						<%
						for (Category cat : categories) {
						%>

						<button
							class="option-btn <%=(catId != null && Integer.parseInt(catId) == cat.getCategoryId()) ? "active" : ""%>"
							onclick="window.location.href='addBlog.jsp?category=<%=cat.getCategoryId()%><%=difficulty != null ? "&difficulty=" + difficulty : ""%>'">

							<i class="<%=cat.getIconClass()%>"></i>

							<%=cat.getName()%>

						</button>

						<%
						}
						%>

					</div>

				</div>
			</aside>

			<!-- Main Content -->
			<main class="content">
				<div class="content-header">
					<h2>Programming Language Modules</h2>
					<p>Explore our comprehensive learning paths for modern
						programming languages</p>

					<button class="option-btn active"
						onclick="window.location.href='addBlogForm.jsp'">ADD BLOG</button>
				</div>

				<div class="modules-grid">

					<%
					for (Blog blog : blogs) {
					%>

					<div class="module-card">

						<!-- Blog Thumbnail -->
						<div class="module-icon">

							<img src="<%=blog.getThumbnailUrl()%>" alt="thumbnail"
								style="width: 90px; height: 90px; border-radius: 16px; object-fit: cover; border: 2px solid rgba(255, 255, 255, 0.1);">

						</div>

						<!-- Blog Title -->
						<h3 class="module-name">

							<%=blog.getTitle()%>

						</h3>

						<!-- Blog Summary -->
						<p class="module-description">

							<%=blog.getSummary()%>

						</p>

						<!-- Blog Stats -->
						<div class="module-stats">

							<!-- Difficulty -->
							<div class="stat-item">

								<div class="stat-icon-lable">

									<i class="fas fa-layer-group"></i> <span> <%=blog.getDifficultyLevel()%>

									</span>

								</div>

							</div>

							<!-- Read Time -->
							<div class="stat-item">

								<div class="stat-icon-lable">

									<i class="fas fa-clock"></i> <span> <%=blog.getReadTime()%>
										min

									</span>

								</div>

							</div>

						</div>

						<!-- Explore Button -->
						<a href="viewBlog.jsp?id=<%=blog.getBlogId()%>"
							class="explore-btn text-decoration-none d-inline-block text-center">

							Explore Module </a>


						<div class="d-flex gap-2 mt-3 justify-content-center">

							<!-- Edit Button -->
							<a href="blogEdit.jsp?id=<%=blog.getBlogId()%>"
								class="btn btn-sm px-3"
								style="background: #1e40af; color: white; border: none; border-radius: 8px;">

								<i class="fa-solid fa-pen"></i> Edit

							</a>

							<!-- Delete Button -->
							<a href="deleteBlog?id=<%=blog.getBlogId()%>"
								class="btn btn-sm btn-danger px-3" style="border-radius: 8px;"
								onclick="return confirm('Delete this blog?')"> <i
								class="fa-solid fa-trash"></i> Delete

							</a>

						</div>

					</div>

					<%
					}
					%>



				</div>
				<!-- Validate Your Mastery Section -->
				<section class="institutional-section">
					<div class="container">
						<div class="row align-items-start">
							<div class="col-lg-6">
								<div class="institutional-content">
									<p class="validation-subtitle">Institutional Standard</p>
									<h3 class="validation-title">Validate Your Mastery</h3>
									<p class="validation-text">Every language path concludes
										with a formal assessment. Our tests are designed by industry
										veterans to ensure your skills meet high-level corporate
										expectations.</p>
									<button class="btn validate-btn">
										Begin Assessment <i class="fa-regular fa-paper-plane"></i>
									</button>
								</div>
							</div>

							<div class="col-lg-6">
								<div class="code-block">
									<div class="code-head">
										<p>
											<span class="circle1"></span> <span class="circle2"></span> <span
												class="circle3"></span>
										</p>
										<p class="comment">test_validation.py</p>
									</div>

									<pre>
										<code>
											<span class="keyword">def</span> validate_logic<span
												class="function">(node):</span>
    <span class="comment1"># Verify structural integrity</span>
    <span class="keyword">if not</span> <span class="function">node.header:</span>
        <span class="keyword">raise</span> <span class="function">Error(</span><span
												class="string">"Null Header"</span><span class="function">)</span>
    
    matrix = <span class="function">[[0] * 8</span> <span
												class="keyword">for _ in </span><span class="function">range(8)]</span>   
    <span class="keyword">return</span> matrix.<span class="function">process()</span>

</code>
									</pre>
								</div>
							</div>
						</div>
					</div>
				</section>
			</main>

		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
		crossorigin="anonymous"></script>

	<script>
        // Difficulty selection
        function selectDifficulty(button) {
            document.querySelectorAll('.difficulty-options .option-btn').forEach(btn => {
                btn.classList.remove('active');
            });
            button.classList.add('active');

            // Here you would typically filter modules based on difficulty
            console.log('Selected difficulty:', button.textContent.trim());
        }

        // Topic selection
        function selectTopic(button) {
            document.querySelectorAll('.topic-options .option-btn').forEach(btn => {
                btn.classList.remove('active');
            });
            button.classList.add('active');

            // Here you would typically filter modules based on topic
            console.log('Selected topic:', button.textContent.trim());
        }

        // Explore module function
        function exploreModule(language) {
            // Create a toast notification
            showToast(`Exploring ${language} modules...`);

            // Here you would typically navigate to the module page
            console.log('Exploring module:', language);
        }

        // Add CSS animations
        const style = document.createElement('style');
        style.textContent = `
            @keyframes slideIn {
                from {
                    transform: translateX(100%);
                    opacity: 0;
                }
                to {
                    transform: translateX(0);
                    opacity: 1;
                }
            }
            
            @keyframes slideOut {
                from {
                    transform: translateX(0);
                    opacity: 1;
                }
                to {
                    transform: translateX(100%);
                    opacity: 0;
                }
            }
        `;
        document.head.appendChild(style);

        // Add hover effects to module cards
        document.querySelectorAll('.module-card').forEach(card => {
            card.addEventListener('mouseenter', function () {
                this.style.transform = 'translateY(-5px)';
            });

            card.addEventListener('mouseleave', function () {
                this.style.transform = 'translateY(0)';
            });
        });
    </script>
</body>
</html>