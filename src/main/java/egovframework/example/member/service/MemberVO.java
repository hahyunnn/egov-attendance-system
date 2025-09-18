package egovframework.example.member.service;

import java.util.Date;
import lombok.Data;

@Data
public class MemberVO {
    private int memberId;          // 고유 ID (AUTO_INCREMENT)
    private String loginId;        // 로그인 아이디
    private String password;       // 비밀번호
    private String name;           // 이름
    private String role;           // 권한 (USER / ADMIN)
    private String unit;           // 부서/소속
    private String positionName;   // 직급
    private Date hireDate;         // 입사일
    private String useYn;          // 사용 여부 (Y/N)
    private Date createdAt;        // 가입일
}
