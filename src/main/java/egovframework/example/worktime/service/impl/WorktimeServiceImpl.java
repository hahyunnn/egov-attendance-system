package egovframework.example.worktime.service.impl;

import egovframework.example.worktime.service.WorktimeReportVO;
import egovframework.example.worktime.service.WorktimeService;
import egovframework.example.worktime.service.WorktimeVO;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

@Service("worktimeService")
public class WorktimeServiceImpl extends EgovAbstractServiceImpl implements WorktimeService {

    @Resource(name="worktimeMapper")
    private WorktimeMapper worktimeMapper;

    @Override
    public void checkIn(int memberId) throws Exception {
        // 출근 기록 추가
        worktimeMapper.insertCheckIn(memberId);

        // 오늘 기록 조회 후 지각 여부 확인
        WorktimeVO today = worktimeMapper.selectTodayWorktime(memberId);
        if (today != null && today.getCheckIn() != null) {
            String checkInTime = today.getCheckIn().substring(11); // HH:mm:ss

            if (checkInTime.compareTo("09:00:00") > 0) {
                worktimeMapper.insertFlag(today.getId(), "지각");
            }
        }
    }

    @Override
    public void checkOut(int memberId) throws Exception {
        // 퇴근 기록 업데이트
        worktimeMapper.updateCheckOut(memberId);

        // 오늘 기록 조회 후 조퇴/초과근무 여부 확인
        WorktimeVO today = worktimeMapper.selectTodayWorktime(memberId);
        if (today != null && today.getCheckOut() != null) {
            String checkOutTime = today.getCheckOut().substring(11); // HH:mm:ss

            if (checkOutTime.compareTo("18:00:00") < 0) {
                worktimeMapper.insertFlag(today.getId(), "조퇴");
            } else if (today.getTotalTime() != null &&
                       today.getTotalTime().compareTo("08:00:00") > 0) {
                worktimeMapper.insertFlag(today.getId(), "초과근무");
            }
        }
    }

    @Override
    public WorktimeVO getTodayWorktime(int memberId) throws Exception {
        return worktimeMapper.selectTodayWorktime(memberId);
    }

    @Override
    public List<WorktimeVO> getWorktimeList(int memberId) throws Exception {
        return worktimeMapper.selectWorktimeList(memberId);
    }
    
    @Override
    public List<WorktimeVO> getWorktimeList(WorktimeVO vo) throws Exception {
        return worktimeMapper.selectWorktimeList(vo);
    }

    @Override
    public int getWorktimeListCnt(int memberId) throws Exception {
        return worktimeMapper.selectWorktimeListCnt(memberId);
    }
    
    @Override
    public List<WorktimeReportVO> selectWeeklyReport(int memberId) throws Exception {
        return worktimeMapper.selectWeeklyReport(memberId);
    }
    @Override
    public List<WorktimeReportVO> selectMonthlyReport(int memberId) throws Exception {
        return worktimeMapper.selectMonthlyReport(memberId);
    }

}
