<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Books & Authors (Inner Join) - LibraryHub</title>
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
                <div class="page-header">
                    <h1>📊 Inner Join: Books & Authors</h1>
                </div>
                <p style="color: var(--text-secondary); margin-bottom: 1.5rem;">
                    This view uses a custom <strong>JPQL INNER JOIN</strong> query to fetch all books along with their
                    associated author details.
                </p>

                <div class="table-wrapper">
                    <table>
                        <thead>
                            <tr>
                                <th>Book ID</th>
                                <th>Book Title</th>
                                <th>ISBN</th>
                                <th>Genre</th>
                                <th>Year</th>
                                <th>Price ($)</th>
                                <th>Author Name</th>
                                <th>Author Email</th>
                                <th>Nationality</th>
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
                                    <td>${book.author.email}</td>
                                    <td>${book.author.nationality}</td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty books}">
                                <tr>
                                    <td colspan="9" style="text-align:center; color: var(--text-secondary);">No join
                                        results found.</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </body>

        </html>