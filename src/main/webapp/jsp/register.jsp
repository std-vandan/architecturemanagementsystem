<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Register - AMS</title>

<script src="https://cdn.tailwindcss.com"></script>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

<style>
body { font-family: 'Poppins', sans-serif; }

@keyframes zoomIn {
    from { opacity: 0; transform: scale(0.9); }
    to { opacity: 1; transform: scale(1); }
}

.error-text{
    color: red;
    font-size: 13px;
    margin-top: 4px;
    display: none;
}
</style>

<script>
function showError(input, id){
    input.classList.add("border-red-500");
    document.getElementById(id).style.display = "block";
}

function clearError(input, id){
    input.classList.remove("border-red-500");
    document.getElementById(id).style.display = "none";
}

function validateRegister(){

    let name = document.getElementById("name");
    let email = document.getElementById("email");
    let password = document.getElementById("password");

    const nameRegex = /^[A-Za-z ]{3,}$/;
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    const strongPass = /^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@#$%^&*!]{6,}$/;

    let isValid = true;

    // NAME
    if(name.value.trim() === "" || !nameRegex.test(name.value)){
        showError(name, "nameError");
        isValid = false;
    } else {
        clearError(name, "nameError");
    }

    // EMAIL
    if(email.value.trim() === "" || !emailRegex.test(email.value)){
        showError(email, "emailError");
        isValid = false;
    } else {
        clearError(email, "emailError");
    }

    // PASSWORD
    if(password.value.trim() === "" || !strongPass.test(password.value)){
        showError(password, "passError");
        isValid = false;
    } else {
        clearError(password, "passError");
    }

    return isValid;
}

// 🔥 LIVE VALIDATION
function liveValidate(type){

    const name = document.getElementById("name");
    const email = document.getElementById("email");
    const password = document.getElementById("password");

    const nameRegex = /^[A-Za-z ]{3,}$/;
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    const strongPass = /^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@#$%^&*!]{6,}$/;

    if(type === "name" && nameRegex.test(name.value)){
        clearError(name, "nameError");
    }

    if(type === "email" && emailRegex.test(email.value)){
        clearError(email, "emailError");
    }

    if(type === "password" && strongPass.test(password.value)){
        clearError(password, "passError");
    }
}
</script>
</head>

<body class="min-h-screen flex items-center justify-center bg-gradient-to-br from-black via-gray-900 to-blue-800">

<div class="bg-white shadow-2xl rounded-2xl p-10 w-96 animate-[zoomIn_0.6s_ease]">

<h2 class="text-3xl font-bold text-center text-blue-600 mb-8">
Create Account
</h2>

<form name="registerForm"
action="<%= request.getContextPath() %>/Register"
method="post"
class="space-y-6"
onsubmit="return validateRegister()">

<!-- NAME -->
<div>
<label class="block text-sm font-semibold text-gray-700 mb-1">Full Name</label>

<input type="text"
id="name"
name="name"
oninput="liveValidate('name')"
class="w-full p-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">

<p id="nameError" class="error-text">
Name must be at least 3 letters (only alphabets)
</p>
</div>

<!-- EMAIL -->
<div>
<label class="block text-sm font-semibold text-gray-700 mb-1">Email</label>

<input type="email"
id="email"
name="email"
oninput="liveValidate('email')"
class="w-full p-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">

<p id="emailError" class="error-text">
Enter valid email address
</p>
</div>

<!-- PASSWORD -->
<div>
<label class="block text-sm font-semibold text-gray-700 mb-1">Password</label>

<input type="password"
id="password"
name="password"
oninput="liveValidate('password')"
class="w-full p-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">

<p id="passError" class="error-text">
Password must be at least 6 characters with letters & numbers
</p>
</div>

<!-- BUTTON -->
<button type="submit"
class="w-full bg-blue-600 hover:bg-blue-700 text-white p-3 rounded-lg font-semibold shadow-md hover:shadow-lg">

Register

</button>

</form>

<p class="text-center text-sm text-gray-600 mt-6">
<a href="login.jsp" class="text-blue-600 hover:underline">
Back to Login
</a>
</p>

</div>

</body>
</html>