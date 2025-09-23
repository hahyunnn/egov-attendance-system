<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp"/>

<div class="container-fluid my-5">
    <div class="card shadow-sm rounded-4 mb-4 w-75 mx-auto">
        <div class="card-header bg-white rounded-top-4">
            <h5 class="fw-bold mb-0">공지사항 등록</h5>
        </div>

        <div class="card-body">
            <form action="<c:url value='/notice/write.do'/>" method="post" enctype="multipart/form-data">
                <div class="mb-3">
                    <label for="title" class="form-label">제목</label>
                    <input type="text" class="form-control" name="title" id="title" required>
                </div>

                <div class="mb-3">
                    <label for="content" class="form-label">내용</label>
                    <textarea class="form-control" name="content" id="content" rows="5" required></textarea>
                </div>

                <div class="mb-3">
                    <label for="files" class="form-label">첨부파일</label>
                    <input type="file" class="form-control" name="files" multiple>
                </div>

                <!-- 작성자는 admin 고정 -->
                <input type="hidden" name="writer" value="admin"/>

                <div class="text-end">
                    <button type="submit" class="btn btn-success">등록</button>
                    <a href="<c:url value='/notice/list.do'/>" class="btn btn-secondary">취소</a>
                </div>
            </form>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/footer.jsp"/>
