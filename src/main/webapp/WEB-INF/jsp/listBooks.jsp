<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>All Books - LibraryHub</title>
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
                <c:if test="${not empty successMessage}">
                    <div class="alert alert-success">✅ ${successMessage}</div>
                </c:if>
                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger">❌ ${errorMessage}</div>
                </c:if>

                <div class="page-header">
                    <h1>All Books</h1>
                    <a href="${pageContext.request.contextPath}/books/add" class="btn btn-primary">+ Add Book</a>
                </div>

                <div class="table-wrapper">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Title</th>
                                <th>ISBN</th>
                                <th>Genre</th>
                                <th>Year</th>
                                <th>Price ($)</th>
                                <th>Author</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="book" items="${books}">
                                <tr>
                                    <td>${book.id}</td>
                                    <td>${book.title}</td>
                                    <td>${book.isbn}</td>
                                    <td>${book.genre}</td>
                                    <td>${book.publishedYear}</td>
                                    <td>${book.price}</td>
                                    <td>${book.author.name}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/books/edit/${book.id}"
                                            class="btn btn-warning btn-sm">Edit</a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty books}">
                                <tr>
                                    <td colspan="8" style="text-align:center; color: var(--text-secondary);">No books
                                        found.</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </body>

        </html>