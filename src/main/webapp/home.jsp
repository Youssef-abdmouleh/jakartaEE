<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Retrieve user data from session
    String username = (String) session.getAttribute("username");
    String email = (String) session.getAttribute("email");

    // Redirect to login if not authenticated
    if (username == null || username.isEmpty()) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - Dashboard</title>
    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="bg-gray-50">

<!-- Navigation Bar -->
<nav class="bg-white shadow-lg">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center h-16">
            <div class="flex items-center">
                <h1 class="text-2xl font-bold text-blue-600">
                    <i class="fas fa-cube mr-2"></i>Dashboard
                </h1>
            </div>

            <div class="flex items-center space-x-4">
                <span class="text-gray-700 text-sm">Welcome, <strong><%= username %></strong></span>
                <div class="relative group">
                    <button class="flex items-center space-x-2 bg-gray-100 hover:bg-gray-200 rounded-full px-4 py-2 transition duration-200">
                        <div class="w-8 h-8 bg-blue-600 rounded-full flex items-center justify-center text-white font-semibold">
                            <%= username.substring(0, 1).toUpperCase() %>
                        </div>
                        <i class="fas fa-chevron-down text-sm text-gray-600"></i>
                    </button>

                    <!-- Dropdown Menu -->
                    <div class="absolute right-0 mt-2 w-48 bg-white rounded-md shadow-lg py-1 hidden group-hover:block z-10">
                        <a href="#" class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-100">
                            <i class="fas fa-user mr-2"></i>Profile
                        </a>
                        <a href="#" class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-100">
                            <i class="fas fa-cog mr-2"></i>Settings
                        </a>
                        <hr class="my-1">
                        <a href="${pageContext.request.contextPath}/logout"
                           class="block px-4 py-2 text-sm text-red-600 hover:bg-gray-100">
                            <i class="fas fa-sign-out-alt mr-2"></i>Logout
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</nav>

