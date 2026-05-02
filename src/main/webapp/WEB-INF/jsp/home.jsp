<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Library Management System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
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
        <div class="hero">
            <h1>Library Management System</h1>
            <p>Manage your collection of books and authors with ease. Create, view, and update records seamlessly.</p>
            <div class="hero-actions">
                <a href="${pageContext.request.contextPath}/authors" class="btn btn-primary">📝 Manage Authors</a>
                <a href="${pageContext.request.contextPath}/books" class="btn btn-success">📖 Manage Books</a>
                <a href="${pageContext.request.contextPath}/books/join" class="btn btn-warning">🔗 View Join Results</a>
            </div>
        </div>

        <div class="feature-grid">
            <div class="feature-card">
                <div class="icon">✍️</div>
                <h3>Create</h3>
                <p>Add new authors and books to your library with rich details and relationships.</p>
            </div>
            <div class="feature-card">
                <div class="icon">📋</div>
                <h3>Read</h3>
                <p>Browse your entire collection with a clean, organized view. See inner join results.</p>
            </div>
            <div class="feature-card">
                <div class="icon">🔄</div>
                <h3>Update</h3>
                <p>Edit existing records anytime. Keep your library information current and accurate.</p>
            </div>
        </div>
    </div>
</body>
</html>
