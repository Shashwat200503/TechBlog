<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page isErrorPage="true" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Sorry | Something Went Wrong</title>

        <!-- CSS -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/css/bootstrap.min.css" integrity="sha384-Vkoo8x4CGsO3+Hhxv8T/Q5PaXtkKtu6ug5TOeNV6gBiFeWPGFN9MuhOf23Q9Ifjh" crossorigin="anonymous">
        <link href="css/style.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

        <style>
            .banner-background {
                clip-path: polygon(30% 0%, 70% 0%, 100% 0, 100% 87%, 61% 100%, 30% 86%, 0 100%, 0 0);
            }
            .full-height-center {
                height: 100vh; /* Full screen height */
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
                text-align: center;
            }
            .error-img {
                max-width: 350px; /* Enlarged image size */
                width: 100%;
                height: auto;
            }
            
        </style>
    </head>
    <body>
        <div class="container full-height-center">
            <img src="image/error.png" class="img-fluid error-img mb-4"/>
            <h3 class="display-3">Sorry ! Something Went Wrong...</h3>
            <a href="index.jsp" class="btn primary-background btn-home text-white mt-3">Home</a>
        </div>
    </body>
</html>
