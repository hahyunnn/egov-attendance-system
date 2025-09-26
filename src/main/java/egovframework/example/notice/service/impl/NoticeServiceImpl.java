package egovframework.example.notice.service.impl;

import java.io.File;
import java.util.List;
import javax.annotation.Resource;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import egovframework.example.notice.service.NoticeService;
import egovframework.example.notice.service.NoticeVO;
import egovframework.example.notice.service.NoticeAttachmentVO;

@Service("noticeService")
@Transactional
public class NoticeServiceImpl implements NoticeService {

    @Resource(name="noticeMapper")
    private NoticeMapper noticeMapper;

    /** 공지 목록 */
    @Override
    public List<NoticeVO> selectNoticeList() {
        return noticeMapper.selectNoticeList();
    }

    /** 공지 상세 (조회수 증가 포함) */
    @Override
    public NoticeVO getNoticeForView(int noticeId) {
        noticeMapper.updateViewCount(noticeId);
        NoticeVO vo = noticeMapper.selectNoticeDetail(noticeId);
        vo.setAttachments(noticeMapper.selectAttachments(noticeId));
        return vo;
    }

    /** 공지 수정 화면 조회 (조회수 증가 없음) */
    @Override
    public NoticeVO getNoticeForEdit(int noticeId) {
        NoticeVO vo = noticeMapper.selectNoticeDetail(noticeId);
        vo.setAttachments(noticeMapper.selectAttachments(noticeId));
        return vo;
    }

    /** 공지 등록 */
    @Override
    public void insertNotice(NoticeVO vo) {
        noticeMapper.insertNotice(vo);

        if (vo.getAttachments() != null) {
            int seq = 1;
            for (NoticeAttachmentVO attach : vo.getAttachments()) {
                attach.setNoticeId(vo.getNoticeId());
                attach.setSeq(seq++);
                noticeMapper.insertAttachment(attach);
            }
        }
    }

    /** 공지 수정 */
    @Override
    public void updateNotice(NoticeVO vo) {
        noticeMapper.updateNotice(vo);

        // 첨부파일 추가 (필요 시 기존 삭제/교체 로직도 구현 가능)
        if (vo.getAttachments() != null) {
            int seq = 1;
            for (NoticeAttachmentVO attach : vo.getAttachments()) {
                attach.setNoticeId(vo.getNoticeId());
                attach.setSeq(seq++);
                noticeMapper.insertAttachment(attach);
            }
        }
    }
    
    @Override
    public void insertAttachment(NoticeAttachmentVO attach) throws Exception {
        noticeMapper.insertAttachment(attach);
    }
    
    @Override
    public void deleteAttachment(NoticeAttachmentVO vo) {
        // 1. DB에서 해당 파일 정보 조회
        NoticeAttachmentVO fileInfo = noticeMapper.selectSingleAttachment(vo);

        if (fileInfo != null) {
            // 2. DB 삭제
            noticeMapper.deleteAttachment(vo);

            // 3. 실제 파일 삭제
            File file = new File(fileInfo.getFilePath());
            if (file.exists()) {
                boolean deleted = file.delete();
                if (!deleted) {
                    System.out.println("⚠ 파일 삭제 실패: " + fileInfo.getFilePath());
                }
            }
        }
    }
    
    @Override
    public void deleteNotice(int noticeId) {
        noticeMapper.deleteNotice(noticeId);
    }
    
    @Override
    public List<NoticeVO> selectRecentNotices(int limit) {
        return noticeMapper.selectRecentNotices(limit);
    }



}
