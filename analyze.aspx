 <%@ Page Language="C#" AutoEventWireup="true" %>

<!DOCTYPE html>12
<html>
<head>
<title>User Registration</title>

<style>

body{
font-family:Arial;
background:#e6e6e6;
display:flex;
justify-content:center;
align-items:center;
height:100vh;
margin:0;
}

.container{
background:white;
padding:30px;
width:400px;
border-radius:10px;
box-shadow:0 0 10px rgba(0,0,0,0.2);
}

h2{
text-align:center;
margin-bottom:20px;
}

label{
font-weight:bold;
}

input[type=text],
input[type=password],
select{
width:100%;
padding:8px;
margin-top:5px;
margin-bottom:15px;
border:1px solid #ccc;
border-radius:4px;
}

.gender{
margin-bottom:15px;
}

.buttons{
display:flex;
justify-content:space-between;
}

button{
width:45%;
padding:10px;
border:none;
border-radius:5px;
background:#444;
color:white;
font-size:16px;
cursor:pointer;
}

button:hover{
background:black;
}

</style>
</head>

<body>

<div class="container">

<h2>User Registration</h2>

<form>

<label>Full Name</label>
<input type="text" placeholder="Enter your name">

<label>Gender</label>
<div class="gender">
<input type="radio" name="gender"> Male
<input type="radio" name="gender"> Female
</div>

<label>Username</label>
<input type="text">

<label>Password</label>
<input type="password">

<label>Nationality</label>
<select>
<option>Indian</option>
<option>American</option>
<option>Canadian</option>
<option>Australian</option>
</select>

<div class="buttons">
<button type="submit">Register</button>
<button type="reset">Reset</button>
</div>

</form>

</div>

</body>
</html>
