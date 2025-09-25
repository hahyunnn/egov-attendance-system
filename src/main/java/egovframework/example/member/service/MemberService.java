package egovframework.example.member.service;

import java.util.List;

public interface MemberService {
    void registerMember(MemberVO vo) throws Exception;
    MemberVO selectMemberByLoginId(String loginId) throws Exception;
    void updatePassword(String loginId, String newPassword) throws Exception;

    // 관리자용
    List<MemberVO> selectAllMembers() throws Exception;
    MemberVO selectMemberById(int memberId) throws Exception;

    // 기존 disableMember 대신 updateUseYn 사용
    void updateUseYn(int memberId, String useYn) throws Exception;

    void deleteMember(int memberId) throws Exception;
    
    void updateMemberInfo(MemberVO vo) throws Exception;
}
