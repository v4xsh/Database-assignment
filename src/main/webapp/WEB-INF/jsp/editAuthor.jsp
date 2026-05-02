<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Edit Author - LibraryHub</title>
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
                <a href="${pageContext.request.contextPath}/authors" class="back-link">← Back to Authors</a>

                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger">❌ ${errorMessage}</div>
                </c:if>

                <div class="card">
                    <h1 style="margin-bottom: 1.5rem;">Edit Author</h1>
                    <form action="${pageContext.request.contextPath}/authors/update/${author.id}" method="post">
                        <div class="form-group">
                            <label for="name">Full Name</label>
                            <input type="text" id="name" name="name" value="${author.name}" required>
                        </div>
                        <div class="form-group">
                            <label for="email">Email Address</label>
                            <input type="email" id="email" name="email" value="${author.email}" required>
                        </div>
                        <div class="form-group">
                            <label for="nationality">Nationality</label>
                            <input type="text" id="nationality" name="nationality" value="${author.nationality}"
                                required>
                        </div>
                        <div class="form-group">
                            <label for="birthYear">Birth Year</label>
                            <input type="number" id="birthYear" name="birthYear" value="${author.birthYear}" required>
                        </div>
                        <button type="submit" class="btn btn-success">Update Author</button>
                    </form>
                </div>
            </div>
        </body>

        </html>