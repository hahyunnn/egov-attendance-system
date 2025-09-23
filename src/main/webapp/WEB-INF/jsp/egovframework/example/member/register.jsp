<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/header.jsp" />

<div class="d-flex justify-content-center mt-5">
	<div class="card shadow-sm p-4" style="width: 400px; border-radius: 1rem;">
		<h3 class="mb-4 fw-bold text-center">회원가입</h3>

		<!-- 회원가입 폼 -->
		<form method="post" action="<c:url value='/member/register.do'/>" onsubmit="return validatePassword();">

			<!-- 이름 -->
			<div class="mb-3">
				<label for="name" class="form-label">이름</label>
				<input type="text" class="form-control" id="name" name="name" required>
			</div>

			<!-- 아이디 -->
			<div class="mb-3">
				<label for="loginId" class="form-label">아이디</label>
				<input type="text" class="form-control" id="loginId" name="loginId" required>
			</div>

			<!-- 비밀번호 -->
			<div class="mb-3">
				<label for="password" class="form-label">비밀번호</label>
				<input type="password" class="form-control" id="password" name="password" required>
			</div>

			<!-- 비밀번호 확인 (서버검증을 위해 name 추가) -->
			<div class="mb-3">
				<label for="confirmPassword" class="form-label">비밀번호 확인</label>
				<input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required>
				<div class="form-text text-danger d-none" id="passwordError">비밀번호가 일치하지 않습니다.</div>
			</div>

			<!-- 부서/소속 (name을 VO 필드명 'unit'으로 변경) -->
			<div class="mb-3">
				<label for="department" class="form-label">부서/소속</label>
				<select id="department" name="unit" class="form-select" required>
					<option value="">선택하세요</option>
					<option value="HR">인사부</option>
					<option value="IT">IT부서</option>
					<option value="SALES">영업부</option>
				</select>
			</div>

			<!-- 직급 (name을 VO 필드명 'positionName'으로 변경) -->
			<div class="mb-3">
				<label for="position" class="form-label">직급</label>
				<select id="position" name="positionName" class="form-select" required>
					<option value="">선택하세요</option>
					<option value="STAFF">사원</option>
					<option value="ASSISTANT">대리</option>
					<option value="MANAGER">과장</option>
				</select>
			</div>

			<!-- 입사일 -->
			<div class="mb-3">
				<label for="hireDate" class="form-label">입사일</label>
				<input type="date" class="form-control" id="hireDate" name="hireDate">
			</div>

			<!-- hidden: DB 컬럼 요구 시 기본값 -->
			<input type="hidden" name="useYn" value="Y" />
			<input type="hidden" name="role" value="USER" />

			<!-- 가입 버튼 -->
			<button type="submit" class="btn btn-primary w-100">가입하기</button>
		</form>

		<div class="text-center mt-3">
			<a href="<c:url value='/member/login.do'/>">이미 계정이 있으신가요? 로그인</a>
		</div>
	</div>
</div>

<jsp:include page="/WEB-INF/jsp/egovframework/example/layout/footer.jsp" />

<script>
function validatePassword() {
  const pw = document.getElementById("password").value;
  const confirmPw = document.getElementById("confirmPassword").value;
  const errorMsg = document.getElementById("passwordError");

  if (pw !== confirmPw) {
    errorMsg.classList.remove("d-none");
    return false; // submit 막음
  }
  errorMsg.classList.add("d-none");
  return true;
}
</script>
