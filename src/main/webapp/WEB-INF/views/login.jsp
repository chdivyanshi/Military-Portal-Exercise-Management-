<%@ include file="fragments/header.jsp" %>
<body class="military-bg min-h-screen flex items-center justify-center">
    <div class="bg-cover bg-center absolute inset-0"
         style="background-image: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), url('https://images.unsplash.com/photo-1541514431288-76b3c5aa474e?auto=format&fit=crop&w=1950&q=80');">
    </div>

    <div class="relative z-10 bg-gray-900/90 backdrop-blur-sm p-8 rounded-lg shadow-2xl w-full max-w-md">
        <div class="text-center mb-6">
            <i class="fas fa-shield-alt text-4xl text-blue-400 mb-4"></i>
            <h2 class="text-2xl font-bold text-white mb-2">Military Portal Access</h2>
            <p class="text-gray-300">Secure Mission Login</p>
        </div>

        <c:if test="${not empty error}">
            <div class="bg-red-500/20 border border-red-500 text-red-100 px-4 py-3 rounded mb-4">
                <i class="fas fa-exclamation-triangle mr-2"></i>${error}
            </div>
        </c:if>

        <c:if test="${not empty message}">
            <div class="bg-green-500/20 border border-green-500 text-green-100 px-4 py-3 rounded mb-4">
                <i class="fas fa-check-circle mr-2"></i>${message}
            </div>
        </c:if>

        <form action="/doLogin" method="post" class="space-y-4">
            <div>
                <label class="block text-gray-300 text-sm font-medium mb-2">
                    <i class="fas fa-user mr-2"></i>Username
                </label>
                <input type="text" name="username" required
                       class="w-full px-3 py-2 bg-gray-700 border border-gray-600 rounded-md text-white placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                       placeholder="Enter your username">
            </div>

            <div>
                <label class="block text-gray-300 text-sm font-medium mb-2">
                    <i class="fas fa-lock mr-2"></i>Password
                </label>
                <input type="password" name="password" id="password" required
                       class="w-full px-3 py-2 bg-gray-700 border border-gray-600 rounded-md text-white placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                       placeholder="Enter your password">
            </div>

            <input class="cursor-pointer" type="checkbox" id="showPassword" />
            <label class="text-gray-300 text-sm font-medium" for="showPassword">Show Password</label>

            <button type="submit"
                    class="w-full bg-blue-600 hover:bg-blue-700 text-white font-medium py-2 px-4 rounded-md transition duration-200 flex items-center justify-center">
                <i class="fas fa-sign-in-alt mr-2"></i>Secure Entry
            </button>
        </form>

        <div class="mt-6 text-center">
            <p class="text-gray-400 text-sm">
                New operative?
                <a href="/register" class="text-blue-400 hover:text-blue-300 underline">
                    Request Access
                </a>
            </p>
        </div>
    </div>

    <script>
        const passwordInput = document.getElementById('password');
        const showPasswordCheckbox = document.getElementById('showPassword');

        showPasswordCheckbox.addEventListener('change', function() {
            if (this.checked) {
                passwordInput.type = 'text';
            } else {
                passwordInput.type = 'password';
            }
        });
    </script>
</body>
</html>