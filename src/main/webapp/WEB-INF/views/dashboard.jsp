<%@ include file="fragments/header.jsp" %>
<%@ include file="fragments/sidebar.jsp" %>

<body class="bg-gray-100">
    <div class="ml-64 p-8 min-h-screen">
        <div class="mb-8">
            <h1 class="text-3xl font-bold text-gray-800 mb-2">
                <i class="fas fa-tachometer-alt mr-3 text-blue-600"></i>Command Dashboard
            </h1>
            <p class="text-gray-600">Military Operations Control Center</p>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <!-- Exercise Config Card -->
            <a href="/exercise" class="card-hover">
                <div class="bg-gradient-to-br from-green-500 to-green-700 text-white p-6 rounded-lg shadow-lg">
                    <div class="flex items-center justify-between mb-4">
                        <i class="fas fa-dumbbell text-3xl"></i>
                        <span class="bg-white/20 px-3 py-1 rounded-full text-sm">Config</span>
                    </div>
                    <h3 class="text-xl font-semibold mb-2">Exercise Config</h3>
                    <p class="text-green-100 text-sm">Manage training exercises and scenarios</p>
                    <div class="mt-4 flex items-center text-sm">
                        <i class="fas fa-arrow-right mr-2"></i>
                        <span>Configure Now</span>
                    </div>
                </div>
            </a>

            <!-- Player Config Card -->
            <a href="/player" class="card-hover">
                <div class="bg-gradient-to-br from-blue-500 to-blue-700 text-white p-6 rounded-lg shadow-lg">
                    <div class="flex items-center justify-between mb-4">
                        <i class="fas fa-user-shield text-3xl"></i>
                        <span class="bg-white/20 px-3 py-1 rounded-full text-sm">Config</span>
                    </div>
                    <h3 class="text-xl font-semibold mb-2">Player Config</h3>
                    <p class="text-blue-100 text-sm">Set up soldier profiles and attributes</p>
                    <div class="mt-4 flex items-center text-sm">
                        <i class="fas fa-arrow-right mr-2"></i>
                        <span>Configure Now</span>
                    </div>
                </div>
            </a>

            <!-- Game Config Card -->
            <a href="/game" class="card-hover">
                <div class="bg-gradient-to-br from-purple-500 to-purple-700 text-white p-6 rounded-lg shadow-lg">
                    <div class="flex items-center justify-between mb-4">
                        <i class="fas fa-gamepad text-3xl"></i>
                        <span class="bg-white/20 px-3 py-1 rounded-full text-sm">Config</span>
                    </div>
                    <h3 class="text-xl font-semibold mb-2">Game Config</h3>
                    <p class="text-purple-100 text-sm">Configure simulation parameters and rules</p>
                    <div class="mt-4 flex items-center text-sm">
                        <i class="fas fa-arrow-right mr-2"></i>
                        <span>Configure Now</span>
                    </div>
                </div>
            </a>

            <!-- Player Group Config Card -->
            <a href="/group" class="card-hover">
                <div class="bg-gradient-to-br from-yellow-500 to-yellow-600 text-white p-6 rounded-lg shadow-lg">
                    <div class="flex items-center justify-between mb-4">
                        <i class="fas fa-users-gear text-3xl"></i>
                        <span class="bg-white/20 px-3 py-1 rounded-full text-sm">Config</span>
                    </div>
                    <h3 class="text-xl font-semibold mb-2">Player Group Config</h3>
                    <p class="text-yellow-100 text-sm">Organize teams and squad formations</p>
                    <div class="mt-4 flex items-center text-sm">
                        <i class="fas fa-arrow-right mr-2"></i>
                        <span>Configure Now</span>
                    </div>
                </div>
            </a>

            <!-- Login Management Card -->
            <a href="/loginMgmt" class="card-hover">
                <div class="bg-gradient-to-br from-orange-500 to-orange-700 text-white p-6 rounded-lg shadow-lg">
                    <div class="flex items-center justify-between mb-4">
                        <i class="fas fa-key text-3xl"></i>
                        <span class="bg-white/20 px-3 py-1 rounded-full text-sm">Mgmt</span>
                    </div>
                    <h3 class="text-xl font-semibold mb-2">Login Management</h3>
                    <p class="text-orange-100 text-sm">Control user access and permissions</p>
                    <div class="mt-4 flex items-center text-sm">
                        <i class="fas fa-arrow-right mr-2"></i>
                        <span>Manage Now</span>
                    </div>
                </div>
            </a>

            <!-- Status Review Card -->
            <a href="/status" class="card-hover">
                <div class="bg-gradient-to-br from-red-500 to-red-700 text-white p-6 rounded-lg shadow-lg">
                    <div class="flex items-center justify-between mb-4">
                        <i class="fas fa-chart-line text-3xl"></i>
                        <span class="bg-white/20 px-3 py-1 rounded-full text-sm">Review</span>
                    </div>
                    <h3 class="text-xl font-semibold mb-2">Status Review</h3>
                    <p class="text-red-100 text-sm">Monitor operations and system status</p>
                    <div class="mt-4 flex items-center text-sm">
                        <i class="fas fa-arrow-right mr-2"></i>
                        <span>Review Now</span>
                    </div>
                </div>
            </a>
        </div>

        <!-- Quick Stats Section -->
        <div class="mt-12 grid grid-cols-1 md:grid-cols-4 gap-4">
            <div class="bg-white p-4 rounded-lg shadow">
                <div class="flex items-center">
                    <i class="fas fa-users text-blue-500 text-2xl mr-3"></i>
                    <div>
                        <p class="text-sm text-gray-600">Active Users</p>
                        <p class="text-xl font-semibold">24</p>
                    </div>
                </div>
            </div>

            <div class="bg-white p-4 rounded-lg shadow">
                <div class="flex items-center">
                    <i class="fas fa-dumbbell text-green-500 text-2xl mr-3"></i>
                    <div>
                        <p class="text-sm text-gray-600">Active Exercises</p>
                        <p class="text-xl font-semibold">8</p>
                    </div>
                </div>
            </div>

            <div class="bg-white p-4 rounded-lg shadow">
                <div class="flex items-center">
                    <i class="fas fa-gamepad text-purple-500 text-2xl mr-3"></i>
                    <div>
                        <p class="text-sm text-gray-600">Running Simulations</p>
                        <p class="text-xl font-semibold">3</p>
                    </div>
                </div>
            </div>

            <div class="bg-white p-4 rounded-lg shadow">
                <div class="flex items-center">
                    <i class="fas fa-shield-alt text-red-500 text-2xl mr-3"></i>
                    <div>
                        <p class="text-sm text-gray-600">System Status</p>
                        <p class="text-xl font-semibold text-green-600">Online</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>