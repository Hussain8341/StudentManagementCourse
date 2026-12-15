<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container py-5">
    <div class="hero p-4 p-md-5 mb-4 rounded-4">
        <p class="text-uppercase small fw-bold mb-2">Spring Boot MVC + Spring JDBC + JSP</p>
        <h1 class="display-6 fw-bold">Student Management System</h1>
        <p class="mb-0">A simple classroom project to practise Spring layers and Git version control.</p>
    </div>

    <div class="row g-4">
        <div class="col-lg-4">
            <div class="card shadow-sm border-0">
                <div class="card-body p-4">
                    <h2 class="h4 mb-3">Add a student</h2>
                    <form action="${pageContext.request.contextPath}/students" method="post">
                        <div class="mb-3">
                            <label class="form-label" for="name">Student name</label>
                            <input class="form-control" id="name" name="name" type="text"
                                   placeholder="e.g. Asha Kumar" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="email">Email address</label>
                            <input class="form-control" id="email" name="email" type="email"
                                   placeholder="asha@example.com" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="course">Course</label>
                            <input class="form-control" id="course" name="course" type="text"
                                   placeholder="e.g. Java Full Stack" required>
                        </div>
                        <button class="btn btn-primary w-100" type="submit">Save student</button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-lg-8">
            <div class="card shadow-sm border-0">
                <div class="card-body p-4">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h2 class="h4 mb-0">Student list</h2>
                        <span class="badge text-bg-primary">${students.size()} students</span>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Course</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="item" items="${students}">
                                <tr>
                                    <td>${item.id}</td>
                                    <td class="fw-semibold">${item.name}</td>
                                    <td>${item.email}</td>
                                    <td><span class="badge rounded-pill text-bg-light">${item.course}</span></td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty students}">
                                <tr>
                                    <td colspan="4" class="text-center text-secondary py-4">
                                        No students yet. Add the first student using the form.
                                    </td>
                                </tr>
                            </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <p class="text-secondary small mt-3">Database: H2 in-memory | Data resets when the application restarts.</p>
        </div>
    </div>
</div>
</body>
</html>
