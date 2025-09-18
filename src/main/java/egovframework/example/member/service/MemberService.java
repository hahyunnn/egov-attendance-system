package egovframework.example.member.service;

public interface MemberService {
    void registerMember(MemberVO vo) throws Exception;
    MemberVO selectMemberByLoginId(String loginId) throws Exception;
}
