<%@ include file="fragments/header.jsp" %>
<body class="military-bg min-h-screen flex items-center justify-center">
    <div class="bg-cover bg-center absolute inset-0" 
         style="background-image: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), url('https://images.unsplash.com/photo-1540995730525-5157dc7746f5?auto=format&fit=crop&w=1950&q=80');">
    </div>

    <div class="relative z-10 bg-gray-900/90 backdrop-blur-sm p-8 rounded-lg shadow-2xl w-full max-w-md">
        <div class="text-center mb-6">
            <i class="fas fa-user-plus text-4xl text-green-400 mb-4"></i>
            <h2 class="text-2xl font-bold text-white mb-2">New Operative Registration</h2>
            <p class="text-gray-300">Join the Mission</p>
        </div>

        <c:if test="${not empty error}">
            <div class="bg-red-500/20 border border-red-500 text-red-100 px-4 py-3 rounded mb-4">
                <i class="fas fa-exclamation-triangle mr-2"></i>${error}
            </div>
        </c:if>

        <form action="/doRegister" method="post" class="space-y-4">
            <div>
                <label class="block text-gray-300 text-sm font-medium mb-2">
                    <i class="fas fa-user mr-2"></i>Username
                </label>
                <input type="text" name="username" required
                       class="w-full px-3 py-2 bg-gray-700 border border-gray-600 rounded-md text-white placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-green-500 focus:border-transparent"
                       placeholder="Choose a username">
            </div>

            <div>
                <label class="block text-gray-300 text-sm font-medium mb-2">
                    <i class="fas fa-lock mr-2"></i>Password
                </label>
                <input type="password" name="password" id="password" required
                       class="w-full px-3 py-2 bg-gray-700 border border-gray-600 rounded-md text-white placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-green-500 focus:border-transparent"
                       placeholder="Create a password">
            </div>

            <div>
                <label class="block text-gray-300 text-sm font-medium mb-2">
                    <i class="fas fa-lock mr-2"></i>Confirm Password
                </label>
                <input type="password" name="confirmPassword" id="confirmPassword" required
                       class="w-full px-3 py-2 bg-gray-700 border border-gray-600 rounded-md text-white placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-green-500 focus:border-transparent"
                       placeholder="Confirm your password">
            </div>

            <input class="cursor-pointer" type="checkbox" id="showPassword" />
            <label class="text-gray-300 text-sm font-medium" for="showPassword">Show Password</label>

            <button type="submit" 
                    class="w-full bg-green-600 hover:bg-green-700 text-white font-medium py-2 px-4 rounded-md transition duration-200 flex items-center justify-center">
                <i class="fas fa-user-plus mr-2"></i>Request Access
            </button>
        </form>

        <div class="mt-6 text-center">
            <p class="text-gray-400 text-sm">
                Already have access? 
                <a href="/login" class="text-blue-400 hover:text-blue-300 underline">
                    Sign In
                </a>
            </p>
        </div>
    </div>

    <script>
        const passwordInput = document.getElementById('password');
        const confirmPasswordInput = document.getElementById('confirmPassword');
        const showPasswordCheckbox = document.getElementById('showPassword');

        showPasswordCheckbox.addEventListener('change', function() {
            if (this.checked) {
                passwordInput.type = 'text';
                confirmPassword.type = 'text';
            } else {
                passwordInput.type = 'password';
                confirmPassword.type = 'password';
            }
        });
    </script>
</body>
</html>