package egovframework.example.notice.web;

import java.io.File;
import java.util.List;
import java.util.UUID;

import javax.annotation.Resource;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import egovframework.example.member.service.MemberVO;
import egovframework.example.notice.service.NoticeAttachmentVO;
import egovframework.example.notice.service.NoticeService;
import egovframework.example.notice.service.NoticeVO;

@Controller
@RequestMapping("/notice")
public class NoticeController {

    @Resource(name="noticeService")
    private NoticeService noticeService;

    /** 목록 */
    @GetMapping("/list.do")
    public String list(Model model) {
        List<NoticeVO> list = noticeService.selectNoticeList();
        model.addAttribute("noticeList", list);
        return "notice/noticeList"; 
        // JSP: /WEB-INF/jsp/egovframework/example/notice/noticeList.jsp
    }

    /** 상세 (조회수 증가 포함) */
    @GetMapping("/detail.do")
    public String detail(@RequestParam("id") int id, Model model) {
        NoticeVO notice = noticeService.getNoticeForView(id);
        model.addAttribute("notice", notice);
        return "notice/noticeDetail";
    }

    /** 등록 화면 */
    @GetMapping("/write.do")
    public String writeForm(HttpSession session) {
        MemberVO loginUser = (MemberVO) session.getAttribute("loginUser");
        if (loginUser == null || !"admin".equals(loginUser.getLoginId())) {
            return "redirect:/member/login.do";
        }
        return "notice/noticeWrite";
    }

    /** 등록 처리 */
    @PostMapping("/write.do")
    public String write(@ModelAttribute NoticeVO vo,
                        @RequestParam(value="files", required=false) List<MultipartFile> files,
                        HttpSession session) throws Exception {
        MemberVO loginUser = (MemberVO) session.getAttribute("loginUser");
        if (loginUser == null || !"admin".equals(loginUser.getLoginId())) {
            return "redirect:/member/login.do";
        }

        vo.setWriter("admin");

        // 1. 공지 저장 (noticeId 생성됨)
        noticeService.insertNotice(vo);
        int noticeId = vo.getNoticeId();

        // 2. 서버 저장 경로 (외부 C드라이브 고정)
        String uploadPath = "C:/uploads/notice";
        File uploadDir = new File(uploadPath);

        if (!uploadDir.exists()) {
            boolean created = uploadDir.mkdirs();
            System.out.println(created ? "업로드 경로 생성 완료: " + uploadPath
                                       : "업로드 경로 생성 실패: " + uploadPath);
        }

        // 3. 첨부파일 저장
        int seq = 1;
        if (files != null) {
            for (MultipartFile file : files) {
                if (!file.isEmpty()) {
                    String originalName = file.getOriginalFilename();
                    String storedName = UUID.randomUUID() + "_" + originalName;
                    File dest = new File(uploadDir, storedName);
                    file.transferTo(dest);

                    // 첨부파일 DB 저장
                    NoticeAttachmentVO attach = new NoticeAttachmentVO();
                    attach.setNoticeId(noticeId);
                    attach.setSeq(seq++);
                    attach.setOriginalName(originalName);
                    attach.setStoredName(storedName);
                    attach.setFilePath("/uploads/notice/" + storedName); // 웹에서 접근할 수 있는 경로
                    attach.setFileSize(file.getSize());
                    attach.setUploader("admin");

                    noticeService.insertAttachment(attach);

                    System.out.println("파일 저장 및 DB 반영 완료: " + dest.getAbsolutePath());
                }
            }
        }

        return "redirect:/notice/list.do";
    }


    /** 수정 화면 */
    @GetMapping("/edit.do")
    public String editForm(@RequestParam("id") int id, Model model, HttpSession session) {
        MemberVO loginUser = (MemberVO) session.getAttribute("loginUser");
        if (loginUser == null || !"admin".equals(loginUser.getLoginId())) {
            return "redirect:/member/login.do";
        }

        NoticeVO notice = noticeService.getNoticeForEdit(id);
        model.addAttribute("notice", notice);
        return "notice/noticeEdit"; 
    }

    /** 수정 처리 */
    @PostMapping("/edit.do")
    public String editSubmit(NoticeVO notice, HttpSession session) {
        MemberVO loginUser = (MemberVO) session.getAttribute("loginUser");
        if (loginUser == null || !"admin".equals(loginUser.getLoginId())) {
            return "redirect:/member/login.do";
        }

        // writer 강제 세팅
        notice.setWriter(loginUser.getLoginId());  // or "admin"

        noticeService.updateNotice(notice);
        return "redirect:/notice/detail.do?id=" + notice.getNoticeId();
    }


    /** 첨부파일 삭제 */
    @PostMapping("/deleteFile.do")
    public String deleteFile(@RequestParam("noticeId") int noticeId, @RequestParam("seq") int seq, HttpSession session) {
        MemberVO loginUser = (MemberVO) session.getAttribute("loginUser");
        if (loginUser == null || !"admin".equals(loginUser.getLoginId())) {
            return "redirect:/member/login.do";
        }

        NoticeAttachmentVO vo = new NoticeAttachmentVO();
        vo.setNoticeId(noticeId);
        vo.setSeq(seq);

        noticeService.deleteAttachment(vo);
        return "redirect:/notice/edit.do?id=" + noticeId;
    }

    /** 공지 삭제 */
    @PostMapping("/delete.do")
    public String delete(@RequestParam("id") int id, HttpSession session) {
        MemberVO loginUser = (MemberVO) session.getAttribute("loginUser");
        if (loginUser == null || !"admin".equals(loginUser.getLoginId())) {
            return "redirect:/member/login.do";
        }

        noticeService.deleteNotice(id);
        return "redirect:/notice/list.do";
    }
}
