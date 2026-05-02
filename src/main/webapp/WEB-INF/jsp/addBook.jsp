<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Add Book - LibraryHub</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
                rel="stylesheet">
        </head>

        <body>
            <nav class="navbar">
                <span class="brand">📚 LibraryHub</span>
                <ul class="nav-links">
                    <li><a href="${pageContext.request.contextPath}/">Home</a></li>
                    <li><a href="${pageContext.request.contextPath}/authors">Authors</a></li>
                    <li><a href="${pageContext.request.contextPath}/books">Books</a></li>
                    <li><a href="${pageContext.request.contextPath}/books/join">Join View</a></li>
                </ul>
            </nav>

            <div class="container">
                <a href="${pageContext.request.contextPath}/books" class="back-link">← Back to Books</a>

                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger">❌ ${errorMessage}</div>
                </c:if>

                <div class="card">
                    <h1 style="margin-bottom: 1.5rem;">Add New Book</h1>
                    <form action="${pageContext.request.contextPath}/books/save" method="post">
                        <div class="form-group">
                            <label for="title">Book Title</label>
                            <input type="text" id="title" name="title" placeholder="e.g. The Great Gatsby" required>
                        </div>
                        <div class="form-group">
                            <label for="isbn">ISBN</label>
                            <input type="text" id="isbn" name="isbn" placeholder="e.g. 978-0743273565" required>
                        </div>
                        <div class="form-group">
                            <label for="genre">Genre</label>
                            <input type="text" id="genre" name="genre" placeholder="e.g. Fiction" required>
                        </div>
                        <div class="form-group">
                            <label for="publishedYear">Published Year</label>
                            <input type="number" id="publishedYear" name="publishedYear" placeholder="e.g. 1925"
                                required>
                        </div>
                        <div class="form-group">
                            <label for="price">Price ($)</label>
                            <input type="number" step="0.01" id="price" name="price" placeholder="e.g. 12.99" required>
                        </div>
                        <div class="form-group">
                            <label for="authorId">Author</label>
                            <select id="authorId" name="author.id" required>
                                <option value="">-- Select Author --</option>
                                <c:forEach var="author" items="${authors}">
                                    <option value="${author.id}">${author.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-primary">Save Book</button>
                    </form>
                </div>
            </div>
        </body>

        </html>