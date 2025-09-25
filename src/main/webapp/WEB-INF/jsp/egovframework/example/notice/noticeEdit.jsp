<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp"/>

<div class="container my-5">
  <div class="card shadow-sm p-4 rounded-4"><!-- 카드 통일 -->
    <h3 class="fw-bold mb-4">공지사항 수정</h3>

    <form action="<c:url value='/notice/edit.do'/>" method="post" enctype="multipart/form-data">
      <input type="hidden" name="noticeId" value="${notice.noticeId}"/>

      <!-- 제목 -->
      <div class="mb-3">
        <label for="title" class="form-label">제목</label>
        <input type="text" class="form-control" id="title" name="title"
               value="${notice.title}" required>
      </div>

      <!-- 내용 -->
      <div class="mb-3">
        <label for="content" class="form-label">내용</label>
        <textarea class="form-control" id="content" name="content" rows="7" required>${notice.content}</textarea>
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
                <form action="<c:url value='/notice/deleteFile.do'/>" method="post" class="d-inline">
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

      <!-- 버튼 영역 -->
      <div class="text-end mt-3">
        <button type="submit" class="btn btn-primary">저장</button>
        <a href="<c:url value='/notice/list.do'/>" class="btn btn-secondary">취소</a>
      </div>
    </form>
  </div>
</div>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/footer.jsp"/>
