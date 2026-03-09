<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Movie</title>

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
    padding:35px;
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
    border-color:#2196F3;
}

.btn{
    width:100%;
    padding:12px;
    margin-top:20px;
    border:none;
    border-radius:8px;
    background:#2196F3;
    color:white;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

.btn:hover{
    background:#0b79d0;
    transform:scale(1.03);
}

.backBtn{
    width:100%;
    padding:10px;
    margin-top:10px;
    border:none;
    border-radius:8px;
    background:#4CAF50;
    color:white;
    font-size:15px;
    cursor:pointer;
}

.backBtn:hover{
    background:#2e7d32;
}

</style>

<script>

function validateEdit(){

    let name=document.forms["editForm"]["name"].value;
    let rating=document.forms["editForm"]["ratings"].value;

    if(name==""){
        alert("Movie name cannot be empty");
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

<h1>🎬 Edit Movie</h1>

<form name="editForm" action="update" method="post" onsubmit="return validateEdit()">

<input type="hidden" name="id" value="${movie.id}">

<label>Movie Name</label>
<input type="text" name="name" value="${movie.name}">

<label>Image Link</label>
<input type="text" name="imageLink" value="${movie.imageLink}">

<label>Rating</label>
<input type="text" name="ratings" value="${movie.ratings}">

<label>Genre</label>
<input type="text" name="genre" value="${movie.genre}">

<button type="submit" class="btn">Update Movie</button>

</form>

<a href="manage">
<button class="backBtn">Back to Manage</button>
</a>

</div>

</body>
</html>