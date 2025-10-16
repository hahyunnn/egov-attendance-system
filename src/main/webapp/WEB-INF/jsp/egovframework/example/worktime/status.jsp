<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>


<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

  <!-- ✅ FullCalendar (index.global.min.js 사용해야 전역 FullCalendar 생성됨) -->
  <link href="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.11/main.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.11/index.global.min.js"></script>

  <!-- ✅ Chart.js -->
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

  <script>
    function updateClock() {
      const now = new Date();
      const formatted =
        now.getFullYear() + "-" +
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

    <!-- 오늘 근태 현황 -->
    <div class="col-12 col-lg-4">
      <div class="card shadow-sm p-4" style="border-radius:1rem;">
        <h4 class="mb-3 fw-bold text-center">오늘 근태 현황</h4>
        <p class="text-center fw-semibold text-primary">
          <c:out value="${sessionScope.loginUser.loginId}" /> 님
        </p>
        <p class="text-center text-muted">현재 시각: <span id="clock"></span></p>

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
                    <c:when test="${flag eq '지각'}">bg-danger</c:when>
                    <c:when test="${flag eq '조퇴'}">bg-warning text-dark</c:when>
                    <c:when test="${flag eq '휴가'}">bg-secondary</c:when>
                    <c:when test="${flag eq '외근'}">bg-info text-dark</c:when>
                    <c:otherwise>bg-primary</c:otherwise>
                  </c:choose>
                "><c:out value="${flag}"/></span>
              </c:forEach>
            </c:when>
            <c:otherwise><span class="badge bg-secondary">-</span></c:otherwise>
          </c:choose>
        </div>

        <form method="post" action="<c:url value='/worktime/checkIn.do'/>" class="d-grid gap-2 mb-2">
          <input type="hidden" name="redirectPage" value="status"/>
          <button type="submit" class="btn btn-success"
            <c:if test="${not empty today.checkIn}">disabled</c:if>>출근하기</button>
        </form>
        <form method="post" action="<c:url value='/worktime/checkOut.do'/>" class="d-grid gap-2">
          <input type="hidden" name="redirectPage" value="status"/>
          <button type="submit" class="btn btn-danger"
            <c:if test="${empty today.checkIn or not empty today.checkOut}">disabled</c:if>>퇴근하기</button>
        </form>
      </div>
    </div>

    <!-- 근태 이력 테이블 -->
    <div class="col-12 col-lg-8">
      <div class="card shadow-sm p-4" style="border-radius:1rem;">
        <h4 class="mb-3 fw-bold">근태 이력</h4>
        <div class="table-responsive">
          <table class="table table-bordered align-middle text-center">
            <thead class="table-light">
              <tr>
                <th>날짜</th><th>출근</th><th>퇴근</th><th>근무시간</th><th>상태</th>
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
                              <c:when test="${flag eq '지각'}">bg-danger</c:when>
                              <c:when test="${flag eq '조퇴'}">bg-warning text-dark</c:when>
                              <c:when test="${flag eq '휴가'}">bg-secondary</c:when>
                              <c:when test="${flag eq '외근'}">bg-info text-dark</c:when>
                              <c:otherwise>bg-primary</c:otherwise>
                            </c:choose>
                          "><c:out value="${flag}"/></span>
                        </c:forEach>
                      </c:when>
                      <c:otherwise><span class="badge bg-secondary">-</span></c:otherwise>
                    </c:choose>
                  </td>
                </tr>
              </c:forEach>
              <c:if test="${empty list}">
                <tr><td colspan="5" class="text-muted">근태 기록이 없습니다.</td></tr>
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

  <!-- FullCalendar: 근무/휴가 일정 -->
  <div class="card mt-4 shadow-sm p-4" style="border-radius:1rem;">
    <h5 class="fw-bold mb-3"><i class="bi bi-calendar-week text-primary me-2"></i> 근무 캘린더 보기</h5>
    <div id="calendar"></div>
  </div>

  <!-- Chart.js: 주간 근무시간 통계 -->
  <div class="card mt-4 shadow-sm p-4" style="border-radius:1rem;">
    <h5 class="fw-bold mb-3"><i class="bi bi-graph-up text-success me-2"></i> 주간 근무시간 통계</h5>
    <canvas id="worktimeChart"></canvas>
  </div>
</div>

<!-- 캘린더 스크립트 -->
<script>
document.addEventListener('DOMContentLoaded', function() {
  const calendarEl = document.getElementById('calendar');
  const events = [];

  <c:forEach var="item" items="${list}">
    <c:if test="${not empty item.workDate and not empty item.checkIn and not empty item.checkOut}">
      events.push({
        title: '<c:out value="${not empty item.flags[0] ? item.flags[0] : '근무'}"/>',
        // ✅ checkIn이 날짜+시간이면 아래 2줄처럼
        start: '<c:out value="${item.checkIn}"/>',
        end: '<c:out value="${item.checkOut}"/>',
        // ✅ 만약 checkIn이 시간만 있을 때는 아래처럼
        // start: '<c:out value="${item.workDate}"/>T<c:out value="${item.checkIn}"/>',
        // end: '<c:out value="${item.workDate}"/>T<c:out value="${item.checkOut}"/>',
        color:
          <c:choose>
            <c:when test="${item.flags[0] eq '지각'}">'#FF6B6B'</c:when>
            <c:when test="${item.flags[0] eq '조퇴'}">'#FFD166'</c:when>
            <c:when test="${item.flags[0] eq '휴가'}">'#CDB4DB'</c:when>
            <c:when test="${item.flags[0] eq '외근'}">'#F6D186'</c:when>
            <c:otherwise>'#A3CEF1'</c:otherwise>
          </c:choose>
      });
    </c:if>
  </c:forEach>

  console.log("📅 Final Events:", events);

  const calendar = new FullCalendar.Calendar(calendarEl, {
    initialView: 'timeGridWeek',
    locale: 'ko',
    allDaySlot: false,
    slotMinTime: '08:00:00',
    slotMaxTime: '20:00:00',
    events: events
  });

  calendar.render();
});
</script>


<!-- 근무시간 통계 차트 -->
<script>
const ctx = document.getElementById('worktimeChart');

const labels = [
  <c:forEach var="item" items="${list}">
    '<c:out value="${item.workDate}"/>',
  </c:forEach>
];

// 🧮 '08:50:00' → 8.83 으로 변환 (서버 데이터 문자열 기반)
const data = [
  <c:forEach var="item" items="${list}">
    <c:choose>
      <c:when test="${not empty item.totalTime}">
        (function() {
          const t = '<c:out value="${item.totalTime}"/>';
          const parts = t.split(':');
          const hour = parseInt(parts[0]);
          const minute = parseInt(parts[1]);
          return (hour + minute / 60).toFixed(2);
        })(),
      </c:when>
      <c:otherwise>0,</c:otherwise>
    </c:choose>
  </c:forEach>
];

new Chart(ctx, {
  type: 'bar',
  data: {
    labels: labels,
    datasets: [{
      label: '근무시간(시간)',
      data: data,
      backgroundColor: '#74C0FC',
      borderRadius: 5
    }]
  },
  options: {
    plugins: {
      legend: { display: true, position: 'top' }
    },
    scales: {
      y: {
        beginAtZero: true,
        title: { display: true, text: '시간' },
        ticks: { stepSize: 1 }
      }
    }
  }
});
</script>

<script>
console.log("===== JSP Raw List =====");
<c:forEach var="item" items="${list}">
  console.log(
    "workDate:", "<c:out value='${item.workDate}'/>",
    "checkIn:", "<c:out value='${item.checkIn}'/>",
    "checkOut:", "<c:out value='${item.checkOut}'/>",
    "flags:", "<c:out value='${item.flags[0]}'/>"
  );
</c:forEach>
</script>


</body>
</html>
