<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.8/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css"
          integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw=="
          crossorigin="anonymous" referrerpolicy="no-referrer"/>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.8/js/bootstrap.min.js"
            integrity="sha512-nKXmKvJyiGQy343jatQlzDprflyB5c+tKCzGP3Uq67v+lmzfnZUi/ZT+fc6ITZfSC5HhaBKUIvr/nTLCV+7F+Q=="
            crossorigin="anonymous" referrerpolicy="no-referrer"></script>
    <title>user crud lab4</title>
</head>

<body>
<i>${message}</i>
<c:url var="url" value="crud"/>
<div class="container">
    <form>
        <div class="row g-4 p-2">
            <div class="col-sm-6">
                <div class="mb-3">
                    <label for="exampleInputId" class="form-label">ID</label>
                    <input name="id" value="${user.id}" type="text" class="form-control" id="exampleInputId"
                           required>
                </div>
                <div class="mb-3">
                    <label for="exampleInputFullname" class="form-label">Fullname</label>
                    <input name="fullname" value="${user.fullname}" type="text" class="form-control"
                           id="exampleInputFullname" required>

                </div>
            </div>
            <div class="col-sm-6">
                <div class="mb-3">
                    <label for="exampleInputPassword1" class="form-label">Password</label>
                    <input name="password" value="${user.password}" type="password" class="form-control"
                           id="exampleInputPassword" required>

                </div>
                <div class="mb-3">
                    <label for="exampleInputEmail1" class="form-label">Email address</label>
                    <input name="email" value="${user.email}" type="email" class="form-control"
                           id="exampleInputEmail">

                </div>
            </div>

            <div class="row g-4">
                <div class="col d-flex">
                    <div class="mb-3 form-check me-3">
                        <input name="admin" value="true" ${user.admin?'checked':''} type="radio"
                               class="form-check-input" id="exampleCheck1">
                        <label class="form-check-label" for="exampleCheck1">Admin</label>
                    </div>
                    <div class="mb-3 form-check">
                        <input name="admin" value="false" ${user.admin?'':'checked'} type="radio"
                               class="form-check-input" id="exampleCheck2">
                        <label class="form-check-label" for="exampleCheck1">User</label>
                    </div>
                </div>
            </div>

            <div class="col-sm-4">
                <button formaction="${pageContext.request.contextPath}/${url}/create"
                        class="btn btn-create btn-primary">
                    Create
                </button>
                <button formaction="${pageContext.request.contextPath}/${url}/update"
                        class="btn btn-update btn-primary">
                    Update
                </button>
                <button formaction="${pageContext.request.contextPath}/${url}/delete?id=${u.id}"
                        class="btn btn-delete btn-primary"
                        onclick="return confirm('Xóa người dùng này?')">Delete
                </button>
                <button formaction="${pageContext.request.contextPath}/${url}/reset" class="btn btn-reset btn-primary">
                    Reset
                </button>

            </div>
        </div>
    </form>
    <br>
    <ul class="nav nav-tabs" id="myTab" role="tablist">
        <li class="nav-item" role="presentation">
            <button class="nav-link active" id="login-tab" data-bs-toggle="tab" data-bs-target="#list"
                    type="button" role="tab">Danh Sách Người Dùng
            </button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" id="home-tab" data-bs-toggle="tab" data-bs-target="#fav"
                    type="button" role="tab">Video Yêu Thích
            </button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" id="home-tab" data-bs-toggle="tab" data-bs-target="#video"
                    type="button" role="tab">Video Đã Được Thích
            </button>
        </li>
    </ul>
    <div class="tab-content">
        <div id="list" class="container tab-pane fade show active"><br>
            <table class="table">
                <thead>
                <tr>
                    <th scope="col">Id</th>
                    <th scope="col">Fullname</th>
                    <th scope="col">Email</th>
                    <th scope="col">Role</th>
                    <th scope="col">Edit</th>
                </tr>
                </thead>
                <c:forEach var="u" items="${users}">
                    <tr>
                        <td style="padding:10px;">${u.id}</td>
                        <td style="padding:10px;">${u.fullname}</td>
                        <td style="padding:10px;">${u.email}</td>

                        <td style="padding:10px;">
                                ${u.admin?'Admin':'User'}
                        </td>

                        <td style="padding:10px;">
                            <a class="btn btn-primary"
                               href="${pageContext.request.contextPath}/${url}/edit/${u.id}">Sửa</a>


                            <a class="btn btn-primary"
                               href="${pageContext.request.contextPath}/${url}/delete?id=${u.id}"
                               onclick="return confirm('Xóa người dùng này?')">
                                Xóa
                            </a>


                        </td>
                    </tr>
                </c:forEach>
                </tbody>

            </table>
        </div>

        <div id="fav" class="container tab-pane fade"><br>
            <table class="table">
                <thead>
                <tr>
                    <th scope="col">Id</th>
                    <th scope="col">Video</th>

                </tr>
                </thead>
                <c:forEach var="f" items="${favorites}">
                    <tr>
                        <td style="padding:10px;">${f.video.id}</td>
                        <td style="padding:10px;">${f.video.title}</td>
                    </tr>
                </c:forEach>
                </tbody>

            </table>
        </div>

        <div id="video" class="container tab-pane fade">
            <table class="table">
                <thead>
                <tr>
                    <th scope="col">Tiêu Đề</th>
                    <th scope="col">Người Thích</th>
                    <th scope="col">Ngày Thích</th>

                </tr>
                </thead>
                <c:forEach var="a" items="${favTabList}">
                    <tr>
                        <td style="padding:10px;">${a.video.title}</td>
                        <td style="padding:10px;">${a.user.fullname}</td>
                        <td style="padding:10px;">
                            <fmt:formatDate value="${a.likeDate}" pattern="dd/MM/yyyy"/>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>

</html>