<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp"/>

<div class="d-flex justify-content-center mt-5">
  <div class="card shadow-sm p-4" style="width:450px; border-radius:1rem;">
    <h3 class="mb-4 fw-bold text-center">로그인</h3>
    <form method="post" action="<c:url value='/member/login.do'/>">
      <div class="mb-3">
        <label for="loginId" class="form-label">아이디</label>
        <input type="text" class="form-control" id="loginId" name="loginId" required>
      </div>
      <div class="mb-3">
        <label for="password" class="form-label">비밀번호</label>
        <input type="password" class="form-control" id="password" name="password" required>
      </div>
      <button type="submit" class="btn btn-primary w-100">로그인</button>
    </form>
    <div class="d-flex justify-content-between mt-3">
      <a href="#">아이디/비밀번호 찾기</a>
      <a href="<c:url value='/member/register.do'/>">회원가입</a>
    </div>
  </div>
</div>
