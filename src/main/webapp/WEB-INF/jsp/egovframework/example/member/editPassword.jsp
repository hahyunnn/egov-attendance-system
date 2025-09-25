<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp"/>

<div class="container my-5">
  <div class="card shadow-sm p-4 rounded-4">
    <h3 class="fw-bold mb-4">비밀번호 변경</h3>

    <c:if test="${not empty error}">
      <div class="alert alert-danger">${error}</div>
    </c:if>

    <form method="post" action="<c:url value='/member/updatePassword.do'/>">
      <div class="mb-3">
        <label class="form-label">현재 비밀번호</label>
        <input type="password" name="currentPassword" class="form-control" required>
      </div>
      <div class="mb-3">
        <label class="form-label">새 비밀번호</label>
        <input type="password" name="newPassword" class="form-control" required>
      </div>
      <div class="mb-3">
        <label class="form-label">새 비밀번호 확인</label>
        <input type="password" name="confirmPassword" class="form-control" required>
      </div>
      <button type="submit" class="btn btn-success">변경하기</button>
      <a href="<c:url value='/member/mypage.do'/>" class="btn btn-secondary">취소</a>
    </form>
  </div>
</div>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/footer.jsp"/>
