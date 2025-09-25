<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>홈 - Attendance System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
</head>
<body class="bg-light">

<!-- 공통 헤더 -->
<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp"/>

<div class="container my-5">

  <!-- Hero Section -->
  <div class="text-center mb-5">
    <h2 class="fw-bold">근태관리시스템에 오신 것을 환영합니다</h2>
    <p class="text-muted">
      근태 기록, 근무시간 분석, 연차 신청과 공지사항까지 ―<br>
      직원의 근무 생활을 더 효율적으로 만드는 통합 관리 시스템
    </p>
  </div>

  <c:choose>
    <c:when test="${not empty sessionScope.loginUser}">
      <%-- 로그인 된 경우 --%>
      <div class="row g-3"><%-- g-4 → g-3 로 간격 줄임 --%>

        <!-- 오늘 근태 현황 -->
        <div class="col-md-6">
          <div class="card shadow-sm p-4 h-100 rounded-4">
            <h5 class="fw-bold mb-3">오늘 근태 현황</h5>
            <p>안녕하세요, <c:out value="${sessionScope.loginUser.name}"/> 님!</p>
            <p class="text-muted">
              오늘 날짜: <%= new java.text.SimpleDateFormat("yyyy년 MM월 dd일").format(new java.util.Date()) %>
            </p>
            <p>
              출근: <strong><c:out value="${today.checkIn}" default="-" /></strong><br>
              퇴근: <strong><c:out value="${today.checkOut}" default="-" /></strong><br>
              근무 시간: <strong><c:out value="${today.totalTime}" default="-" /></strong><br>
              상태:
              <c:choose>
                <c:when test="${not empty today.flags}">
                  <c:forEach var="flag" items="${today.flags}">
                    <span class="badge 
                      <c:choose>
                        <c:when test="${flag eq '지각'}">bg-danger text-white</c:when>
                        <c:when test="${flag eq '조퇴'}">bg-warning text-dark</c:when>
                        <c:when test="${flag eq '초과근무'}">bg-info text-dark</c:when>
                        <c:when test="${flag eq '휴가'}">bg-secondary text-white</c:when>
                        <c:when test="${flag eq '결근'}">bg-dark text-white</c:when>
                        <c:when test="${flag eq '외근'}">bg-light text-dark border</c:when>
                        <c:otherwise>bg-primary text-white</c:otherwise>
                      </c:choose>
                    ">
                      <c:out value="${flag}"/>
                    </span>
                  </c:forEach>
                </c:when>
                <c:otherwise>
                  <span class="badge bg-secondary">-</span>
                </c:otherwise>
              </c:choose>
            </p>

            <!-- 출근 / 퇴근 버튼 -->
            <div class="d-flex justify-content-center gap-3 mt-3">
              <!-- 출근 버튼 -->
				<form method="post" action="<c:url value='/worktime/checkIn.do'/>">
				  <input type="hidden" name="redirectPage" value="home"/>
				  <button type="submit" class="btn btn-success"
				          <c:if test="${not empty today.checkIn}">disabled</c:if>>
				    <i class="bi bi-box-arrow-in-right"></i> 출근
				  </button>
				</form>
				
				<!-- 퇴근 버튼 -->
				<form method="post" action="<c:url value='/worktime/checkOut.do'/>">
				  <input type="hidden" name="redirectPage" value="home"/>
				  <button type="submit" class="btn btn-danger"
				          <c:if test="${empty today.checkIn or not empty today.checkOut}">disabled</c:if>>
				    <i class="bi bi-box-arrow-right"></i> 퇴근
				  </button>
				</form>
            </div>
          </div>
        </div>

        <!-- 이번 달 근무 요약 -->
        <div class="col-md-6">
          <div class="card shadow-sm p-4 h-100 rounded-4">
            <h5 class="fw-bold mb-3">이번 달 근무 요약</h5>
            <ul>
              <li>총 근무일수: <c:out value="${monthSummary.workDays}" default="0"/>일</li>
              <li>누적 근무시간: <c:out value="${monthSummary.totalWorkTime}" default="0시간"/></li>
              <li>사용 연차: <c:out value="${monthSummary.leaveDays}" default="0"/>일</li>
            </ul>
          </div>
        </div>

      </div>
    </c:when>

    <c:otherwise>
      <%-- 로그인 안 된 경우 --%>
      <div class="card shadow-sm p-4 rounded-4" style="max-width:500px; margin:0 auto;">
        <h3 class="mb-4 fw-bold">홈</h3>
        <p class="text-muted">이용을 위해서는 로그인이 필요합니다.</p>
        <div class="d-grid gap-2">
          <a href="<c:url value='/member/login.do'/>" class="btn btn-primary">로그인</a>
          <a href="<c:url value='/member/register.do'/>" class="btn btn-outline-primary">회원가입</a>
        </div>
      </div>
    </c:otherwise>
  </c:choose>

  <!-- 공지사항 미리보기 -->
  <div class="row mt-4"><%-- mt-5 → mt-4 로 위 간격 줄임 --%>
    <div class="col-md-12">
      <div class="card shadow-sm p-4 rounded-4">
        <h5 class="fw-bold mb-3">
          <i class="bi bi-pin-angle-fill text-danger me-2"></i> 최근 공지사항
        </h5>
        <c:choose>
          <c:when test="${not empty recentNotices}">
            <ul class="mb-0 list-unstyled">
              <c:forEach var="notice" items="${recentNotices}" end="2"> <%-- 최근 3개만 출력 --%>
                <li class="mb-2">
                  <a href="<c:url value='/notice/detail.do?id=${notice.noticeId}'/>" 
                     class="text-decoration-none fw-semibold">
                    ${notice.title}
                  </a>
                  <small class="text-muted">
                    (<fmt:formatDate value="${notice.createdAt}" pattern="yyyy년 MM월 dd일"/>)
                  </small>
                </li>
              </c:forEach>
            </ul>
            <div class="text-end mt-3">
              <a href="<c:url value='/notice/list.do'/>" class="btn btn-outline-primary btn-sm">
                공지사항 더보기
              </a>
            </div>
          </c:when>
          <c:otherwise>
            <p class="text-muted mb-0">등록된 공지사항이 없습니다.</p>
          </c:otherwise>
        </c:choose>
      </div>
    </div>
  </div>

</div>

<!-- 공통 푸터 -->
<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/footer.jsp" />

</body>
</html>
