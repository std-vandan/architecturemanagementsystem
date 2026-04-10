<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Reset Password - AMS</title>

<script src="https://cdn.tailwindcss.com"></script>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

<style>
body { font-family: 'Poppins', sans-serif; }

@keyframes slideUp {
from { opacity: 0; transform: translateY(25px); }
to { opacity: 1; transform: translateY(0); }
}

.error-text{
    color: red;
    font-size: 13px;
    margin-top: 4px;
    display: none;
}
</style>

<script>
function showError(input, messageId){
    input.classList.add("border-red-500");
    document.getElementById(messageId).style.display = "block";
}

function clearError(input, messageId){
    input.classList.remove("border-red-500");
    document.getElementById(messageId).style.display = "none";
}

function validateReset() {

    let email = document.forms["resetForm"]["email"];
    let newPass = document.forms["resetForm"]["newPassword"];
    let confirmPass = document.forms["resetForm"]["confirmPassword"];

    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    const strongPass = /^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@#$%^&*!]{6,}$/;

    let isValid = true;

    // EMAIL
    if (email.value.trim() === "" || !emailRegex.test(email.value)) {
        showError(email, "emailError");
        isValid = false;
    } else {
        clearError(email, "emailError");
    }

    // PASSWORD
    if (!strongPass.test(newPass.value)) {
        showError(newPass, "passError");
        isValid = false;
    } else {
        clearError(newPass, "passError");
    }

    // CONFIRM PASSWORD
    if (confirmPass.value === "" || newPass.value !== confirmPass.value) {
        showError(confirmPass, "confirmError");
        isValid = false;
    } else {
        clearError(confirmPass, "confirmError");
    }

    return isValid;
}

// 🔥 REAL-TIME VALIDATION
function liveValidate(input, type){
    if(type === "email"){
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if(email.value && emailRegex.test(email.value)){
            clearError(email, "emailError");
        }
    }

    if(type === "password"){
        const strongPass = /^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@#$%^&*!]{6,}$/;
        if(newPassword.value && strongPass.test(newPassword.value)){
            clearError(newPassword, "passError");
        }
    }

    if(type === "confirm"){
        if(confirmPassword.value === newPassword.value){
            clearError(confirmPassword, "confirmError");
        }
    }
}
</script>
</head>

<body class="min-h-screen flex items-center justify-center bg-gradient-to-br from-black via-gray-900 to-blue-700">

<div class="bg-white shadow-2xl rounded-2xl p-10 w-96 animate-[slideUp_0.7s_ease]">

<h2 class="text-3xl font-bold text-center text-blue-600 mb-8">
Reset Password
</h2>

<form name="resetForm" action="<%=request.getContextPath()%>/updatePassword" method="post" class="space-y-6" onsubmit="return validateReset()">

<!-- Email -->
<div>
<label class="block text-sm font-semibold text-gray-700 mb-1">Registered Email</label>

<input type="email"
name="email"
id="email"
oninput="liveValidate(this,'email')"
class="w-full p-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">

<p id="emailError" class="error-text">
Enter valid email address
</p>
</div>

<!-- Password -->
<div>
<label class="block text-sm font-semibold text-gray-700 mb-1">New Password</label>

<input type="password"
name="newPassword"
id="newPassword"
oninput="liveValidate(this,'password')"
class="w-full p-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">

<p id="passError" class="error-text">
Password must be at least 6 characters with letters & numbers
</p>
</div>

<!-- Confirm -->
<div>
<label class="block text-sm font-semibold text-gray-700 mb-1">Re-enter Password</label>

<input type="password"
name="confirmPassword"
id="confirmPassword"
oninput="liveValidate(this,'confirm')"
class="w-full p-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">

<p id="confirmError" class="error-text">
Passwords do not match
</p>
</div>

<!-- Button -->
<button type="submit"
class="w-full bg-blue-600 hover:bg-blue-700 text-white p-3 rounded-lg font-semibold shadow-md hover:shadow-lg transition">

Update Password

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