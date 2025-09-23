package egovframework.example.notice.service;

import java.util.Date;
import java.util.List;

import lombok.Data;

@Data
public class NoticeVO {
    private int noticeId;
    private String title;
    private String content;
    private int viewCount;
    private String writer;
    private Date createdAt;
    private Date updatedAt;

    // 첨부파일 리스트
    private List<NoticeAttachmentVO> attachments;
}
