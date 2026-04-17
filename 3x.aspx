 <!DOCTYPE html>
<html>
<head>
<title>Furniture Store Login</title>

<style>

body{
font-family:Arial;
background:#f2f2f2;
height:100vh;
display:flex;
justify-content:center;
align-items:center;
margin:0;
}

.login-box{
width:320px;
background:white;
padding:25px;
border-radius:8px;
box-shadow:0 0 10px gray;
text-align:center;
}

input{
width:100%;
padding:10px;
margin:10px 0;
border:1px solid #ccc;
}

button{
width:100%;
padding:10px;
background:#5a67d8;
color:white;
border:none;
cursor:pointer;
}

button:hover{
background:#434190;
}

#msg{
margin-top:10px;
color:green;
}

</style>

<script>

function login(){

var email=document.getElementById("email").value;
var pass=document.getElementById("pass").value;

if(email!="" && pass!="")
{
document.getElementById("msg").innerHTML="Login Successful";
}
else
{
document.getElementById("msg").innerHTML="Please enter Email and Password";
}

}

</script>

</head>

<body>

<div class="login-box">

<h2>Furniture Store</h2>

<input type="email" id="email" placeholder="Enter Email">

<input type="password" id="pass" placeholder="Enter Password">

<button onclick="login()">Login</button>

<p id="msg"></p>

</div>

</body>
</html>
