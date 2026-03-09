<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Movie Management System</title>

<style>

body{
    margin:0;
    font-family: Arial, Helvetica, sans-serif;
    background-image: url("https://c4.wallpaperflare.com/wallpaper/862/449/162/jack-reacher-star-wars-interstellar-movie-john-wick-wallpaper-preview.jpg");
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.container{
    background:white;
    padding:25px;
    width:350px;
    border-radius:12px;
    text-align:center;
    box-shadow:0 10px 25px rgba(0,0,0,0.3);
}

h1{
    margin-bottom:10px;
}

.message{
    color:green;
    font-weight:bold;
    margin-bottom:20px;
}

.btn{
    width:200px;
    padding:12px;
    margin:10px;
    border:none;
    border-radius:8px;
    background:#4CAF50;
    color:white;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

.btn:hover{
    background:#2e7d32;
    transform:scale(1.05);
}

.manage{
    background:#2196F3;
}

.manage:hover{
    background:#0b79d0;
}

</style>

<script>

function showLoading(button){
    button.innerHTML="Loading...";
}

</script>

</head>

<body>

<div class="container">

<h1>🎬 Movie Management</h1>

<h3 class="message">${message}</h3>

<a href="add">
<button class="btn" onclick="showLoading(this)">Add Movie</button>
</a>

<br>

<a href="manage">
<button class="btn manage" onclick="showLoading(this)">Manage Movies</button>
</a>

</div>

</body>
</html>	