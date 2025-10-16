<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Login</title>
    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen flex items-center justify-center">

<div class="w-full max-w-md mx-auto px-4">
    <div class="bg-white rounded-lg shadow-md p-8">
        <h3 class="text-2xl font-bold text-center mb-6 text-gray-800">Sign in</h3>

        <!-- show error message set by servlet: request.setAttribute("error", "...") -->
        <%--        <c:if test="${not empty error}">--%>
        <%--            <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4" role="alert">${error}</div>--%>
        <%--        </c:if>--%>

        <form method="get" action="${pageContext.request.contextPath}/login">
            <div class="mb-4">
                <label for="username" class="block text-gray-700 text-sm font-medium mb-2">Username or Email</label>
                <input type="text"
                       class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                       id="username"
                       name="username"
                       required
                       autofocus>
            </div>

            <div class="mb-4">
                <label for="email" class="block text-gray-700 text-sm font-medium mb-2">Email</label>
                <input type="email"
                       class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                       id="email"
                       name="email"
                       required>
            </div>

            <div class="mb-4">
                <label for="password" class="block text-gray-700 text-sm font-medium mb-2">Password</label>
                <input type="password"
                       class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                       id="password"
                       name="password"
                       required>
                <p class="mt-1 text-xs text-gray-500">Hint: Use 123456789 to login successfully</p>
            </div>

            <div class="mb-6 flex items-center">
                <input type="checkbox"
                       class="w-4 h-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500"
                       id="remember"
                       name="remember">
                <label class="ml-2 text-sm text-gray-700" for="remember">Remember me</label>
            </div>

            <div class="mb-6">
                <button type="submit"
                        class="w-full bg-blue-600 hover:bg-blue-700 text-white font-medium py-2 px-4 rounded-md transition duration-200 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2">
                    Login
                </button>
            </div>
        </form>

        <hr class="my-6 border-gray-300">
        <div class="text-center text-sm text-gray-600">
            <a href="${pageContext.request.contextPath}/register"
               class="text-blue-600 hover:text-blue-800 hover:underline">Create an account</a>
            <span class="mx-2">·</span>
            <a href="${pageContext.request.contextPath}/forgot"
               class="text-blue-600 hover:text-blue-800 hover:underline">Forgot password?</a>
        </div>
    </div>
</div>

</body>
</html>