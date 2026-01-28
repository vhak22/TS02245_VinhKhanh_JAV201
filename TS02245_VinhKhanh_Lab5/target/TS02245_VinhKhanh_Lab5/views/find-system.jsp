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
    <title>find system</title>
</head>

<body>
<i>${message}</i>
<c:url var="url" value="find"/>


<div class="container">
    <h1>Admin Panel</h1>
    <div>Xin chào, <strong>${user.fullname}</strong></div>
    <br>
    <ul class="nav nav-tabs" id="myTab" role="tablist">
        <li class="nav-item"
            role="presentation">
            <button class="nav-link ${activeTab == 'userTab' || empty activeTab ? 'active' : ''}" id="login-tab"
                    data-bs-toggle="tab" data-bs-target="#findUser"
                    type="button" role="tab">Tìm kiếm người dùng
            </button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link ${activeTab == 'videoTab' ? 'active' : ''}" id="home-tab" data-bs-toggle="tab"
                    data-bs-target="#findVideo" type="button"
                    role="tab">Tìm kiếm video
            </button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" id="top10vid-tab" data-bs-toggle="tab"
                    data-bs-target="#findTop10Video" type="button"
                    role="tab">Top 10 Video Được Yêu Tích
            </button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" id="top10vid-tab" data-bs-toggle="tab"
                    data-bs-target="#findTop10dislike" type="button"
                    role="tab">Top 10 Video Không Được Yêu Thích
            </button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" id="top10vid-tab" data-bs-toggle="tab"
                    data-bs-target="#findShare" type="button"
                    role="tab">Các video được chia sẽ trong năm
            </button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" id="top10vid-tab" data-bs-toggle="tab"
                    data-bs-target="#findVideoDetail" type="button"
                    role="tab">Các video được chia sẽ trong năm
            </button>
        </li>
    </ul>
    <div class="tab-content">
        <div id="findUser"
             class="container tab-pane fade ${activeTab == 'userTab' || empty activeTab ? 'show active' : ''}">
            <br>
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

        <div id="findVideo"
             class="container tab-pane fade ${activeTab == 'videoTab' ? 'show active' : ''}"><br>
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
        <div id="findTop10Video"
             class="container tab-pane fade ">
            <br>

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
        <div id="findTop10dislike"
             class="container tab-pane fade ">
            <br>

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
        <div id="findShare"
             class="container tab-pane fade ">
            <br>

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
        <div id="findVideoDetail"
             class="container tab-pane fade ">
            <br>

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
</body>

</html>