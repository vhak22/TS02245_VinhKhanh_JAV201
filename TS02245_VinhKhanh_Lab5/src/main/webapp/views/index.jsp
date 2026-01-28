<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.8/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css"
          integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw=="
          crossorigin="anonymous" referrerpolicy="no-referrer"/>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.8/js/bootstrap.min.js"
            integrity="sha512-nKXmKvJyiGQy343jatQlzDprflyB5c+tKCzGP3Uq67v+lmzfnZUi/ZT+fc6ITZfSC5HhaBKUIvr/nTLCV+7F+Q=="
            crossorigin="anonymous" referrerpolicy="no-referrer"></script>
    <title>Find-System</title>
    <style>
        /* Thiết lập Sidebar cố định bên trái */
        .sidebar {
            min-height: 100vh;
            background-color: #212529;
            position: fixed;
            width: 250px;
        }

        .sidebar a {
            color: #adb5bd;
            text-decoration: none;
            padding: 15px 20px;
            display: block;
            transition: 0.3s;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background-color: #343a40;
            color: #fff;
            border-left: 4px solid #0d6efd;
        }

        /* Nội dung chính bên phải */
        .main-content {
            margin-left: 250px;
            padding: 30px;
            width: calc(100% - 250px);
        }
    </style>
</head>

<body>

