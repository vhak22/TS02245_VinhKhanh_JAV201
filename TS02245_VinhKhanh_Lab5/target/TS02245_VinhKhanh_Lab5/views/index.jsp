<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <title>Find-System Lab 5</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        .sidebar {
            min-height: 100vh;
            background-color: #212529;
            width: 280px;
            flex-shrink: 0;
        }

        .sidebar a {
            color: #adb5bd;
            text-decoration: none;
            padding: 10px 20px;
            display: block;
        }

        .sidebar a:hover, .sidebar a.active {
            background-color: #0d6efd;
            color: white;
        }

        .main-content {
            flex-grow: 1;
            padding: 20px;
        }
    </style>
</head>

<body>
<c:url var="url" value="/find"/>

<div class="d-flex">
    <div class="sidebar p-3 text-white">
        <h3 class="text-center">Find-System</h3>
        <hr>
        <div class="mb-3 text-center">
            <small>Lượt truy cập: ${applicationScope.visitors}</small>
        </div>

        <div class="nav flex-column nav-pills" id="v-pills-tab" role="tablist">
            <a class="nav-link ${activeTab == 'userTab' || empty activeTab ? 'active' : ''}"
               id="tab-user" data-bs-toggle="pill" href="#findUser" role="tab">
                <i class="bi bi-person me-2"></i> Tìm kiếm User
            </a>

            <a class="nav-link ${activeTab == 'videoTab' ? 'active' : ''}"
               id="tab-video" data-bs-toggle="pill" href="#findVideo" role="tab">
                <i class="bi bi-film me-2"></i> Tìm kiếm Video
            </a>

            <a class="nav-link" id="tab-top10" data-bs-toggle="pill" href="#findTop10video" role="tab">
                <i class="bi bi-heart me-2"></i> Top 10 Yêu thích
            </a>

            <a class="nav-link" id="tab-dislike" data-bs-toggle="pill" href="#findTop10dislike" role="tab">
                <i class="bi bi-hand-thumbs-down me-2"></i> Top 10 Không thích
            </a>

            <a class="nav-link ${activeTab == 'shareTab' ? 'active' : ''}"
               id="tab-share" data-bs-toggle="pill" href="#findShare" role="tab">
                <i class="bi bi-share me-2"></i> Video được chia sẻ
            </a>

            <a class="nav-link" id="tab-detail" data-bs-toggle="pill" href="#findVideoDetail" role="tab">
                <i class="bi bi-list-task me-2"></i> Báo cáo chi tiết
            </a>
        </div>

        <hr>

        <c:if test="${not empty sessionScope.user}">
            <div class="mt-auto">
                <p>Xin chào, <strong>${sessionScope.user.fullname}</strong></p>
                <c:if test="${sessionScope.user.admin}">
                    <a href="${pageContext.request.contextPath}/crud/index"
                       class="btn btn-sm btn-outline-light w-100 mb-2">Quản trị</a>
                </c:if>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-danger w-100">Đăng xuất</a>
            </div>
        </c:if>
        <c:if test="${empty sessionScope.user}">
            <a href="${pageContext.request.contextPath}/views/login.jsp" class="btn btn-primary w-100">Đăng nhập</a>
        </c:if>
    </div>

    <div class="main-content">
        <c:if test="${not empty message}">
            <div class="alert alert-info">${message}</div>
        </c:if>

        <div class="tab-content">

            <div class="tab-pane fade ${activeTab == 'userTab' || empty activeTab ? 'show active' : ''}" id="findUser">
                <h3>Tìm kiếm người dùng</h3>
                <form action="${url}/user" method="POST" class="d-flex mb-3">
                    <input type="text" name="userId" class="form-control me-2" placeholder="Nhập ID hoặc Email..."
                           required>
                    <input type="hidden" name="currentTab" value="userTab">
                    <button type="submit" class="btn btn-primary">Tìm</button>
                </form>

                <c:if test="${not empty u.id}">
                    <table class="table table-bordered">
                        <thead>
                        <tr>
                            <th>Id</th>
                            <th>Fullname</th>
                            <th>Email</th>
                            <th>Role</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr>
                            <td>${u.id}</td>
                            <td>${u.fullname}</td>
                            <td>${u.email}</td>
                            <td>${u.admin ? 'Admin' : 'User'}</td>
                        </tr>
                        </tbody>
                    </table>
                </c:if>
            </div>

            <div class="tab-pane fade ${activeTab == 'videoTab' ? 'show active' : ''}" id="findVideo">
                <h3>Tìm kiếm Video</h3>
                <form action="${url}/video" method="POST" class="d-flex mb-3">
                    <input type="text" name="vKey" class="form-control me-2" placeholder="Nhập từ khóa..." required>
                    <input type="hidden" name="currentTab" value="videoTab">
                    <button type="submit" class="btn btn-primary">Tìm</button>
                </form>

                <table class="table table-striped">
                    <thead>
                    <tr>
                        <th>Id</th>
                        <th>Tiêu đề video</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="v" items="${Videos}">
                        <tr>
                            <td>${v.id}</td>
                            <td>${v.title}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="tab-pane fade" id="findTop10video">
                <h3>Top 10 Video Yêu Thích</h3>
                <table class="table table-hover">
                    <thead>
                    <tr>
                        <th>Tiêu đề</th>
                        <th>Lượt xem</th>
                        <th>Lượt thích</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="v" items="${Top10}">
                        <tr>
                            <td>${v.title}</td>
                            <td>${v.views}</td>
                            <td><span class="badge bg-danger">${v.favorites.size()} <i
                                    class="bi bi-heart-fill"></i></span></td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="tab-pane fade" id="findTop10dislike">
                <h3>Top 10 Video Ít Tương Tác</h3>
                <table class="table table-hover">
                    <thead>
                    <tr>
                        <th>Tiêu đề</th>
                        <th>Lượt xem</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="v" items="${Top10dislike}">
                        <tr>
                            <td>${v.title}</td>
                            <td>${v.views}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="tab-pane fade ${activeTab == 'shareTab' ? 'show active' : ''}" id="findShare">
                <h3>Video được chia sẻ theo năm</h3>
                <form action="${url}/share" method="POST" class="d-flex mb-3" style="max-width: 400px;">
                    <input type="number" name="year" value="${selectedYear}" class="form-control me-2"
                           placeholder="Nhập năm (VD: 2024)" required>
                    <input type="hidden" name="currentTab" value="shareTab">
                    <button type="submit" class="btn btn-success">Lọc</button>
                </form>

                <table class="table table-bordered">
                    <thead>
                    <tr>
                        <th>Tiêu đề</th>
                        <th>Lượt xem</th>
                        <th>Mô tả</th>
                        <th>Poster</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="item" items="${shares}">
                        <tr>
                            <td>${item.title}</td>
                            <td>${item.views}</td>
                            <td>${item.description}</td>
                            <td><img src="${item.poster}" width="80" alt="Poster"></td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="tab-pane fade" id="findVideoDetail">
                <h3>${titleDetail}</h3>
                <table class="table table-bordered table-striped">
                    <thead>
                    <tr>
                        <th>Tiêu đề Video</th>
                        <th>Tổng lượt chia sẻ</th>
                        <th>Ngày chia sẻ đầu tiên</th>
                        <th>Ngày chia sẻ cuối cùng</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="row" items="${detailVideo}">
                        <tr>
                            <td>${row[0]}</td>
                            <td>${row[1]}</td>
                            <td>${row[2]}</td>
                            <td>${row[3]}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>