<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>All Authors - LibraryHub</title>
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
                    <h1>All Authors</h1>
                    <a href="${pageContext.request.contextPath}/authors/add" class="btn btn-primary">+ Add Author</a>
                </div>

                <div class="table-wrapper">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Nationality</th>
                                <th>Birth Year</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="author" items="${authors}">
                                <tr>
                                    <td>${author.id}</td>
                                    <td>${author.name}</td>
                                    <td>${author.email}</td>
                                    <td>${author.nationality}</td>
                                    <td>${author.birthYear}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/authors/edit/${author.id}"
                                            class="btn btn-warning btn-sm">Edit</a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty authors}">
                                <tr>
                                    <td colspan="6" style="text-align:center; color: var(--text-secondary);">No authors
                                        found.</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </body>

        </html>