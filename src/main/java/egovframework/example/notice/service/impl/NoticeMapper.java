package egovframework.example.notice.service.impl;

import java.util.List;

import egovframework.example.notice.service.NoticeVO;
import egovframework.example.notice.service.NoticeAttachmentVO;

import org.egovframe.rte.psl.dataaccess.mapper.Mapper;

@Mapper("noticeMapper")
public interface NoticeMapper {
    List<NoticeVO> selectNoticeList();
    NoticeVO selectNoticeDetail(int noticeId);
    List<NoticeAttachmentVO> selectAttachments(int noticeId);

    void insertNotice(NoticeVO vo);

    void updateViewCount(int noticeId);
    void updateNotice(NoticeVO notice);
    
    // 추가: 첨부파일 단건 조회
    NoticeAttachmentVO selectSingleAttachment(NoticeAttachmentVO vo);
    
    void insertAttachment(NoticeAttachmentVO attach);

    // 추가: 첨부파일 삭제
    void deleteAttachment(NoticeAttachmentVO vo);
    
    void deleteNotice(int noticeId);
    
    List<NoticeVO> selectRecentNotices(int limit);
}
