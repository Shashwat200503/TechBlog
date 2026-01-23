<%@page import="com.techblog.entities.User"%>
<%@page import="com.techblog.dao.LikeDao"%>
<%@page import="java.util.List"%>
<%@page import="com.techblog.entities.Post"%>
<%@page import="com.techblog.dao.PostDao"%>
<%@page import="com.techblog.helper.ConnectionProvider"%>

<div class="row">

    <%

        User user = (User) session.getAttribute("currentUser");

        Thread.sleep(500);

        PostDao pd = new PostDao(ConnectionProvider.getConnection());

        int cid = Integer.parseInt(request.getParameter("cid"));
        List<Post> posts = null;

        if (cid == 0) {
            posts = pd.getAllPost();
        } else {
            posts = pd.getPostByCatId(cid);
        }

        if (posts.size() == 0) {
            out.println("<h3 class='display-4 text-center'>No Posts In This Category !</h3>");
            return;
        }
        for (Post p : posts) {
    %>

    <div class="col-md-6 mt-3">
        <div class="card">

            <img class="card-img-top" src="<%= request.getContextPath()%>/blog_pics/<%= p.getpPic()%>" alt="Card image cap">

            <div class="card-body">
                <b><%= p.getpTitle()%></b>
                <p><%= p.getpContent()%></p>
            </div>

            <div class="card-footer">
                <% LikeDao ld = new LikeDao(ConnectionProvider.getConnection());%>
                <a href="#!" onclick="doLike(<%=p.getPid()%>,<%=user.getId()%>)" class="btn btn-outline-danger btn-sm"><i class="fa fa-thumbs-o-up"><span class="like-counter"><%= ld.countLikeOnPost(p.getPid())%></span></i></a>
                <a href="showBlog.jsp?post_id=<%= p.getPid()%>" class="btn btn-outline-primary btn-sm">Read More</a>
                <a href="#!" class="btn btn-outline-secondary btn-sm"><i class="fa fa-commenting-o"><span> 20</span></i></a>
            </div>
        </div>
    </div>

    <%
        }
    %>