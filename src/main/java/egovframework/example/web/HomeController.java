package egovframework.example.web;

import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.example.member.service.MemberVO;
import egovframework.example.notice.service.NoticeService;
import egovframework.example.notice.service.NoticeVO;
import egovframework.example.worktime.service.WorktimeReportVO;
import egovframework.example.worktime.service.WorktimeService;
import egovframework.example.worktime.service.WorktimeVO;

@Controller
public class HomeController {

    @Resource(name = "worktimeService")
    private WorktimeService worktimeService;

    @Resource(name = "noticeService")
    private NoticeService noticeService;   // 📌 공지사항 서비스 추가

    /** 루트 URL 접근 시 홈으로 리다이렉트 */
    @RequestMapping("/")
    public String root() {
        return "redirect:/home.do";
    }

    /** 홈 화면 */
    @RequestMapping("/home.do")
    public String home(Model model, HttpSession session) throws Exception {
        MemberVO loginUser = (MemberVO) session.getAttribute("loginUser");

        if (loginUser != null) {
            int memberId = loginUser.getMemberId();

            // 오늘 근태 현황
            WorktimeVO today = worktimeService.getTodayWorktime(memberId);
            model.addAttribute("today", today);

            // 이번 달 근무 요약
            List<WorktimeReportVO> monthlyReports = worktimeService.selectMonthlyReport(memberId);
            WorktimeReportVO monthSummary = null;
            if (monthlyReports != null && !monthlyReports.isEmpty()) {
                monthSummary = monthlyReports.get(0);
            }
            model.addAttribute("monthSummary", monthSummary);
        }

        // 📌 최근 공지사항 3개
        List<NoticeVO> recentNotices = noticeService.selectRecentNotices(3);
        model.addAttribute("recentNotices", recentNotices);

        return "home";
    }
}
