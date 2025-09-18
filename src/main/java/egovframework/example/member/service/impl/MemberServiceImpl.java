package egovframework.example.member.service.impl;

import javax.annotation.Resource;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import egovframework.example.member.service.MemberService;
import egovframework.example.member.service.MemberVO;

@Service("memberService")
public class MemberServiceImpl implements MemberService {

    @Resource(name="memberMapper")
    private MemberMapper memberMapper;

    @Override
    public void registerMember(MemberVO vo) throws Exception {
        // 비밀번호 암호화
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        vo.setPassword(encoder.encode(vo.getPassword()));

        // 기본값 세팅
        if (vo.getRole() == null) vo.setRole("USER");
        if (vo.getUseYn() == null) vo.setUseYn("Y");

        memberMapper.insertMember(vo);
    }
    
    @Override
    public MemberVO selectMemberByLoginId(String loginId) throws Exception {
        return memberMapper.selectMemberByLoginId(loginId);
    }
}
