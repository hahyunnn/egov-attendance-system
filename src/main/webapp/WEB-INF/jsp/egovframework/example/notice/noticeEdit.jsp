<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp"/>

<div class="container-fluid my-5">
    <div class="card shadow-sm rounded-4 mb-4 w-75 mx-auto">
        <div class="card-header bg-white rounded-top-4">
            <h5 class="fw-bold mb-0">공지사항 수정</h5>
        </div>

        <div class="card-body">
            <form action="<c:url value='/notice/edit.do'/>" method="post" enctype="multipart/form-data">
                <input type="hidden" name="noticeId" value="${notice.noticeId}"/>

                <div class="mb-3">
                    <label for="title" class="form-label">제목</label>
                    <input type="text" class="form-control" id="title" name="title"
                           value="${notice.title}" required>
                </div>

                <div class="mb-3">
                    <label for="content" class="form-label">내용</label>
                    <textarea class="form-control" id="content" name="content" rows="5" required>${notice.content}</textarea>
                </div>

                <!-- 첨부파일 -->
                <div class="mb-3">
                    <label class="form-label">첨부파일</label>
                    <c:if test="${not empty notice.attachments}">
                        <ul class="list-group mb-2">
                            <c:forEach var="file" items="${notice.attachments}">
                                <li class="list-group-item d-flex justify-content-between align-items-center">
                                    <span>
                                        <a href="${file.filePath}" download="${file.originalName}">
                                            ${file.originalName} (${file.fileSize} bytes)
                                        </a>
                                    </span>
                                    <form action="<c:url value='/notice/deleteFile.do'/>" method="post" style="margin:0;">
                                        <input type="hidden" name="noticeId" value="${notice.noticeId}">
                                        <input type="hidden" name="seq" value="${file.seq}">
                                        <button type="submit" class="btn btn-sm btn-danger">삭제</button>
                                    </form>
                                </li>
                            </c:forEach>
                        </ul>
                    </c:if>
                    <input type="file" class="form-control" name="files" multiple>
                </div>

                <div class="text-end">
                    <button type="submit" class="btn btn-primary">저장</button>
                    <a href="<c:url value='/notice/list.do'/>" class="btn btn-secondary">취소</a>
                </div>
            </form>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/footer.jsp"/>
