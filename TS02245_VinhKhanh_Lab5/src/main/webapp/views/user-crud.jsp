<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý người dùng</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css">
</head>

<body>
<div class="container mt-3">
    <c:if test="${not empty message}">
        <div class="alert alert-info">${message}</div>
    </c:if>

    <c:url var="url" value="/crud"/>

    <form action="${url}/index" method="post">
        <div class="row g-3">
            <div class="col-md-6">
                <label class="form-label">ID</label>
                <input name="id" value="${user.id}" type="text" class="form-control" required>
            </div>
            <div class="col-md-6">
                <label class="form-label">Họ và tên</label>
                <input name="fullname" value="${user.fullname}" type="text" class="form-control" required>
            </div>
            <div class="col-md-6">
                <label class="form-label">Mật khẩu</label>
                <input name="password" value="${user.password}" type="password" class="form-control" required>
            </div>
            <div class="col-md-6">
                <label class="form-label">Email</label>
                <input name="email" value="${user.email}" type="email" class="form-control" required>
            </div>

            <div class="col-12">
                <div class="form-check form-check-inline">
                    <input name="admin" value="true" ${user.admin ? 'checked' : ''} type="radio"
                           class="form-check-input" id="roleAdmin">
                    <label class="form-check-label" for="roleAdmin">Admin</label>
                </div>
                <div class="form-check form-check-inline">
                    <input name="admin" value="false" ${!user.admin ? 'checked' : ''} type="radio"
                           class="form-check-input" id="roleUser">
                    <label class="form-check-label" for="roleUser">User</label>
                </div>
            </div>

            <div class="col-12 mt-3">
                <button formaction="${url}/create" class="btn btn-primary">Create</button>
                <button formaction="${url}/update" class="btn btn-warning">Update</button>
                <button formaction="${url}/delete" class="btn btn-danger"
                        onclick="return confirm('Bạn có chắc muốn xóa?')">Delete
                </button>
                <button formaction="${url}/reset" class="btn btn-secondary">Reset</button>
            </div>
        </div>
    </form>

    <hr>

    <ul class="nav nav-tabs" id="myTab" role="tablist">
        <li class="nav-item">
            <button class="nav-link active" data-bs-toggle="tab" data-bs-target="#list">Danh Sách</button>
        </li>
        <li class="nav-item">
            <button class="nav-link" data-bs-toggle="tab" data-bs-target="#fav">Đang xem yêu thích</button>
        </li>
        <li class="nav-item">
            <button class="nav-link" data-bs-toggle="tab" data-bs-target="#video">Thống kê yêu thích</button>
        </li>
    </ul>

    <div class="tab-content mt-3">
        <div id="list" class="tab-pane fade show active">
            <table class="table table-bordered table-hover">
                <thead class="table-light">
                <tr>
                    <th>Id</th>
                    <th>Fullname</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Action</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="u" items="${users}">
                    <tr>
                        <td>${u.id}</td>
                        <td>${u.fullname}</td>
                        <td>${u.email}</td>
                        <td>${u.admin ? 'Admin' : 'User'}</td>
                        <td>
                            <a href="${url}/edit/${u.id}" class="btn btn-sm btn-info">Edit</a>
                            <a href="${url}/delete?id=${u.id}" class="btn btn-sm btn-danger"
                               onclick="return confirm('Xóa?')">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>

        <div id="fav" class="tab-pane fade">
            <c:if test="${empty user.id}">
                <p class="text-muted">Hãy chọn (Edit) một người dùng để xem danh sách yêu thích của họ.</p>
            </c:if>
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th>Id Video</th>
                    <th>Tiêu đề</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="f" items="${favorites}">
                    <tr>
                        <td>${f.video.id}</td>
                        <td>${f.video.title}</td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>

        <div id="video" class="tab-pane fade">
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th>Tiêu Đề</th>
                    <th>Người Thích</th>
                    <th>Ngày Thích</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="a" items="${favTabList}">
                    <tr>
                        <td>${a.video.title}</td>
                        <td>${a.user.fullname}</td>
                        <td><fmt:formatDate value="${a.likeDate}" pattern="dd/MM/yyyy"/></td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>
</body>
</html>