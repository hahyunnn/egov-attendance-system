package egovframework.example.worktime.service.impl;

import egovframework.example.worktime.service.WorktimeReportVO;
import egovframework.example.worktime.service.WorktimeVO;
import java.util.List;
import org.apache.ibatis.annotations.Param;
import org.egovframe.rte.psl.dataaccess.mapper.Mapper;

@Mapper("worktimeMapper")
public interface WorktimeMapper {
    void insertCheckIn(int memberId);
    void updateCheckOut(int memberId);

    WorktimeVO selectTodayWorktime(int memberId);   // flags 포함
    List<WorktimeVO> selectWorktimeList(int memberId);

    void insertFlag(@Param("worktimeId") int worktimeId,
                    @Param("flagType") String flagType);
    
    List<WorktimeVO> selectWorktimeList(WorktimeVO vo);
    int selectWorktimeListCnt(int memberId);
    
    List<WorktimeReportVO> selectWeeklyReport(int memberId);
    List<WorktimeReportVO> selectMonthlyReport(int memberId);

}
