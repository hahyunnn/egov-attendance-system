<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp"/>

<div class="container-fluid my-5">
    <div class="card shadow-sm rounded-4 mb-4 w-75 mx-auto">
        <div class="card-header bg-white rounded-top-4">
            <h5 class="fw-bold mb-0">
                <i class="bi bi-megaphone-fill text-primary me-2"></i> 공지 상세
            </h5>
        </div>

        <div class="card-body">
            <h5 class="mb-3">${notice.title}</h5>
            <p class="text-muted">
                작성자: ${notice.writer} | 조회수: ${notice.viewCount} |
                <fmt:formatDate value="${notice.createdAt}" pattern="yyyy-MM-dd HH:mm:ss"/>
            </p>
            <hr>
            <p>${notice.content}</p>
        </div>

        <div class="card-footer text-end">
            <!-- 관리자만 수정/삭제 버튼 보이도록 -->
            <c:if test="${not empty sessionScope.loginUser and sessionScope.loginUser.loginId eq 'admin'}">
                <a href="<c:url value='/notice/edit.do?id=${notice.noticeId}'/>" class="btn btn-warning btn-sm">수정</a>
                <form action="<c:url value='/notice/delete.do'/>" method="post" class="d-inline">
                    <input type="hidden" name="id" value="${notice.noticeId}">
                    <button type="submit" class="btn btn-danger btn-sm"
                            onclick="return confirm('정말 삭제하시겠습니까?');">
                        삭제
                    </button>
                </form>
            </c:if>
            <a href="<c:url value='/notice/list.do'/>" class="btn btn-secondary btn-sm">목록</a>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/footer.jsp"/>
