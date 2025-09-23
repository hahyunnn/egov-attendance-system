package egovframework.example.worktime.service;

import lombok.Data;

/**
 * 근태 리포트 VO (주간/월간 집계용)
 */
@Data
public class WorktimeReportVO {

    private int memberId;         // 사용자 PK
    private String period;        // 주차(YYYYWW) 또는 월(YYYY-MM)

    private String totalWorkTime; // 총 근무시간 (HH:MM:SS 형식)
    private double avgHours;      // 평균 근무시간 (시간 단위, 예: 7.5)
    private int lateCount;        // 지각 횟수
    private int earlyLeaveCount;  // 조퇴 횟수
    
    private int workDays;   // 총 근무일수
    private int leaveDays;  // 사용 연차
}
