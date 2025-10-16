package egovframework.example.worktime.web;

import egovframework.example.member.service.MemberVO;
import egovframework.example.worktime.service.WorktimeReportVO;
import egovframework.example.worktime.service.WorktimeService;
import egovframework.example.worktime.service.WorktimeVO;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import javax.annotation.Resource;
import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/worktime")
public class WorktimeController {

    @Resource(name = "worktimeService")
    private WorktimeService worktimeService;

    /** ✅ 출근 처리 */
    @RequestMapping(value = "/checkIn.do", method = RequestMethod.POST)
    public String checkIn(HttpSession session,
                          @RequestParam(value = "redirectPage", required = false, defaultValue = "status") String redirectPage)
            throws Exception {
        MemberVO loginUser = (MemberVO) session.getAttribute("loginUser");
        if (loginUser == null) return "redirect:/member/login.do";

        worktimeService.checkIn(loginUser.getMemberId());

        // 호출한 페이지에 맞춰 리다이렉트
        if ("home".equals(redirectPage)) {
            return "redirect:/home.do";
        } else {
            return "redirect:/worktime/status.do";
        }
    }

    /** ✅ 퇴근 처리 */
    @RequestMapping(value = "/checkOut.do", method = RequestMethod.POST)
    public String checkOut(HttpSession session,
                           @RequestParam(value = "redirectPage", required = false, defaultValue = "status") String redirectPage)
            throws Exception {
        MemberVO loginUser = (MemberVO) session.getAttribute("loginUser");
        if (loginUser == null) return "redirect:/member/login.do";

        worktimeService.checkOut(loginUser.getMemberId());

        // 호출한 페이지에 맞춰 리다이렉트
        if ("home".equals(redirectPage)) {
            return "redirect:/home.do";
        } else {
            return "redirect:/worktime/status.do";
        }
    }

    /** ✅ 근무 현황 (출근관리 메인 + 통계 그래프 포함) */
    @RequestMapping(value = "/status.do", method = RequestMethod.GET)
    public String status(HttpSession session,
                         @RequestParam(value = "pageIndex", required = false, defaultValue = "1") int pageIndex,
                         Model model) throws Exception {

        MemberVO loginUser = (MemberVO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/member/login.do";
        }

        int memberId = loginUser.getMemberId();
        String loginId = loginUser.getLoginId();

        // 오늘 근무 상태
        WorktimeVO today = worktimeService.getTodayWorktime(memberId);

        // 📌 페이징 처리
        WorktimeVO searchVO = new WorktimeVO();
        searchVO.setMemberId(memberId);
        searchVO.setPageIndex(pageIndex);

        int totalCnt = worktimeService.getWorktimeListCnt(memberId);
        int recordCountPerPage = searchVO.getRecordCountPerPage();
        int firstIndex = (pageIndex - 1) * recordCountPerPage;
        searchVO.setFirstIndex(firstIndex);

        List<WorktimeVO> list = worktimeService.getWorktimeList(searchVO);

        // ✅ 추가: 주간 근태 리포트 (통계 그래프용 데이터)
        List<WorktimeReportVO> weeklyReport = worktimeService.selectWeeklyReport(memberId);
        model.addAttribute("weeklyReport", weeklyReport);

        // 모델에 데이터 바인딩
        model.addAttribute("today", today);
        model.addAttribute("list", list);
        model.addAttribute("loginId", loginId);
        model.addAttribute("totalCnt", totalCnt);
        model.addAttribute("pageIndex", pageIndex);
        model.addAttribute("recordCountPerPage", recordCountPerPage);

        // JSP
        return "worktime/status";
    }

    /** ✅ 주간 리포트 (별도 페이지) */
    @RequestMapping(value = "/report/weekly.do", method = RequestMethod.GET)
    public String weeklyReport(HttpSession session, Model model) throws Exception {
        MemberVO loginUser = (MemberVO) session.getAttribute("loginUser");
        if (loginUser == null) return "redirect:/member/login.do";

        int memberId = loginUser.getMemberId();
        List<WorktimeReportVO> weeklyReport = worktimeService.selectWeeklyReport(memberId);

        model.addAttribute("weeklyReport", weeklyReport);
        return "worktime/status"; // JSP
    }

    /** ✅ 월간 리포트 (별도 페이지) */
    @RequestMapping(value = "/report/monthly.do", method = RequestMethod.GET)
    public String monthlyReport(HttpSession session, Model model) throws Exception {
        MemberVO loginUser = (MemberVO) session.getAttribute("loginUser");
        if (loginUser == null) return "redirect:/member/login.do";

        int memberId = loginUser.getMemberId();
        List<WorktimeReportVO> monthlyReport = worktimeService.selectMonthlyReport(memberId);

        model.addAttribute("monthlyReport", monthlyReport);
        return "worktime/status"; // JSP
    }
}
