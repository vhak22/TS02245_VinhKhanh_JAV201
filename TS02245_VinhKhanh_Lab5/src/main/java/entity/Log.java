package entity;

import jakarta.persistence.*;

import java.util.Date;

@Entity
@Table(name = "Logs") // Tên bảng trong SQL Server
public class Log {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY) // Tự tăng (Identity)
    @Column(name = "id")
    private Long id;

    @Column(name = "uri")
    private String uri; // Lưu đường dẫn (VD: /index.jsp)

    @Temporal(TemporalType.TIMESTAMP) // Lưu cả ngày và giờ
    @Column(name = "access_time")     // Tên cột trong SQL là access_time
    private Date accessTime;

    @Column(name = "username")
    private String username;

    // --- Constructor Rỗng (Bắt buộc cho JPA) ---
    public Log() {
    }

    // --- Constructor có tham số (Để code nhanh hơn trong Filter) ---
    public Log(String uri, Date accessTime, String username) {
        this.uri = uri;
        this.accessTime = accessTime;
        this.username = username;
    }

    // --- Getter và Setter (Bắt buộc) ---
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getUri() {
        return uri;
    }

    public void setUri(String uri) {
        this.uri = uri;
    }

    public Date getAccessTime() {
        return accessTime;
    }

    public void setAccessTime(Date accessTime) {
        this.accessTime = accessTime;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }
}