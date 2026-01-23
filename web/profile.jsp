<%@page import="com.techblog.entities.Category"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.techblog.dao.PostDao"%>
<%@page import="com.techblog.helper.ConnectionProvider"%>
<%@page import="com.techblog.entities.Message"%>
<%@page import="java.io.File"%>
<%@page import="com.techblog.entities.User"%>
<%@page errorPage="errorPage.jsp" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Profile</title>

        <!-- CSS -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/css/bootstrap.min.css" crossorigin="anonymous">
        <link href="css/style.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
        <style>
            .banner-background{
                clip-path: polygon(30% 0%, 70% 0%, 100% 0, 100% 87%, 61% 100%, 30% 86%, 0 100%, 0 0);
            }
            .profile-img {
                max-width: 150px;
                border-radius: 50%;
                box-shadow: 0px 0px 10px rgba(0,0,0,0.3);
            }
            body{
                background:url(image/bg2.avif);
                background-size: cover;
                background-attachment: fixed;
            }
            #post-container img {
                width: 100%;
                height: 250px; /* adjust this value to match McLaren image */
                object-fit: cover; /* crop proportionally to fit */
            }

        </style>
    </head>
    <body>

        <!-- NAVBAR -->
        <nav class="navbar navbar-expand-lg navbar-dark primary-background">
            <a class="navbar-brand hover-underline-animation" href="index.jsp"> 
                <span class="fa fa-asterisk fa-spin"></span> TECH BLOG
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav mr-auto">
                    <li class="nav-item active">
                        <a class="nav-link hover-underline-animation" href="#"> 
                            <span class="fa fa-home"></span> Home
                        </a>
                    </li>
                    <li class="nav-item dropdown active">
                        <a class="nav-link dropdown-toggle hover-underline-animation" href="#" id="navbarDropdown" role="button" data-toggle="dropdown">
                            <span class="fa fa-list-alt"></span> Categories
                        </a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item hover-underline-animation" href="#">Java</a>
                            <a class="dropdown-item hover-underline-animation" href="#">C++</a>
                            <a class="dropdown-item hover-underline-animation" href="#">Python</a>
                            <a class="dropdown-item hover-underline-animation" href="#">JavaScript</a>
                            <a class="dropdown-item hover-underline-animation" href="#">Ruby</a>
                            <div class="dropdown-divider"></div>
                            <a class="dropdown-item hover-underline-animation" href="#">DSA</a>
                        </div>
                    </li>
                    <li class="nav-item active">
                        <a class="nav-link hover-underline-animation" href="#">
                            <span class="fa fa-user-circle-o"></span> Contact Us
                        </a>
                    </li>
                    <li class="nav-item active">
                        <a class="nav-link hover-underline-animation" href="#" data-toggle="modal" data-target="#add-post-modal">
                            <span class="fa fa-plus"></span> POST 
                        </a>
                    </li>
                </ul>

                <ul class="navbar-nav ml-auto">
                    <li class="nav-item active">
                        <a class="nav-link hover-underline-animation" href="#!" data-toggle="modal" data-target="#profile-modal">
                            <span class="fa fa-user-circle"></span> <%= user.getName()%>
                        </a>
                    </li>
                    <li class="nav-item active">
                        <a class="nav-link hover-underline-animation" href="LogoutServlet">
                            <span class="fa fa-sign-out"></span> Log Out
                        </a>
                    </li>
                </ul>
            </div>
        </nav>

        <!-- NAVBAR Ends -->

        <%
            Message m = (Message) session.getAttribute("msg");
            if (m != null) {
        %>

        <div class="alert <%= m.getCssClass()%>" role="alert">
            <%= m.getContent()%>
        </div>

        <%
                session.removeAttribute("msg");
            }
        %>

        <!--Main Body Of Page-->

        <main>
            <div class="conatiner">
                <div class="row mt-4">

                    <!--First Column-->
                    <div class="col-md-4">
                        <div class="list-group">
                            <a href="#" onclick="getPosts(0, this)" class=" c-link list-group-item list-group-item-action active">
                                All Posts
                            </a>

                            <%
                                PostDao pd = new PostDao(ConnectionProvider.getConnection());
                                ArrayList<Category> list1 = pd.getAllCategories();
                                for (Category cc : list1) {
                            %>
                            <a href="#" onclick="getPosts(<%= cc.getCid()%>, this)" class=" c-link list-group-item list-group-item-action"><%= cc.getName()%></a>
                            <%
                                }
                            %>

                        </div>
                    </div>

                    <!--Second Column-->
                    <div class="col-md-8">
                        <div class="conatiner text-center" id="loader">
                            <i class="fa fa-refresh fa-2x fa-spin"></i>
                            <h3 class="mt-2">Loading...</h3>
                        </div>
                        <div class="container-fluid" id="post-container">

                        </div>
                    </div>
                </div>
            </div>
        </main>

        <!--Body Of Page Ends-->


        <!-- Modal -->
        <div class="modal fade" id="profile-modal" tabindex="-1" role="dialog">
            <div class="modal-dialog" role="document">
                <div class="modal-content">
                    <div class="modal-header primary-background text-white text-center">
                        <h5 class="modal-title">TECHBLOG</h5>
                        <button type="button" class="close" data-dismiss="modal">
                            <span>&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="container text-center">
                            <!-- Profile Image -->
                            <img src="<%= request.getContextPath()%>/pics/<%= user.getProfile()%>" 
                                 class="img-fluid" 
                                 style="border-radius: 50%; max-width: 150px;">


                            <!-- User Name -->
                            <h5 class="mt-3"><%= user.getName()%></h5>

                            <!--Details-->
                            <div id="profile-details">
                                <table class="table">
                                    <tbody>
                                        <tr>
                                            <th scope="row"> ID :</th>
                                            <td><%= user.getId()%></td>
                                        </tr>
                                        <tr>
                                            <th scope="row">EMAIL : </th>
                                            <td><%= user.getEmail()%></td>
                                        </tr>
                                        <tr>
                                            <th scope="row">GENDER : </th>
                                            <td><%= user.getGender()%></td>
                                        </tr>
                                        <tr>
                                            <th scope="row">ABOUT : </th>
                                            <td><%= user.getAbout()%></td>
                                        </tr>
                                        <tr>
                                            <th scope="row">Registered On : </th>
                                            <td><%= user.getDateTime().toString()%></td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>

                            <!--Profile Modal-->
                            <div id="profile-edit" style="display: none;">
                                <h3 class="mt-2">Please Edit Carefully !</h3>
                                <form action="EditServlet" method="post" enctype="multipart/form-data">
                                    <table class="table">

                                        <tr>
                                            <td>ID: </td>
                                            <td><%= user.getId()%></td>
                                        </tr>
                                        <tr>
                                            <td>NAME: </td>
                                            <td><input class="form-control" type="text" name="user_name" value="<%= user.getName()%>"></td>
                                        </tr>
                                        <tr>
                                            <td>EMAIL: </td>
                                            <td><input class="form-control" type="email" name="user_email" value="<%= user.getEmail()%>"></td>
                                        </tr>
                                        <tr>
                                            <td>PASSWORD: </td>
                                            <td><input class="form-control" type="password" name="user_password" value="<%= user.getPassword()%>"></td>
                                        </tr>
                                        <tr>
                                            <td>GENDER: </td>
                                            <td><%= user.getGender()%></td>
                                        </tr>
                                        <tr>
                                            <td>ABOUT: </td>
                                            <td>
                                                <textarea class="form-control" rows="3" name="user_about"><%= user.getAbout()%></textarea>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>New Profile:  </td>
                                            <td>
                                                <input type="file" name="image" class="form-control">
                                            </td>
                                        </tr>

                                    </table>

                                    <div class="container">
                                        <button type="submit" class="btn btn-outline-success">SAVE</button>
                                    </div>

                                </form>
                            </div>

                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                        <button id="edit-profile-button" type="button" class="btn btn-primary">EDIT</button>
                    </div>
                </div>
            </div>
        </div>

        <!--Profile Modal Ends-->

        <!--Post Modal-->

        <div class="modal fade" id="add-post-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="exampleModalLabel">Enter Post Details</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <form id="add-post-form" action="AddPostServlet" method="post">

                            <div class="form-group">
                                <select class="form-control" name="cid">
                                    <option selected disabled>---Select Category---</option>
                                    <%
                                        PostDao postd = new PostDao(ConnectionProvider.getConnection());
                                        ArrayList<Category> list = postd.getAllCategories();

                                        for (Category c : list) {
                                    %>
                                    <option value="<%= c.getCid()%>"><%= c.getName()%></option>
                                    <%
                                        }
                                    %>
                                </select>
                            </div>

                            <div class="form-group">
                                <input name="pTitle" type="text" placeholder="Enter Title Of Post" class="form-control"/>
                            </div>

                            <div class="form-group">
                                <textarea name="pContent" class="form-control" style="height: 200px" placeholder="Enter The Content"></textarea>
                            </div>

                            <div class="form-group">
                                <textarea name="pCode" class="form-control" style="height: 100px" placeholder="Enter The Program (Optional)"></textarea>
                            </div>

                            <div class="form-group">
                                <label>Select Image</label><br>
                                <input type="file" name="pImage">
                            </div>

                            <div class="conatiner text-center">
                                <button type="submit" class="btn btn-outline-primary">POST</button>
                            </div>

                        </form>
                    </div>

                </div>
            </div>
        </div>

        <!--End Of Post Modal-->                  

        <!-- Scripts -->
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.0/dist/umd/popper.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/js/bootstrap.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.2/sweetalert.min.js"></script>

        <script>
                                $("document").ready(function () {

                                    let editStatus = false;

                                    $('#edit-profile-button').click(function () {

                                        if (editStatus == false) {
                                            $('#profile-details').hide();
                                            $('#profile-edit').show();
                                            editStatus = true;

                                            $(this).text("Back");

                                        } else {

                                            $('#profile-details').show();
                                            $('#profile-edit').hide();
                                            editStatus = false;

                                            $(this).text("Edit");
                                        }

                                    })
                                })
        </script>
        <!--Post JS-->

        <script>

            $("document").ready(function (e) {

                $('#add-post-form').on("submit", function (event) {
                    event.preventDefault();
                    console.log("SUBMIT BUTTON CLICKED")

                    let form = new FormData(this);

                    $.ajax({
                        url: "AddPostServlet",
                        type: 'POST',
                        data: form,
                        success: function (data, textStatus, jqXHR) {
                            console.log(data);

                            if (data.trim() === 'DONE') {
                                swal("Good job!", "Submission Successfull", "success");
                            } else {
                                swal("Error", "Something Went Wrong !", "error");
                            }
                        },
                        error: function (jqXHR, textStatus, errorThrown) {
                            swal("Error", "Something Went Wrong !", "error");
                        },
                        processData: false,
                        contentType: false
                    })
                })
            })

        </script>

        <!--Loading Post Using AJAX-->
        <script>

            function getPosts(catId, temp) {

                $("#loader").show();
                $("#post-container").hide();
                $(".c-link").removeClass('active');

                $.ajax({
                    url: "loadPost.jsp",
                    data: {cid: catId},
                    success: function (data, textStatus, jqXHR) {
                        console.log(data);
                        $("#loader").hide();
                        $("#post-container").show();
                        $("#post-container").html(data);
                        $(temp).addClass('active')
                    }
                })
            }

            $("document").ready(function (e) {

                let allPostRef = $('.c-link')[0]
                getPosts(0, allPostRef)

                getPosts(0)
            })
        </script>
    </body>
</html>
