package entity;

import java.util.Date;

public class Test {
    private String title;
    private Long shareCount;
    private Date firstShare;
    private Date lastShare;

    public Test() {
    }

    public Test(String title, Long shareCount, Date firstShare, Date lastShare) {
        this.title = title;
        this.shareCount = shareCount;
        this.firstShare = firstShare;
        this.lastShare = lastShare;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public Long getShareCount() {
        return shareCount;
    }

    public void setShareCount(Long shareCount) {
        this.shareCount = shareCount;
    }

    public Date getFirstShare() {
        return firstShare;
    }

    public void setFirstShare(Date firstShare) {
        this.firstShare = firstShare;
    }

    public Date getLastShare() {
        return lastShare;
    }

    public void setLastShare(Date lastShare) {
        this.lastShare = lastShare;
    }
}
