package egovframework.example.web;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class HomeController {

    /** 루트 URL 접근 시 홈으로 리다이렉트 */
    @RequestMapping("/")
    public String root() {
        return "redirect:/home.do";
    }

    /** 홈 화면 */
    @RequestMapping("/home.do")
    public String home() {
        return "home";
    }
}
