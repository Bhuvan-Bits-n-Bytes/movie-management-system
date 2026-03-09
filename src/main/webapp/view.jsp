<%@page import="entity.Movie"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Movies</title>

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
    width:90%;
    margin:auto;
    margin-top:40px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 8px 20px rgba(0,0,0,0.3);
}

h1{
    text-align:center;
}

.searchBox{
    margin-bottom:20px;
    text-align:center;
}

.searchBox input{
    width:300px;
    padding:10px;
    border-radius:6px;
    border:1px solid #ccc;
}

table{
    width:100%;
    border-collapse:collapse;
}

th{
    background:#4CAF50;
    color:white;
    padding:12px;
}

td{
    padding:10px;
    text-align:center;
}

tr:nth-child(even){
    background:#f2f2f2;
}

tr:hover{
    background:#ddd;
}

img{
    border-radius:6px;
}

.btn{
    padding:6px 12px;
    border:none;
    border-radius:5px;
    cursor:pointer;
    color:white;
}

.editBtn{
    background:#2196F3;
}

.editBtn:hover{
    background:#0b79d0;
}

.deleteBtn{
    background:#f44336;
}

.deleteBtn:hover{
    background:#c62828;
}

.addBtn{
    background:#4CAF50;
    padding:10px 15px;
    border:none;
    border-radius:6px;
    color:white;
    cursor:pointer;
}

.addBtn:hover{
    background:#2e7d32;
}

</style>

<script>

function searchMovie(){
    let input=document.getElementById("search").value.toLowerCase();
    let rows=document.querySelectorAll("tbody tr");

    rows.forEach(row=>{
        let name=row.cells[0].innerText.toLowerCase();
        if(name.includes(input)){
            row.style.display="";
        }else{
            row.style.display="none";
        }
    });
}

function confirmDelete(){
    return confirm("Are you sure you want to delete this movie?");
}

</script>

</head>

<body>

<div class="container">

<h1>🎬 Movie List</h1>

<div class="searchBox">
<input type="text" id="search" onkeyup="searchMovie()" placeholder="Search movie...">
</div>

<div style="text-align:right; margin-bottom:10px;">
<a href="add"><button class="addBtn">+ Add Movie</button></a>
</div>

<table>

<thead>
<tr>
<th>Name</th>
<th>Poster</th>
<th>Rating</th>
<th>Genre</th>
<th>Action</th>
</tr>
</thead>

<tbody>

<%
List<Movie> movies = (List) request.getAttribute("movies");
for (Movie movie : movies) {
%>

<tr>

<td><%=movie.getName()%></td>

<td>
<img height="100px" width="80px" src="<%=movie.getImageLink()%>">
</td>

<td><%=movie.getRatings()%></td>

<td><%=movie.getGenre()%></td>

<td>

<a href="edit?id=<%=movie.getId()%>">
<button class="btn editBtn">Edit</button>
</a>

<a href="delete?id=<%=movie.getId()%>" onclick="return confirmDelete()">
<button class="btn deleteBtn">Delete</button>
</a>

</td>

</tr>

<% } %>

</tbody>

</table>

</div>

</body>
</html>