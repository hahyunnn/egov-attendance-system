package egovframework.example.member.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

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
            // 비밀번호 검증 (BCryptPasswordEncoder는 ServiceImpl 안에서 처리해도 됨)
            boolean match = new org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder()
                                .matches(vo.getPassword(), dbMember.getPassword());

            if (match) {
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
}
