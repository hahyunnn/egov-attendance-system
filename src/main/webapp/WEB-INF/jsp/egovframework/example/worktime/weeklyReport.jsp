<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>주간 근무 리포트</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body class="container mt-4">

    <h3 class="mb-4 fw-bold">주간 근무 리포트</h3>

    <!-- 📊 통계 테이블 -->
    <table class="table table-bordered table-striped">
        <thead class="table-light">
            <tr>
                <th>주차</th>
                <th>총 근무시간</th>
                <th>평균 근무시간(시간)</th>
                <th>지각 횟수</th>
                <th>조퇴 횟수</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="r" items="${weeklyReport}">
                <tr>
                    <td>${r.period}</td>
                    <td>${r.totalWorkTime}</td>
                    <td>${r.avgHours}</td>
                    <td>${r.lateCount}</td>
                    <td>${r.earlyLeaveCount}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <!-- 📈 차트 -->
    <div class="mt-5">
        <canvas id="weeklyChart" height="100"></canvas>
    </div>

    <script>
        // JSP 데이터를 JS 배열로 변환
        const labels = [
            <c:forEach var="r" items="${weeklyReport}" varStatus="st">
                "${r.period}"<c:if test="${!st.last}">,</c:if>
            </c:forEach>
        ];
        const totalHours = [
            <c:forEach var="r" items="${weeklyReport}" varStatus="st">
                ${r.avgHours}<c:if test="${!st.last}">,</c:if>
            </c:forEach>
        ];

        const ctx = document.getElementById('weeklyChart').getContext('2d');
        new Chart(ctx, {
            type: 'bar',
            data: {
                labels: labels.reverse(), // 최신 주차가 오른쪽에 오도록 뒤집기
                datasets: [{
                    label: '평균 근무시간 (시간)',
                    data: totalHours.reverse(),
                    backgroundColor: 'rgba(54, 162, 235, 0.6)',
                    borderColor: 'rgba(54, 162, 235, 1)',
                    borderWidth: 1
                }]
            },
            options: {
                responsive: true,
                scales: {
                    y: {
                        beginAtZero: true,
                        title: { display: true, text: "근무시간 (시간)" }
                    },
                    x: {
                        title: { display: true, text: "주차" }
                    }
                }
            }
        });
    </script>

</body>
</html>
