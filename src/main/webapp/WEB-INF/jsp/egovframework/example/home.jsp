<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp" />

<div class="container my-5">
  <div class="card shadow-sm p-4" style="border-radius:1rem; max-width:500px; margin:0 auto;">
    <h3 class="mb-4 fw-bold">홈</h3>

    <c:choose>
      <c:when test="${not empty sessionScope.loginUser}">
        <p>안녕하세요, <c:out value="${sessionScope.loginUser.name}"/> 님!</p>
        <div class="d-grid gap-2">
          <a href="<c:url value='/worktime/status.do'/>" class="btn btn-outline-primary">출근관리</a>
          <a href="<c:url value='/board/list.do'/>" class="btn btn-outline-primary">게시판</a>
          <a href="<c:url value='/notice/list.do'/>" class="btn btn-outline-primary">공지사항</a>
          <a href="<c:url value='/mypage.do'/>" class="btn btn-outline-primary">마이페이지</a>
        </div>
      </c:when>
      <c:otherwise>
        <p class="text-muted">이용을 위해서는 로그인이 필요합니다.</p>
        <div class="d-grid gap-2">
          <a href="<c:url value='/member/login.do'/>" class="btn btn-primary">로그인</a>
          <a href="<c:url value='/member/register.do'/>" class="btn btn-outline-primary">회원가입</a>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/footer.jsp" />
