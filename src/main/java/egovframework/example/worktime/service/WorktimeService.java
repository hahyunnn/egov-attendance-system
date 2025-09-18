package egovframework.example.worktime.service;

import java.util.List;

public interface WorktimeService {
    void checkIn(int memberId) throws Exception;
    void checkOut(int memberId) throws Exception;
    WorktimeVO getTodayWorktime(int memberId) throws Exception;
    List<WorktimeVO> getWorktimeList(int memberId) throws Exception; // 히스토리 조회
    List<WorktimeVO> getWorktimeList(WorktimeVO vo) throws Exception;
    int getWorktimeListCnt(int memberId) throws Exception;
    List<WorktimeReportVO> selectWeeklyReport(int memberId) throws Exception;
    List<WorktimeReportVO> selectMonthlyReport(int memberId) throws Exception;
}
