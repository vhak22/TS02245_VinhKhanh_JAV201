package entity;

import jakarta.persistence.*;

import com.sun.istack.NotNull;

import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "Users")
public class User {
    @Id
    @Column(name="Id")
    @NotNull
    String id;

    @Column(name="Password")
    @NotNull
    String password;

    @Column(name="Fullname")
    @NotNull
    String fullname;

    @Column(name="Email")
    @NotNull
    String email;

    @Column(name="Admin")
    @NotNull
    boolean admin;



    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getFullname() {
        return fullname;
    }

    public void setFullname(String fullname) {
        this.fullname = fullname;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public boolean isAdmin() {
        return admin;
    }

    public void setAdmin(boolean admin) {
        this.admin = admin;
    }

    public User() {
    }

    public User(String fullname, String id, String password, String email, boolean admin, List<Favorite> favorites) {
        this.fullname = fullname;
        this.id = id;
        this.password = password;
        this.email = email;
        this.admin = admin;
        this.favorites = favorites;
    }

    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Favorite> favorites = new ArrayList<>();

    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Share> shares = new ArrayList<>();

    // Getter và Setter cho favorites
    public List<Favorite> getFavorites() {
        return favorites;
    }

    public void setFavorites(List<Favorite> favorites) {
        this.favorites = favorites;
    }

    // Getter và Setter cho shares
    public List<Share> getShares() {
        return shares;
    }

    public void setShares(List<Share> shares) {
        this.shares = shares;
    }
}

