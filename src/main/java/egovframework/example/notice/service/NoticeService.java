package egovframework.example.notice.service;

import java.util.List;

public interface NoticeService {

    /** 공지 목록 */
    List<NoticeVO> selectNoticeList();

    /** 공지 상세 (조회수 증가 포함) */
    NoticeVO getNoticeForView(int noticeId);

    /** 공지 수정 화면 조회 (조회수 증가 없음) */
    NoticeVO getNoticeForEdit(int noticeId);

    /** 공지 등록 */
    void insertNotice(NoticeVO vo);

    /** 공지 수정 */
    void updateNotice(NoticeVO vo);
    
    void deleteAttachment(NoticeAttachmentVO vo);
    void insertAttachment(NoticeAttachmentVO attach) throws Exception;
    
    void deleteNotice(int noticeId);
    
    List<NoticeVO> selectRecentNotices(int limit);

}
