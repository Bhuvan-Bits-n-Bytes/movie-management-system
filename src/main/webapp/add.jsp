<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Movie</title>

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
    padding:40px;
    width:400px;
    border-radius:12px;
    box-shadow:0 10px 25px rgba(0,0,0,0.3);
}

h1{
    text-align:center;
    margin-bottom:20px;
}

label{
    display:block;
    margin-top:10px;
    font-weight:bold;
}

input{
    width:100%;
    padding:10px;
    margin-top:5px;
    border-radius:6px;
    border:1px solid #ccc;
    font-size:14px;
}

input:focus{
    outline:none;
    border-color:#4CAF50;
}

.btn{
    width:100%;
    padding:12px;
    margin-top:20px;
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
    transform:scale(1.03);
}

.backBtn{
    width:100%;
    padding:10px;
    margin-top:10px;
    border:none;
    border-radius:8px;
    background:#2196F3;
    color:white;
    font-size:15px;
    cursor:pointer;
}

.backBtn:hover{
    background:#0b79d0;
}

</style>

<script>

function validateForm(){

    let name=document.forms["movieForm"]["name"].value;
    let rating=document.forms["movieForm"]["ratings"].value;

    if(name==""){
        alert("Movie name is required");
        return false;
    }

    if(rating=="" || isNaN(rating)){
        alert("Rating must be a number");
        return false;
    }

    return true;
}

</script>

</head>

<body>

<div class="container">

<h1>🎬 Add Movie</h1>

<form name="movieForm" action="add" method="post" onsubmit="return validateForm()">

<label>Movie Name</label>
<input type="text" name="name" placeholder="Enter movie name">

<label>Image Link</label>
<input type="text" name="imageLink" placeholder="Paste movie poster URL">

<label>Rating</label>
<input type="text" name="ratings" placeholder="Enter rating (e.g. 8.5)">

<label>Genre</label>
<input type="text" name="genre" placeholder="Action / Comedy / Drama">

<button type="submit" class="btn">Add Movie</button>

</form>

<a href="main.jsp">
<button class="backBtn">Back</button>
</a>

</div>

</body>
</html>