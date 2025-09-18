package egovframework.example.worktime.service;

import java.util.List;

import lombok.Data;

@Data
public class WorktimeVO {
    private int id;
    private int memberId;
    private String workDate;
    private String checkIn;
    private String checkOut;
    private String totalTime;

    // 상태 플래그
    private List<String> flags;

    // 📌 페이징 관련
    private int pageIndex = 1;     // 현재 페이지 번호 (기본 1)
    private int pageUnit = 10;     // 페이지 당 레코드 수
    private int pageSize = 5;     // 페이지 사이즈
    private int firstIndex = 0;    // MyBatis offset
    private int recordCountPerPage = 5; // limit
}
