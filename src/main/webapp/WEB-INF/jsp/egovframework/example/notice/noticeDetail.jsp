<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp"/>

<div class="container my-5">
  <div class="card shadow-sm p-4 rounded-4"><!-- 카드 둥글게 -->

    <!-- 제목 영역 -->
    <h3 class="fw-bold mb-3">${notice.title}</h3>
    <p class="text-muted mb-4">
      작성자: ${notice.writer} &nbsp;|&nbsp; 
      조회수: ${notice.viewCount} &nbsp;|&nbsp;
      작성일: <fmt:formatDate value="${notice.createdAt}" pattern="yyyy-MM-dd"/>
    </p>
    <hr>

    <!-- 본문 내용 -->
    <div class="mb-4" style="white-space: pre-line;">
      ${notice.content}
    </div>

    <!-- 버튼 영역 -->
    <div class="text-end">
      <c:if test="${not empty sessionScope.loginUser and sessionScope.loginUser.role eq 'ADMIN'}">
        <a href="<c:url value='/notice/edit.do?id=${notice.noticeId}'/>" class="btn btn-success me-2">수정</a>
        <form action="<c:url value='/notice/delete.do'/>" method="post" class="d-inline">
          <input type="hidden" name="id" value="${notice.noticeId}">
          <button type="submit" class="btn btn-danger me-2"
                  onclick="return confirm('정말 삭제하시겠습니까?');">
            삭제
          </button>
        </form>
      </c:if>
      <a href="<c:url value='/notice/list.do'/>" class="btn btn-secondary">목록</a>
    </div>

  </div>
</div>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/footer.jsp"/>
