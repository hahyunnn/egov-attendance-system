<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title><c:out value="${pageTitle != null ? pageTitle : 'Attendance System'}"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }

        /* 상단바 */
        .topbar {
            background-color: #fff;
            border-bottom: 1px solid #ddd;
            padding: 20px 30px;
            display: flex;
            align-items: center;
            justify-content: space-between; /* 로고 왼쪽 / 메뉴 오른쪽 */
        }
        .topbar .logo {
            font-weight: bold;
            font-size: 1.3rem;
            color: #001f4d;
            text-decoration: none;
        }
        .topbar .menu a {
            color: #333;
            text-decoration: none;
            margin-left: 20px;
            font-size: 1rem;
        }

        /* 메인 네비게이션 */
        .navbar {
            background-color: #ffffff;
            border-bottom: 1px solid #ddd;
        }
        .nav-link {
            color: #333 !important;
            font-weight: 500;
            padding: 5px 20px;
            border-bottom: 2px solid transparent;
            transition: border-color 0.2s ease-in-out;
        }
        .nav-link:hover,
        .nav-link.active {
            color: #001f4d !important;
            border-bottom: 2px solid #001f4d;
        }

        /* 햄버거 버튼 */
        .navbar-toggler {
            border: none;
        }
        .navbar-toggler:focus { box-shadow: none; }
        .navbar-toggler-icon {
            background-image: url("data:image/svg+xml;charset=utf8,%3Csvg viewBox='0 0 30 30' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath stroke='%23001f4d' stroke-width='2' stroke-linecap='round' stroke-miterlimit='10' d='M4 7h22M4 15h22M4 23h22'/%3E%3C/svg%3E");
        }
        /* 작은 화면에서 카드 중앙 정렬 + 최대 너비 지정.
		   큰 화면(lg 이상)에서는 컬럼 너비를 채우도록 max-width 해제 */
		.card-centered {
		  max-width: 760px;
		  margin-left: auto;
		  margin-right: auto;
		  width: 100%;
		}
		@media (min-width: 992px) {
		  .card-centered {
		    max-width: none;
		    margin: 0;
		    width: 100%;
		  }
		}
    </style>
</head>
<body>

<!-- 상단바 -->
<div class="topbar">
    <!-- 로고 (좌측) -->
    <a class="logo" href="<c:url value='/home.do'/>">Attendance System</a>

    <!-- 메뉴 (우측 / PC 화면에서만 보임) -->
    <div class="menu d-none d-lg-flex">
        <a href="<c:url value='/home.do'/>">홈</a>
        <c:choose>
            <c:when test="${not empty sessionScope.loginUser}">
                <a href="<c:url value='/member/logout.do'/>">로그아웃</a>
            </c:when>
            <c:otherwise>
                <a href="<c:url value='/member/login.do'/>">로그인</a>
                <a href="<c:url value='/member/register.do'/>">회원가입</a>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- 모바일 햄버거 버튼 -->
    <button class="navbar-toggler d-lg-none" type="button" data-bs-toggle="offcanvas" data-bs-target="#mainMenu">
        <span class="navbar-toggler-icon"></span>
    </button>
</div>

<!-- PC 화면 네비게이션 -->
<nav class="navbar navbar-expand-lg bg-white border-bottom d-none d-lg-block">
    <div class="container-fluid">
        <ul class="navbar-nav justify-content-around w-100 mb-2 mb-lg-0">
            <li class="nav-item"><a class="nav-link" href="<c:url value='/worktime/status.do'/>">출근관리</a></li>
            <li class="nav-item"><a class="nav-link" href="<c:url value='/notice/list.do'/>">공지사항</a></li>
            <li class="nav-item"><a class="nav-link" href="<c:url value='/member/mypage.do'/>">마이페이지</a></li>
            <c:if test="${not empty sessionScope.loginUser and sessionScope.loginUser.role eq 'ADMIN'}">
                <li class="nav-item"><a class="nav-link" href="<c:url value='/member/admin/list.do'/>">회원관리</a></li>
            </c:if>
        </ul>
    </div>
</nav>

<!-- 모바일 우측 슬라이드 메뉴 (Offcanvas) -->
<div class="offcanvas offcanvas-end" tabindex="-1" id="mainMenu">
  <div class="offcanvas-header">
    <h5 class="offcanvas-title">메뉴</h5>
    <button type="button" class="btn-close text-reset" data-bs-dismiss="offcanvas"></button>
  </div>
  <div class="offcanvas-body">
    <ul class="navbar-nav">
        <li class="nav-item">
            <a class="nav-link" href="<c:url value='/home.do'/>">홈</a>
        </li>
        <c:choose>
            <c:when test="${not empty sessionScope.loginUser}">
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/member/logout.do'/>">로그아웃</a>
                </li>
            </c:when>
            <c:otherwise>
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/member/login.do'/>">로그인</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/member/register.do'/>">회원가입</a>
                </li>
                
            </c:otherwise>
        </c:choose>
        <hr>
        <li class="nav-item">
            <a class="nav-link" href="<c:url value='/worktime/status.do'/>">출근관리</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="<c:url value='/notice/list.do'/>">공지사항</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="<c:url value='/member/mypage.do'/>">마이페이지</a>
        </li>
        <c:if test="${not empty sessionScope.loginUser and sessionScope.loginUser.role eq 'ADMIN'}">
            <li class="nav-item">
                <a class="nav-link" href="<c:url value='/member/admin/list.do'/>">회원관리</a>
            </li>
        </c:if>
    </ul>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