<!-- Main Content -->
<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">

    <!-- Welcome Section -->
    <div class="bg-gradient-to-r from-blue-600 to-blue-800 rounded-lg shadow-lg p-8 mb-8 text-white">
        <h2 class="text-3xl font-bold mb-2">Welcome back, <%= username %>!</h2>
        <p class="text-blue-100">
            <i class="fas fa-envelope mr-2"></i><%= email != null ? email : "No email provided" %>
        </p>
        <p class="mt-4 text-blue-100">Here's what's happening with your account today.</p>
    </div>

    <!-- Statistics Cards -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
        <!-- Card 1 -->
        <div class="bg-white rounded-lg shadow-md p-6 hover:shadow-lg transition duration-200">
            <div class="flex items-center justify-between">
                <div>
                    <p class="text-gray-500 text-sm font-medium">Total Projects</p>
                    <p class="text-3xl font-bold text-gray-800 mt-2">12</p>
                </div>
                <div class="bg-blue-100 rounded-full p-3">
                    <i class="fas fa-folder text-blue-600 text-2xl"></i>
                </div>
            </div>
            <div class="mt-4">
                    <span class="text-green-600 text-sm font-medium">
                        <i class="fas fa-arrow-up"></i> 12% from last month
                    </span>
            </div>
        </div>

        <!-- Card 2 -->
        <div class="bg-white rounded-lg shadow-md p-6 hover:shadow-lg transition duration-200">
            <div class="flex items-center justify-between">
                <div>
                    <p class="text-gray-500 text-sm font-medium">Active Tasks</p>
                    <p class="text-3xl font-bold text-gray-800 mt-2">24</p>
                </div>
                <div class="bg-green-100 rounded-full p-3">
                    <i class="fas fa-tasks text-green-600 text-2xl"></i>
                </div>
            </div>
            <div class="mt-4">
                    <span class="text-green-600 text-sm font-medium">
                        <i class="fas fa-arrow-up"></i> 8% from last week
                    </span>
            </div>
        </div>

        <!-- Card 3 -->
        <div class="bg-white rounded-lg shadow-md p-6 hover:shadow-lg transition duration-200">
            <div class="flex items-center justify-between">
                <div>
                    <p class="text-gray-500 text-sm font-medium">Completed</p>
                    <p class="text-3xl font-bold text-gray-800 mt-2">48</p>
                </div>
                <div class="bg-purple-100 rounded-full p-3">
                    <i class="fas fa-check-circle text-purple-600 text-2xl"></i>
                </div>
            </div>
            <div class="mt-4">
                    <span class="text-green-600 text-sm font-medium">
                        <i class="fas fa-arrow-up"></i> 23% from last month
                    </span>
            </div>
        </div>

        <!-- Card 4 -->
        <div class="bg-white rounded-lg shadow-md p-6 hover:shadow-lg transition duration-200">
            <div class="flex items-center justify-between">
                <div>
                    <p class="text-gray-500 text-sm font-medium">Total Hours</p>
                    <p class="text-3xl font-bold text-gray-800 mt-2">156</p>
                </div>
                <div class="bg-yellow-100 rounded-full p-3">
                    <i class="fas fa-clock text-yellow-600 text-2xl"></i>
                </div>
            </div>
            <div class="mt-4">
                    <span class="text-red-600 text-sm font-medium">
                        <i class="fas fa-arrow-down"></i> 3% from last month
                    </span>
            </div>
        </div>
    </div>

    <!-- Two Column Layout -->
    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

        <!-- Recent Activity -->
        <div class="lg:col-span-2 bg-white rounded-lg shadow-md p-6">
            <div class="flex items-center justify-between mb-6">
                <h3 class="text-xl font-bold text-gray-800">Recent Activity</h3>
                <a href="#" class="text-blue-600 hover:text-blue-800 text-sm font-medium">View All</a>
            </div>

            <div class="space-y-4">
                <!-- Activity Item 1 -->
                <div class="flex items-start space-x-4 p-4 hover:bg-gray-50 rounded-lg transition duration-200">
                    <div class="bg-blue-100 rounded-full p-2 mt-1">
                        <i class="fas fa-file-alt text-blue-600"></i>
                    </div>
                    <div class="flex-1">
                        <p class="text-gray-800 font-medium">New project created</p>
                        <p class="text-gray-500 text-sm">Website Redesign project has been initialized</p>
                        <p class="text-gray-400 text-xs mt-1">2 hours ago</p>
                    </div>
                </div>

                <!-- Activity Item 2 -->
                <div class="flex items-start space-x-4 p-4 hover:bg-gray-50 rounded-lg transition duration-200">
                    <div class="bg-green-100 rounded-full p-2 mt-1">
                        <i class="fas fa-check text-green-600"></i>
                    </div>
                    <div class="flex-1">
                        <p class="text-gray-800 font-medium">Task completed</p>
                        <p class="text-gray-500 text-sm">Design mockups approved by client</p>
                        <p class="text-gray-400 text-xs mt-1">5 hours ago</p>
                    </div>
                </div>

                <!-- Activity Item 3 -->
                <div class="flex items-start space-x-4 p-4 hover:bg-gray-50 rounded-lg transition duration-200">
                    <div class="bg-purple-100 rounded-full p-2 mt-1">
                        <i class="fas fa-users text-purple-600"></i>
                    </div>
                    <div class="flex-1">
                        <p class="text-gray-800 font-medium">Team member added</p>
                        <p class="text-gray-500 text-sm">John Doe joined the development team</p>
                        <p class="text-gray-400 text-xs mt-1">1 day ago</p>
                    </div>
                </div>

                <!-- Activity Item 4 -->
                <div class="flex items-start space-x-4 p-4 hover:bg-gray-50 rounded-lg transition duration-200">
                    <div class="bg-yellow-100 rounded-full p-2 mt-1">
                        <i class="fas fa-exclamation-triangle text-yellow-600"></i>
                    </div>
                    <div class="flex-1">
                        <p class="text-gray-800 font-medium">Deadline approaching</p>
                        <p class="text-gray-500 text-sm">Mobile app release scheduled for next week</p>
                        <p class="text-gray-400 text-xs mt-1">2 days ago</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- User Profile Card -->
        <div class="lg:col-span-1 space-y-6">
            <!-- Profile Summary -->
            <div class="bg-white rounded-lg shadow-md p-6">
                <h3 class="text-xl font-bold text-gray-800 mb-4">Profile Summary</h3>
                <div class="flex flex-col items-center">
                    <div class="w-24 h-24 bg-gradient-to-br from-blue-600 to-blue-800 rounded-full flex items-center justify-center text-white text-4xl font-bold mb-4 shadow-lg">
                        <%= username.substring(0, 1).toUpperCase() %>
                    </div>
                    <h4 class="text-lg font-bold text-gray-800"><%= username %>
                    </h4>
                    <p class="text-gray-500 text-sm mb-4"><%= email != null ? email : "No email provided" %>
                    </p>

                    <div class="w-full space-y-3 mt-4">
                        <div class="flex justify-between items-center">
                            <span class="text-gray-600 text-sm">Member since</span>
                            <span class="text-gray-800 font-medium text-sm">Oct 2025</span>
                        </div>
                        <div class="flex justify-between items-center">
                            <span class="text-gray-600 text-sm">Account Status</span>
                            <span class="bg-green-100 text-green-800 px-2 py-1 rounded-full text-xs font-medium">Active</span>
                        </div>
                        <div class="flex justify-between items-center">
                            <span class="text-gray-600 text-sm">Role</span>
                            <span class="text-gray-800 font-medium text-sm">User</span>
                        </div>
                    </div>

                    <button class="mt-6 w-full bg-blue-600 hover:bg-blue-700 text-white font-medium py-2 px-4 rounded-md transition duration-200">
                        <i class="fas fa-edit mr-2"></i>Edit Profile
                    </button>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="bg-white rounded-lg shadow-md p-6">
                <h3 class="text-xl font-bold text-gray-800 mb-4">Quick Actions</h3>
                <div class="space-y-2">
                    <button class="w-full text-left px-4 py-3 bg-gray-50 hover:bg-gray-100 rounded-lg transition duration-200 flex items-center">
                        <i class="fas fa-plus-circle text-blue-600 mr-3"></i>
                        <span class="text-gray-700 font-medium">New Project</span>
                    </button>
                    <button class="w-full text-left px-4 py-3 bg-gray-50 hover:bg-gray-100 rounded-lg transition duration-200 flex items-center">
                        <i class="fas fa-users text-green-600 mr-3"></i>
                        <span class="text-gray-700 font-medium">Invite Team</span>
                    </button>
                    <button class="w-full text-left px-4 py-3 bg-gray-50 hover:bg-gray-100 rounded-lg transition duration-200 flex items-center">
                        <i class="fas fa-chart-bar text-purple-600 mr-3"></i>
                        <span class="text-gray-700 font-medium">View Reports</span>
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Footer -->
<footer class="bg-white border-t border-gray-200 mt-12">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
        <div class="flex flex-col md:flex-row justify-between items-center">
            <p class="text-gray-600 text-sm">© 2025 Dashboard. All rights reserved.</p>
            <div class="flex space-x-6 mt-4 md:mt-0">
                <a href="#" class="text-gray-600 hover:text-blue-600 text-sm">Privacy Policy</a>
                <a href="#" class="text-gray-600 hover:text-blue-600 text-sm">Terms of Service</a>
                <a href="#" class="text-gray-600 hover:text-blue-600 text-sm">Contact</a>
            </div>
        </div>
    </div>
</footer>

</body>
</html>
