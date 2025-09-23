<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp"/>

<div class="container-fluid my-5">
    <div class="card shadow-sm rounded-4 mb-4 w-75 mx-auto">
        <div class="card-header bg-white d-flex justify-content-between align-items-center rounded-top-4">
            <h5 class="mb-0 fw-bold">
                <i class="bi bi-megaphone-fill text-primary me-2"></i> 공지사항
            </h5>
            <!-- 관리자만 등록 버튼 표시 -->
            <c:if test="${not empty sessionScope.loginUser and sessionScope.loginUser.loginId eq 'admin'}">
                <a href="<c:url value='/notice/write.do'/>" class="btn btn-sm btn-primary">
                    + 공지 등록
                </a>
            </c:if>
        </div>

        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-hover align-middle text-center mb-0">
                    <thead class="table-light">
                        <tr>
                            <th style="width: 60px;">번호</th>
                            <th>제목</th>
                            <th style="width: 120px;">작성자</th>
                            <th style="width: 80px;">조회수</th>
                            <th style="width: 180px;">작성일</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="notice" items="${noticeList}">
                            <tr>
                                <td>${notice.noticeId}</td>
                                <td class="text-start">
                                    <a href="<c:url value='/notice/detail.do?id=${notice.noticeId}'/>" 
                                       class="text-decoration-none">
                                        ${notice.title}
                                    </a>
                                </td>
                                <td>${notice.writer}</td>
                                <td>${notice.viewCount}</td>
                                <td>
                                    <fmt:formatDate value="${notice.createdAt}" pattern="yyyy-MM-dd HH:mm:ss"/>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/footer.jsp"/>
