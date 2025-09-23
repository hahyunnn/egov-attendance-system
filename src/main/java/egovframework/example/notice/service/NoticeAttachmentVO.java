package egovframework.example.notice.service;

import java.util.Date;

import lombok.Data;

@Data
public class NoticeAttachmentVO {
    private int noticeId;
    private int seq;
    private String originalName;
    private String storedName;
    private String filePath;
    private long fileSize;
    private String uploader;
    private Date uploadedAt;
}
