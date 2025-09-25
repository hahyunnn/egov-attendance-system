<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp"/>

<div class="container my-5">
  <div class="card shadow-sm p-4 rounded-4"><!-- 카드 둥글게 -->
    <h3 class="fw-bold mb-4">공지사항</h3>

    <div class="table-responsive">
      <table class="table table-hover align-middle mb-0">
        <thead class="table-light text-center">
          <tr>
            <th style="width: 60px;">번호</th>
            <th>제목</th>
            <th style="width: 120px;">작성자</th>
            <th style="width: 80px;">조회수</th>
            <th style="width: 180px;">작성일</th>
          </tr>
        </thead>
        <tbody class="text-center">
          <c:forEach var="notice" items="${noticeList}">
            <tr>
              <td>${notice.noticeId}</td>
              <!-- 제목: 좌측 정렬 + 줄바꿈 방지 -->
              <td class="text-start" style="white-space: nowrap;">
                <a href="<c:url value='/notice/detail.do?id=${notice.noticeId}'/>" 
                   class="text-decoration-none text-dark">
                  ${notice.title}
                </a>
              </td>
              <td>${notice.writer}</td>
              <td>${notice.viewCount}</td>
              <td>
                <fmt:formatDate value="${notice.createdAt}" pattern="yyyy년 MM월 dd일"/>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>

    <!-- 관리자만 버튼 표시 -->
    <div class="text-end mt-3">
      <c:if test="${not empty sessionScope.loginUser and sessionScope.loginUser.role eq 'ADMIN'}">
        <a href="<c:url value='/notice/write.do'/>" class="btn btn-primary">공지 등록</a>
      </c:if>
    </div>
  </div>
</div>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/footer.jsp"/>
