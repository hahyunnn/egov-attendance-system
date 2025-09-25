<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp"/>

<div class="container my-5">
  <div class="card shadow-sm p-4 rounded-4"><!-- 모서리 둥글게 -->
    <h3 class="fw-bold mb-4">마이페이지</h3>
    <table class="table table-borderless">
      <tr><th style="width:30%;">아이디</th><td>${member.loginId}</td></tr>
      <tr><th>이름</th><td>${member.name}</td></tr>
      <tr><th>부서</th><td>${member.unit}</td></tr>
      <tr><th>직급</th><td>${member.positionName}</td></tr>
      <tr><th>입사일자</th>
          <td><fmt:formatDate value="${member.hireDate}" pattern="yyyy년 MM월 dd일"/></td></tr>
      <tr><th>가입일</th>
          <td><fmt:formatDate value="${member.createdAt}" pattern="yyyy년 MM월 dd일"/></td></tr>
    </table>
    <div class="text-end">
      <a href="<c:url value='/member/editPassword.do'/>" class="btn btn-primary">비밀번호 변경</a>
    </div>
  </div>
</div>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/footer.jsp"/>
