<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script>
      function updateClock() {
        const now = new Date();
        const formatted = now.getFullYear() + "-" +
                          String(now.getMonth() + 1).padStart(2, '0') + "-" +
                          String(now.getDate()).padStart(2, '0') + " " +
                          String(now.getHours()).padStart(2, '0') + ":" +
                          String(now.getMinutes()).padStart(2, '0') + ":" +
                          String(now.getSeconds()).padStart(2, '0');
        document.getElementById("clock").innerText = formatted;
      }
      setInterval(updateClock, 1000);
      window.onload = updateClock;
    </script>
</head>
<body class="bg-light">

<!-- 공통 헤더 -->
<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp"/>

<div class="container my-5">
  <div class="row g-4">

    <!-- 왼쪽: 오늘 근태 현황 -->
    <div class="col-12 col-lg-4">
      <div class="card shadow-sm p-4" style="border-radius:1rem;">
        <h4 class="mb-3 fw-bold text-center">오늘 근태 현황</h4>

        <p class="text-center fw-semibold text-primary">
          <c:out value="${sessionScope.loginUser.loginId}" /> 님
        </p>

        <p class="text-center text-muted">
          현재 시각: <span id="clock"></span>
        </p>

        <div class="mb-3 text-center">
          출근: <strong><c:out value="${today.checkIn}" default="미등록"/></strong><br>
          퇴근: <strong><c:out value="${today.checkOut}" default="미등록"/></strong><br>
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
        </div>

        <!-- 출근 버튼 -->
		<form method="post" action="<c:url value='/worktime/checkIn.do'/>" class="d-grid gap-2 mb-2">
		  <input type="hidden" name="redirectPage" value="status"/>
		  <button type="submit" class="btn btn-success"
		          <c:if test="${not empty today.checkIn}">disabled</c:if>>
		    출근하기
		  </button>
		</form>
		
		<!-- 퇴근 버튼 -->
		<form method="post" action="<c:url value='/worktime/checkOut.do'/>" class="d-grid gap-2">
		  <input type="hidden" name="redirectPage" value="status"/>
		  <button type="submit" class="btn btn-danger"
		          <c:if test="${empty today.checkIn or not empty today.checkOut}">disabled</c:if>>
		    퇴근하기
		  </button>
		</form>
      </div>
    </div>

    <!-- 오른쪽: 근태 이력 목록 -->
    <div class="col-12 col-lg-8">
      <div class="card shadow-sm p-4" style="border-radius:1rem;">
        <h4 class="mb-3 fw-bold">근태 이력</h4>

        <div class="table-responsive">
          <table class="table table-bordered align-middle text-center">
            <thead class="table-light">
              <tr>
                <th>날짜</th>
                <th>출근</th>
                <th>퇴근</th>
                <th>근무 시간</th>
                <th>상태</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="item" items="${list}">
                <tr>
                  <td><c:out value="${item.workDate}" /></td>
                  <td><c:out value="${item.checkIn}" default="-" /></td>
                  <td><c:out value="${item.checkOut}" default="-" /></td>
                  <td><c:out value="${item.totalTime}" default="-" /></td>
                  <td>
                    <c:choose>
                      <c:when test="${not empty item.flags}">
                        <c:forEach var="flag" items="${item.flags}">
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
                  </td>
                </tr>
              </c:forEach>
              <c:if test="${empty list}">
                <tr>
                  <td colspan="5" class="text-muted">근태 기록이 없습니다.</td>
                </tr>
              </c:if>
            </tbody>
          </table>
        </div>
        <jsp:include page="/WEB-INF/jsp/egovframework/example/common/pagination.jsp">
		  <jsp:param name="baseUrl" value="/worktime/status.do"/>
		</jsp:include>
      </div>
    </div>

  </div>
</div>

</body>
</html>
