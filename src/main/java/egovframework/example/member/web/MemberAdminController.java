package egovframework.example.member.web;

import java.util.List;
import javax.annotation.Resource;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestMethod;

import egovframework.example.member.service.MemberService;
import egovframework.example.member.service.MemberVO;

@Controller
@RequestMapping("/member/admin")
public class MemberAdminController {

    @Resource(name = "memberService")
    private MemberService memberService;

    /** 회원 목록 */
    @RequestMapping("/list.do")
    public String list(Model model) throws Exception {
        List<MemberVO> members = memberService.selectAllMembers();
        model.addAttribute("memberList", members);
        return "member/admin/list"; // /WEB-INF/jsp/egovframework/example/member/list.jsp
    }

    /** 회원 상세 */
    @RequestMapping("/detail.do")
    public String detail(@RequestParam("id") int memberId, Model model) throws Exception {
        MemberVO member = memberService.selectMemberById(memberId);
        model.addAttribute("member", member);
        return "member/admin/detail";
    }

    /** 회원 상태 토글 (활성/비활성) */
    @RequestMapping(value="/toggleUseYn.do", method=RequestMethod.POST)
    public String toggleUseYn(@RequestParam("id") int memberId,
                              @RequestParam("useYn") String useYn) throws Exception {
        memberService.updateUseYn(memberId, useYn);
        return "redirect:/member/admin/list.do";
    }

    /** 회원 삭제 */
    @RequestMapping("/delete.do")
    public String delete(@RequestParam("id") int memberId) throws Exception {
        memberService.deleteMember(memberId);
        return "redirect:/member/admin/list.do";
    }
    
    /** 부서/직급 수정 */
    @RequestMapping(value="/updateInfo.do", method=RequestMethod.POST)
    public String updateInfo(MemberVO vo) throws Exception {
        memberService.updateMemberInfo(vo); // 서비스 호출
        return "redirect:/member/admin/detail.do?id=" + vo.getMemberId();
    }

}
