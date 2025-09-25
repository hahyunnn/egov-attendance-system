<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp"/>

<div class="container my-5">
  <div class="card shadow-sm p-4 rounded-4">
    <h3 class="fw-bold mb-4">
      <i class="bi bi-person-badge-fill text-primary me-2"></i> 회원 상세
    </h3>

    <!-- 회원 정보 수정 폼 -->
    <form action="<c:url value='/member/admin/updateInfo.do'/>" method="post">
      <input type="hidden" name="memberId" value="${member.memberId}">

      <table class="table table-borderless">
        <tr><th style="width:30%;">아이디</th><td>${member.loginId}</td></tr>
        <tr><th>이름</th><td>${member.name}</td></tr>

        <!-- 부서 selectbox -->
        <tr>
          <th>부서</th>
          <td>
            <select name="unit" class="form-select form-select-sm" required>
              <option value="HR" ${member.unit eq 'HR' ? 'selected' : ''}>인사부</option>
              <option value="IT" ${member.unit eq 'IT' ? 'selected' : ''}>IT부서</option>
              <option value="SALES" ${member.unit eq 'SALES' ? 'selected' : ''}>영업부</option>
            </select>
          </td>
        </tr>

        <!-- 직급 selectbox -->
        <tr>
          <th>직급</th>
          <td>
            <select name="positionName" class="form-select form-select-sm" required>
              <option value="STAFF" ${member.positionName eq 'STAFF' ? 'selected' : ''}>사원</option>
              <option value="ASSISTANT" ${member.positionName eq 'ASSISTANT' ? 'selected' : ''}>대리</option>
              <option value="MANAGER" ${member.positionName eq 'MANAGER' ? 'selected' : ''}>과장</option>
            </select>
          </td>
        </tr>

        <tr><th>입사일자</th><td><fmt:formatDate value="${member.hireDate}" pattern="yyyy-MM-dd"/></td></tr>
        <tr><th>가입일</th><td><fmt:formatDate value="${member.createdAt}" pattern="yyyy-MM-dd"/></td></tr>
        <tr>
          <th>상태</th>
          <td>
            <c:choose>
              <c:when test="${member.useYn eq 'Y'}"><span class="badge bg-success">활성</span></c:when>
              <c:otherwise><span class="badge bg-secondary">비활성</span></c:otherwise>
            </c:choose>
          </td>
        </tr>
      </table>

      <!-- 버튼 영역 -->
      <div class="text-end mt-3">
        <button type="submit" class="btn btn-sm btn-primary me-1">저장</button>

        <!-- 상태 토글 -->
        <form action="<c:url value='/member/admin/toggleUseYn.do'/>" method="post" class="d-inline">
          <input type="hidden" name="id" value="${member.memberId}">
          <input type="hidden" name="useYn" value="${member.useYn eq 'Y' ? 'N' : 'Y'}">
          <button type="submit" class="btn btn-sm ${member.useYn eq 'Y' ? 'btn-warning' : 'btn-success'} me-1">
            ${member.useYn eq 'Y' ? '비활성화' : '활성화'}
          </button>
        </form>

        <a href="<c:url value='/member/admin/delete.do?id=${member.memberId}'/>"
           class="btn btn-sm btn-danger me-1"
           onclick="return confirm('정말 삭제하시겠습니까?');">삭제</a>

        <a href="<c:url value='/member/admin/list.do'/>" class="btn btn-sm btn-secondary">목록</a>
      </div>
    </form>
  </div>
</div>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/footer.jsp"/>