<i>${message}</i>
<c:url var="url" value="find"/>
<div class="d-flex">
    <div class="sidebar">
        <div class="text-white text-center py-4 border-bottom border-secondary mb-3">
            <h2>Find-System</h2>
            <div class="text-white text-center py-4 border-bottom border-secondary mb-3">
                <h4>Tổng số lượt truy cập: ${applicationScope.visitors}</h4>
            </div>
        </div>

        <div class="nav flex-column nav-pills" id="v-pills-tab" role="tablist" aria-orientation="vertical">
            <a class="nav-link ${activeTab == 'userTab' || empty activeTab ? 'active' : ''}" id="tab-home"
               data-bs-toggle="pill" href="#findUser" role="tab">
                <i class="bi bi-house-door me-2"></i> Tìm kiếm Người Dùng
            </a>
            <a class="nav-link ${activeTab == 'videoTab' ? 'active' : ''}" id="tab-2024" data-bs-toggle="pill"
               href="#findVideo" role="tab">
                <i class="bi bi-calendar-event me-2"></i>Tìm kiếm video
            </a>
            <a class="nav-link" id="tab-report" data-bs-toggle="pill" href="#findTop10video" role="tab">
                <i class="bi bi-bar-chart me-2"></i> Top10 video yêu thích
            </a>
            <a class="nav-link" id="tab-report" data-bs-toggle="pill" href="#findTop10dislike" role="tab">
                <i class="bi bi-bar-chart me-2"></i> Top10 Video không ai thích
            </a>
            <a class="nav-link" id="tab-report" data-bs-toggle="pill" href="#findShare" role="tab">
                <i class="bi bi-bar-chart me-2"></i> Video được chia sẽ năm 2024
            </a>
            <a class="nav-link" id="tab-report" data-bs-toggle="pill" href="#findVideoDetail" role="tab">
                <i class="bi bi-bar-chart me-2"></i> Video chi tiết
            </a>
            <c:if test="${empty sessionScope.user}">
                <a href="${pageContext.request.contextPath}/${url}/login">Đăng nhập</a>
            </c:if>

            <!-- =======================
                 2. ĐÃ ĐĂNG NHẬP
            ========================== -->
            <c:if test="${not empty sessionScope.user}">

                <!-- Chào người dùng -->
                <span style="margin-left:20px; color:yellow;">
                Xin chào, ${sessionScope.user.fullname}
            </span>

                <!-- ADMIN (role = true) -->
                <c:if test="${sessionScope.user.admin == true}">
                    <a href="${pageContext.request.contextPath}/crud/index">
                        Quản trị hệ thống
                    </a>
                </c:if>

                <!-- PHÓNG VIÊN (role = false) -->
                <c:if test="${sessionScope.user.admin == false}">
                    <a href="${pageContext.request.contextPath}/find/index">
                        Trang phóng viên
                    </a>
                </c:if>

                <!-- Logout -->
                <%--                <a href="${pageContext.request.contextPath}/logout">Đăng xuất</a>--%>

            </c:if>

        </div>
    </div>

    <div class="main-content">
        <div class="tab-content" id="v-pills-tabContent">

            <div class="tab-pane fade ${activeTab == 'userTab' || empty activeTab ? 'show active' : ''}"
                 id="findUser" role="tabpanel">
                <form action="${pageContext.request.contextPath}/${url}/user" method="POST" class="d-flex">
                    <div class="input-group">
                        <input type="text" name="userId" class="form-control" placeholder="Nhập ID người dùng..."
                               required>
                        <button type="submit" class="btn btn-primary">Tìm</button>
                        <input type="hidden" name="currentTab" value="userTab">
                    </div>
                </form>
                <br>
                <table class="table">
                    <thead>
                    <tr>
                        <th scope="col">Id</th>
                        <th scope="col">Fullname</th>
                        <th scope="col">Email</th>
                        <th scope="col">Role</th>

                    </tr>
                    </thead>
                    <tr>
                        <td style="padding:10px;">${u.id}</td>
                        <td style="padding:10px;">${u.fullname}</td>
                        <td style="padding:10px;">${u.email}</td>

                        <td style="padding:10px;">
                            ${u.admin?'Admin':'User'}
                        </td>


                    </tr>
                    </tbody>

                </table>
            </div>

            <div class="tab-pane fade ${activeTab == 'videoTab' ? 'show active' : ''}" id="findVideo"
                 role="tabpanel">
                <form action="${pageContext.request.contextPath}/${url}/video" method="POST" class="d-flex">
                    <div class="input-group">
                        <input type="text" name="vKey" class="form-control" placeholder="Tìm kiếm video...."
                               required>
                        <button type="submit" class="btn btn-primary">Tìm</button>
                        <input type="hidden" name="currentTab" value="videoTab">
                    </div>
                    <br>
                </form>
                <table class="table">
                    <thead>
                    <tr>
                        <th scope="col">Id</th>
                        <th scope="col">Video</th>

                    </tr>
                    </thead>
                    <c:forEach var="v" items="${Videos}">
                        <tr>
                            <td style="padding:10px;">${v.id}</td>
                            <td style="padding:10px;">${v.title}</td>
                        </tr>
                    </c:forEach>
                    </tbody>

                </table>
            </div>

            <div class="tab-pane fade" id="findTop10video" role="tabpanel">
                <table class="table">
                    <thead>
                    <tr>
                        <th scope="col">Tên video</th>
                        <th scope="col">Lượt Xem</th>
                        <th scope="col">Lượt thích</th>


                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="v" items="${Top10}">
                        <tr>
                            <td>${v.title}</td>
                            <td>${v.views} lượt xem</td>
                            <td>
                                <span class="badge">${v.favorites.size()}❤️</span>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>

                </table>
            </div>

            <div class="tab-pane fade" id="findTop10dislike" role="tabpanel">
                <table class="table">
                    <thead>
                    <tr>
                        <th scope="col">Tên video</th>
                        <th scope="col">Lượt Xem</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="v" items="${Top10dislike}">
                        <tr>
                            <td>${v.title}</td>
                            <td>${v.views} lượt xem</td>
                        </tr>
                    </c:forEach>
                    </tbody>

                </table>
            </div>

            <div class="tab-pane fade" id="findShare" role="tabpanel">

                <table class="table">
                    <thead>
                    <tr>
                        <th>Tiêu đề</th>
                        <th>Lượt xem</th>
                        <th>Mô tả</th>
                        <th>Hình ảnh</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="item" items="${shares}">
                        <tr>
                            <td>${item.title}</td>
                            <td>${item.views}</td>
                            <td>${item.description}</td>
                            <td>
                                <img src="${item.poster}" width="100">
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="tab-pane fade" id="findVideoDetail" role="tabpanel">
                <h3>Báo cáo tổng hợp chia sẻ</h3>
                <form action="${pageContext.request.contextPath}/${url}/user" method="POST" class="d-flex">
                    <div class="input-group">
                        <input type="text" name="year" class="form-control"
                               placeholder="Nhập năm mà các vidoe được chia sẽ..."
                               required>
                        <button type="submit" class="btn btn-primary">Tìm</button>
                    </div>
                </form>
                <h3>${titleDetail}</h3>
                <table class="table">
                    <thead>
                    <tr>
                        <th>Tiêu đề</th>
                        <th>Lượt chia sẻ</th>
                        <th>Ngày đầu</th>
                        <th>Ngày cuối</th>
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

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>