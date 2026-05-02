<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Edit Book - LibraryHub</title>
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
                    <h1 style="margin-bottom: 1.5rem;">Edit Book</h1>
                    <form action="${pageContext.request.contextPath}/books/update/${book.id}" method="post">
                        <div class="form-group">
                            <label for="title">Book Title</label>
                            <input type="text" id="title" name="title" value="${book.title}" required>
                        </div>
                        <div class="form-group">
                            <label for="isbn">ISBN</label>
                            <input type="text" id="isbn" name="isbn" value="${book.isbn}" required>
                        </div>
                        <div class="form-group">
                            <label for="genre">Genre</label>
                            <input type="text" id="genre" name="genre" value="${book.genre}" required>
                        </div>
                        <div class="form-group">
                            <label for="publishedYear">Published Year</label>
                            <input type="number" id="publishedYear" name="publishedYear" value="${book.publishedYear}"
                                required>
                        </div>
                        <div class="form-group">
                            <label for="price">Price ($)</label>
                            <input type="number" step="0.01" id="price" name="price" value="${book.price}" required>
                        </div>
                        <div class="form-group">
                            <label for="authorId">Author</label>
                            <select id="authorId" name="author.id" required>
                                <c:forEach var="author" items="${authors}">
                                    <option value="${author.id}" ${author.id==book.author.id ? 'selected' : '' }>
                                        ${author.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-success">Update Book</button>
                    </form>
                </div>
            </div>
        </body>

        </html>