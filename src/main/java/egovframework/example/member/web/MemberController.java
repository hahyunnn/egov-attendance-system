package egovframework.example.member.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import egovframework.example.member.service.MemberService;
import egovframework.example.member.service.MemberVO;

@Controller
public class MemberController {

    @Resource(name="memberService")
    private MemberService memberService;

    /** 회원가입 화면 */
    @RequestMapping(value="/member/register.do", method=RequestMethod.GET)
    public String registerForm(@ModelAttribute("memberVO") MemberVO vo, ModelMap model) throws Exception {
        return "member/register";
    }

    /** 회원가입 처리 */
    @RequestMapping(value="/member/register.do", method=RequestMethod.POST)
    public String register(@ModelAttribute("memberVO") MemberVO vo, ModelMap model) throws Exception {
        try {
            memberService.registerMember(vo);
            model.addAttribute("msg", "회원가입이 완료되었습니다. 로그인 해주세요.");
            return "redirect:/member/login.do";
        } catch (Exception e) {
            model.addAttribute("error", "회원가입 중 오류가 발생했습니다.");
            return "member/register";
        }
    }

    /** 로그인 화면 */
    @RequestMapping(value="/member/login.do", method=RequestMethod.GET)
    public String loginForm(@ModelAttribute("memberVO") MemberVO vo, ModelMap model) throws Exception {
        return "member/login";
    }

    /** 로그인 처리 */
    @RequestMapping(value="/member/login.do", method=RequestMethod.POST)
    public String login(@ModelAttribute("memberVO") MemberVO vo, HttpServletRequest request, ModelMap model) throws Exception {
        MemberVO dbMember = memberService.selectMemberByLoginId(vo.getLoginId());

        if (dbMember != null) {
            BCryptPasswordEncoder encoder = new BCryptPasswordEncoder(); // 여기서 직접 생성
            if (encoder.matches(vo.getPassword(), dbMember.getPassword())) {
                HttpSession session = request.getSession();
                session.setAttribute("loginUser", dbMember);
                return "redirect:/home.do";
            }
        }

        model.addAttribute("error", "아이디 또는 비밀번호가 올바르지 않습니다.");
        return "member/login";
    }


    /** 로그아웃 */
    @RequestMapping(value="/member/logout.do")
    public String logout(HttpServletRequest request) throws Exception {
        request.getSession().invalidate();
        return "redirect:/home.do";
    }
    
    /** 마이페이지 (내 정보 조회) */
    @RequestMapping("/member/mypage.do")
    public String mypage(HttpSession session, Model model) throws Exception {
        MemberVO loginUser = (MemberVO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/member/login.do"; // 로그인 안 되어 있으면 로그인 페이지로
        }

        // DB에서 최신 정보 조회
        MemberVO member = memberService.selectMemberByLoginId(loginUser.getLoginId());
        model.addAttribute("member", member);

        return "member/mypage"; // member/mypage.jsp 로 forward
    }
    
    /** 비밀번호 변경 화면 */
    @RequestMapping("/member/editPassword.do")
    public String editPasswordPage() {
        return "member/editPassword";
    }

    /** 비밀번호 변경 처리 */
    @RequestMapping(value="/member/updatePassword.do", method=RequestMethod.POST)
    public String updatePassword(
            @RequestParam String currentPassword,
            @RequestParam String newPassword,
            @RequestParam String confirmPassword,
            HttpSession session,
            Model model) throws Exception {

        MemberVO loginUser = (MemberVO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/member/login.do";
        }

        MemberVO member = memberService.selectMemberByLoginId(loginUser.getLoginId());

        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder(); // 직접 생성

        // 1. 현재 비밀번호 확인
        if (!encoder.matches(currentPassword, member.getPassword())) {
            model.addAttribute("error", "현재 비밀번호가 일치하지 않습니다.");
            return "member/editPassword";
        }

        // 2. 새 비밀번호 확인
        if (!newPassword.equals(confirmPassword)) {
            model.addAttribute("error", "새 비밀번호가 일치하지 않습니다.");
            return "member/editPassword";
        }

        // 3. 비밀번호 업데이트
        memberService.updatePassword(loginUser.getLoginId(), newPassword);

        return "redirect:/member/mypage.do";
    }

}
