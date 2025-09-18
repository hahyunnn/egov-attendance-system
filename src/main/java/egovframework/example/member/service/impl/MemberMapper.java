package egovframework.example.member.service.impl;

import egovframework.example.member.service.MemberVO;
import org.egovframe.rte.psl.dataaccess.mapper.Mapper;

@Mapper("memberMapper")
public interface MemberMapper {
    // 회원가입
    void insertMember(MemberVO member) throws Exception;

    // 로그인 아이디로 회원 조회
    MemberVO selectMemberByLoginId(String loginId) throws Exception;
}
