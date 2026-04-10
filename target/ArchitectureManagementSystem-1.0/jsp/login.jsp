<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Login - AMS</title>

<script src="https://cdn.tailwindcss.com"></script>

<style>
@keyframes gradientMove {
    0%,100% { background-position: left; }
    50% { background-position: right; }
}

.error-text{
    color:#ff4d4d;
    font-size:13px;
    margin-top:4px;
    display:none;
}
</style>

<script>

function showError(input,id){
    input.classList.add("border-red-500");
    document.getElementById(id).style.display="block";
}

function clearError(input,id){
    input.classList.remove("border-red-500");
    document.getElementById(id).style.display="none";
}

function validateLogin(){

    let email = document.getElementById("email");
    let password = document.getElementById("password");

    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    let valid = true;

    // EMAIL
    if(email.value.trim()==="" || !emailRegex.test(email.value)){
        showError(email,"emailError");
        valid=false;
    }else{
        clearError(email,"emailError");
    }

    // PASSWORD
    if(password.value.trim()==="" || password.value.length < 6){
        showError(password,"passError");
        valid=false;
    }else{
        clearError(password,"passError");
    }

    return valid;
}

// 🔥 LIVE VALIDATION
function liveValidate(type){

    const email = document.getElementById("email");
    const password = document.getElementById("password");

    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if(type==="email" && emailRegex.test(email.value)){
        clearError(email,"emailError");
    }

    if(type==="password" && password.value.length >= 6){
        clearError(password,"passError");
    }
}

</script>

</head>

<body class="min-h-screen flex items-center justify-center bg-gradient-to-r from-indigo-600 via-purple-600 to-pink-600 bg-[length:200%_200%] animate-[gradientMove_6s_ease_infinite]">

<div class="bg-white/20 backdrop-blur-lg shadow-2xl rounded-2xl p-10 w-96 transition hover:scale-105 duration-300">

<h2 class="text-3xl font-bold text-white text-center mb-8 tracking-wide">
AMS Login
</h2>

<form action="<%=request.getContextPath()%>/login"
method="post"
onsubmit="return validateLogin()"
class="space-y-6">

<!-- EMAIL -->
<div>
<div class="relative">
<input type="email"
id="email"
name="email"
oninput="liveValidate('email')"
class="peer w-full p-3 bg-white/70 rounded-lg outline-none border placeholder-transparent">

<label class="absolute left-3 -top-2 text-sm text-white bg-indigo-600 px-1 transition-all
peer-placeholder-shown:top-3 peer-placeholder-shown:text-gray-500 peer-placeholder-shown:bg-transparent
peer-focus:-top-2 peer-focus:text-white peer-focus:bg-indigo-600">
Email Address
</label>
</div>

<p id="emailError" class="error-text">
Enter valid email address
</p>
</div>

<!-- PASSWORD -->
<div>
<div class="relative">
<input type="password"
id="password"
name="password"
oninput="liveValidate('password')"
class="peer w-full p-3 bg-white/70 rounded-lg outline-none border placeholder-transparent">

<label class="absolute left-3 -top-2 text-sm text-white bg-indigo-600 px-1 transition-all
peer-placeholder-shown:top-3 peer-placeholder-shown:text-gray-500 peer-placeholder-shown:bg-transparent
peer-focus:-top-2 peer-focus:text-white peer-focus:bg-indigo-600">
Password
</label>
</div>

<p id="passError" class="error-text">
Password must be at least 6 characters
</p>
</div>

<button type="submit"
class="w-full bg-indigo-600 hover:bg-indigo-700 text-white p-3 rounded-lg font-semibold shadow-lg hover:shadow-xl">
Login
</button>

</form>

<p class="text-center text-white mt-6 text-sm">
<a href="<%=request.getContextPath()%>/jsp/register.jsp" class="hover:underline">
Create Account
</a> |
<a href="<%=request.getContextPath()%>/jsp/forgot.jsp" class="hover:underline">
Forgot Password
</a>
</p>

</div>

</body>
</html>