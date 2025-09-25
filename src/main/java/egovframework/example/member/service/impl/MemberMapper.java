package egovframework.example.member.service.impl;

import egovframework.example.member.service.MemberVO;

import java.util.List;

import org.egovframe.rte.psl.dataaccess.mapper.Mapper;

@Mapper("memberMapper")
public interface MemberMapper {
    // 회원가입
    void insertMember(MemberVO member) throws Exception;

    // 로그인 아이디로 회원 조회
    MemberVO selectMemberByLoginId(String loginId) throws Exception;

    // 비밀번호 변경
    void updatePassword(MemberVO vo) throws Exception;
    
    List<MemberVO> selectAllMembers() throws Exception;
    MemberVO selectMemberById(int memberId) throws Exception;
    void updateUseYn(MemberVO vo) throws Exception; // ✅ Y/N 토글
    void deleteMember(int memberId) throws Exception;
    
    void updateMemberInfo(MemberVO vo) throws Exception;
}
