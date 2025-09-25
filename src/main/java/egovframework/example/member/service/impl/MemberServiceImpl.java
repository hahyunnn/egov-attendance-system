package egovframework.example.member.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import egovframework.example.member.service.MemberService;
import egovframework.example.member.service.MemberVO;

@Service("memberService")
public class MemberServiceImpl implements MemberService {

    @Resource(name="memberMapper")
    private MemberMapper memberMapper;

    private final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();

    @Override
    public void registerMember(MemberVO vo) throws Exception {
        vo.setPassword(encoder.encode(vo.getPassword())); // 비밀번호 암호화
        vo.setUseYn("Y"); // 기본값: 활성
        memberMapper.insertMember(vo);
    }

    @Override
    public MemberVO selectMemberByLoginId(String loginId) throws Exception {
        return memberMapper.selectMemberByLoginId(loginId);
    }

    @Override
    public void updatePassword(String loginId, String newPassword) throws Exception {
        String encPw = encoder.encode(newPassword);
        MemberVO vo = new MemberVO();
        vo.setLoginId(loginId);
        vo.setPassword(encPw);
        memberMapper.updatePassword(vo);
    }

    @Override
    public List<MemberVO> selectAllMembers() throws Exception {
        return memberMapper.selectAllMembers();
    }

    @Override
    public MemberVO selectMemberById(int memberId) throws Exception {
        return memberMapper.selectMemberById(memberId);
    }

    @Override
    public void updateUseYn(int memberId, String useYn) throws Exception {
        MemberVO vo = new MemberVO();
        vo.setMemberId(memberId);
        vo.setUseYn(useYn);
        memberMapper.updateUseYn(vo); // ✅ Mapper 호출
    }

    @Override
    public void deleteMember(int memberId) throws Exception {
        memberMapper.deleteMember(memberId);
    }
    
    @Override
    public void updateMemberInfo(MemberVO vo) throws Exception {
        // 필요한 값만 들어온 VO (unit, positionName, memberId)를 Mapper에 넘김
        memberMapper.updateMemberInfo(vo);
    }
}
