<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp"/>

<div class="container my-5">
  <div class="card shadow-sm p-4 rounded-4">
    <h3 class="fw-bold mb-4">회원 관리</h3>

    <div class="table-responsive">
      <table class="table table-hover align-middle mb-0">
        <thead class="table-light text-center">
          <tr>
            <th style="width: 60px;">ID</th>
            <th>아이디</th>
            <th>이름</th>
            <th>부서</th>
            <th>직급</th>
            <th style="width: 120px;">가입일</th>
            <th style="width: 100px;">상태</th>
            <th style="width: 160px;">관리</th>
          </tr>
        </thead>
        <tbody class="text-center">
          <c:forEach var="member" items="${memberList}">
            <tr>
              <td>${member.memberId}</td>
              <td>${member.loginId}</td>
              <td>${member.name}</td>
              <td>${member.unit}</td>
              <td>${member.positionName}</td>
              <td><fmt:formatDate value="${member.createdAt}" pattern="yyyy-MM-dd"/></td>
              <td>
                <c:choose>
                  <c:when test="${member.useYn eq 'Y'}">
                    <span class="badge bg-success">활성</span>
                  </c:when>
                  <c:otherwise>
                    <span class="badge bg-secondary">비활성</span>
                  </c:otherwise>
                </c:choose>
              </td>
              	<td>
				  <!-- 상태 토글 -->
				  <form action="<c:url value='/member/admin/toggleUseYn.do'/>" method="post" class="d-inline">
				    <input type="hidden" name="id" value="${member.memberId}">
				    <input type="hidden" name="useYn" value="${member.useYn eq 'Y' ? 'N' : 'Y'}">
				    <button type="submit" 
				            class="btn btn-sm ${member.useYn eq 'Y' ? 'btn-warning' : 'btn-success'} me-1">
				      ${member.useYn eq 'Y' ? '비활성화' : '활성화'}
				    </button>
				  </form>
				
				  <!-- 상세 버튼 -->
				  <a href="<c:url value='/member/admin/detail.do?id=${member.memberId}'/>" 
				     class="btn btn-sm btn-info me-1">상세</a>
				
				  <!-- 삭제 버튼 -->
				  <a href="<c:url value='/member/admin/delete.do?id=${member.memberId}'/>" 
				     class="btn btn-sm btn-danger"
				     onclick="return confirm('정말 삭제하시겠습니까?');">삭제</a>
				</td>
			</tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </div>
</div>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/footer.jsp"/>
