package com.techblog.dao;

import com.techblog.entities.Category;
import com.techblog.entities.Post;
import java.sql.Timestamp;
import java.sql.Connection;
import java.sql.Statement;
import java.sql.ResultSet;
import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.List;

public class PostDao {

    Connection con;

    public PostDao(Connection con) {
        this.con = con;
    }

    public ArrayList<Category> getAllCategories() {
        ArrayList<Category> list = new ArrayList<>();

        try {

            String query = "Select * from categories";

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(query);
            while (rs.next()) {
                int cid = rs.getInt("cid");
                String name = rs.getString("name");
                String description = rs.getString("description");

                Category c = new Category(cid, name, description);
                list.add(c);

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public boolean savePost(Post p) {
        boolean f = false;

        try {

            String query = "INSERT INTO posts(pTitle, pContent, pCode, pPic, catId, userId) VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, p.getpTitle());
            ps.setString(2, p.getpContent());
            ps.setString(3, p.getpCode());
            ps.setString(4, p.getpPic());
            ps.setInt(5, p.getCatId());
            ps.setInt(6, p.getUserId());

            ps.executeUpdate();
            f = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    public List<Post> getAllPost() {

        List<Post> list = new ArrayList<>();
        // Fetching all the post

        try {

            PreparedStatement ps = con.prepareStatement("SELECT * FROM posts order by pid desc");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int pid = rs.getInt("pid");
                String pTitle = rs.getString("pTitle");
                String pContent = rs.getString("pContent");
                String pCode = rs.getString("pCode");
                String pPic = rs.getString("pPic");
                Timestamp date = rs.getTimestamp("pDate");
                int catId = rs.getInt("catId");
                int userId = rs.getInt("userId");
                Post post = new Post(pid, pTitle, pContent, pCode, pPic, date, catId, userId);

                list.add(post);

            }

        } catch (Exception e) {
            e.printStackTrace();;
        }

        return list;
    }

    public List<Post> getPostByCatId(int catId) {

        List<Post> list = new ArrayList<>();
        //Fetching all post by ID

        try {

            PreparedStatement ps = con.prepareStatement("SELECT * FROM posts WHERE catId = ?");
            ps.setInt(1, catId);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int pid = rs.getInt("pid");
                String pTitle = rs.getString("pTitle");
                String pContent = rs.getString("pContent");
                String pCode = rs.getString("pCode");
                String pPic = rs.getString("pPic");
                Timestamp date = rs.getTimestamp("pDate");
                int userId = rs.getInt("userId");
                Post post = new Post(pid, pTitle, pContent, pCode, pPic, date, catId, userId);

                list.add(post);

            }

        } catch (Exception e) {
            e.printStackTrace();;
        }

        return list;
    }

    public Post getPostbyPostId(int postId) {

        Post post = null;
        String query = "select * from posts where pid = ?";

        try {
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, postId);
            
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                int pid = rs.getInt("pid");
                String pTitle = rs.getString("pTitle");
                String pContent = rs.getString("pContent");
                String pCode = rs.getString("pCode");
                String pPic = rs.getString("pPic");
                Timestamp date = rs.getTimestamp("pDate");
                int userId = rs.getInt("userId");
                int cid = rs.getInt("catId");
                post = new Post(pid, pTitle, pContent, pCode, pPic, date, cid, userId);
                
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return post;
    }
}
