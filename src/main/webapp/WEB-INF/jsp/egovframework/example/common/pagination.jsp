<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!-- lastPage 계산 (올림 처리) -->
<fmt:parseNumber var="lastPage"
    value="${(totalCnt + recordCountPerPage - 1) / recordCountPerPage}"
    integerOnly="true"/>

<c:if test="${lastPage > 1}">
<div class="d-flex justify-content-center mt-3">
  <ul class="pagination">

    <!-- 맨앞 버튼 -->
    <c:if test="${pageIndex > 1}">
      <li class="page-item">
        <a class="page-link" href="${baseUrl}?pageIndex=1">&laquo;</a>
      </li>
    </c:if>

    <!-- 이전 버튼 -->
    <c:if test="${pageIndex > 1}">
      <li class="page-item">
        <a class="page-link" href="${baseUrl}?pageIndex=${pageIndex-1}">&lt;</a>
      </li>
    </c:if>

    <!-- 첫 페이지 + ... -->
    <c:if test="${pageIndex > 3}">
      <li class="page-item">
        <a class="page-link" href="${baseUrl}?pageIndex=1">1</a>
      </li>
      <li class="page-item disabled"><a class="page-link">…</a></li>
    </c:if>

    <!-- 현재 페이지 주변 5개 -->
    <c:set var="startPage" value="${pageIndex-2}"/>
    <c:set var="endPage" value="${pageIndex+2}"/>

    <c:if test="${startPage < 1}">
      <c:set var="startPage" value="1"/>
    </c:if>
    <c:if test="${endPage > lastPage}">
      <c:set var="endPage" value="${lastPage}"/>
    </c:if>

    <c:forEach var="i" begin="${startPage}" end="${endPage}">
      <li class="page-item <c:if test='${i == pageIndex}'>active</c:if>">
        <a class="page-link" href="${baseUrl}?pageIndex=${i}">${i}</a>
      </li>
    </c:forEach>

    <!-- 마지막 페이지 + ... -->
    <c:if test="${pageIndex < lastPage-2}">
      <li class="page-item disabled"><a class="page-link">…</a></li>
      <li class="page-item">
        <a class="page-link" href="${baseUrl}?pageIndex=${lastPage}">${lastPage}</a>
      </li>
    </c:if>

    <!-- 다음 버튼 -->
    <c:if test="${pageIndex < lastPage}">
      <li class="page-item">
        <a class="page-link" href="${baseUrl}?pageIndex=${pageIndex+1}">&gt;</a>
      </li>
    </c:if>

    <!-- 맨뒤 버튼 -->
    <c:if test="${pageIndex < lastPage}">
      <li class="page-item">
        <a class="page-link" href="${baseUrl}?pageIndex=${lastPage}">&raquo;</a>
      </li>
    </c:if>

  </ul>
</div>
</c:if>
