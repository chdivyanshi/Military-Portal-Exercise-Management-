<%@ include file="fragments/header.jsp" %>
<%@ include file="fragments/sidebar.jsp" %>

<body class="bg-gray-100">
    <div class="ml-64 p-8 min-h-screen">
        <div class="mb-8">
            <h2 class="text-3xl font-bold text-gray-800 mb-2">
                <i class="fas fa-key mr-3 text-orange-600"></i>Login Management
            </h2>
            <p class="text-gray-600">Control user access and permissions</p>
        </div>

        <div class="bg-white rounded-lg shadow-lg p-6 max-w-2xl mt-12">
            <h3 class="text-xl font-semibold mb-6 text-gray-800">Reset User Password</h3>

            <form id="resetPasswordForm" class="space-y-6">
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2" for="resetUsername">
                        <i class="fas fa-user-lock mr-2"></i>
                        <c:choose>
                            <c:when test="${isAdmin}">
                                Select User
                                <select id="resetUsername" name="username" required
                                        class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-orange-500 focus:border-transparent">
                                    <option value="">-- Select a user --</option>
                                    <!-- Options populated by JS -->
                                </select>
                            </c:when>
                            <c:otherwise>
                                Your Username
                                <input type="text" id="resetUsername" name="username" readonly
                                       value="${currentUsername}"
                                       class="w-full px-3 py-2 border border-gray-300 rounded-md bg-gray-100 cursor-not-allowed" />
                            </c:otherwise>
                        </c:choose>
                    </label>
                </div>

                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2" for="newPasswordInput">
                        <i class="fas fa-key mr-2"></i>New Password
                    </label>
                    <input id="newPasswordInput" type="password" name="newPassword" minlength="6" required
                           placeholder="Enter new password"
                           class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-orange-500 focus:border-transparent" />
                </div>

                <button type="submit"
                        class="bg-orange-600 hover:bg-orange-700 text-white font-medium py-2 px-6 rounded-md flex items-center transition duration-200">
                    <i class="fas fa-key mr-2"></i>Reset Password
                </button>
            </form>

            <div id="resetPasswordMessage" class="mt-4 hidden text-sm font-medium"></div>
        </div>

        <!-- Success/Error Messages -->
        <div id="messageContainer" class="mt-4 hidden">
            <div id="successMessage" class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded hidden">
                <i class="fas fa-check-circle mr-2"></i>
                <span id="successText"></span>
            </div>
            <div id="errorMessage" class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded hidden">
                <i class="fas fa-exclamation-triangle mr-2"></i>
                <span id="errorText"></span>
            </div>
        </div>
    </div>

    <script>
        // Populate the reset password username dropdown on page load
        async function loadUsersForReset() {
            try {
                const res = await fetch('/api/loginMgmt/users');
                const users = await res.json();
                const select = document.getElementById('resetUsername');
                select.innerHTML = '<option value="">-- Select a user --</option>';
                users.forEach(user => {
                    const option = document.createElement('option');
                    option.value = user.username;
                    option.textContent = user.username;
                    select.appendChild(option);
                });
            } catch (err) {
                console.error('Error loading users for reset:', err);
            }
        }

        // Handle reset password form submission
        document.getElementById('resetPasswordForm').addEventListener('submit', async function(e) {
            e.preventDefault();

            const form = e.target;
            const data = {
                username: form.username.value,
                newPassword: form.newPassword.value
            };

            const messageDiv = document.getElementById('resetPasswordMessage');
            messageDiv.classList.add('hidden');
            messageDiv.textContent = '';

            try {
                const response = await fetch('/api/loginMgmt/resetPassword', {
                    method: 'POST',
                    headers: {'Content-Type': 'application/json'},
                    body: JSON.stringify(data)
                });
                const result = await response.json();

                if (result.status === 'success') {
                    messageDiv.className = 'mt-4 text-green-700 font-semibold';
                    form.reset();
                } else {
                    messageDiv.className = 'mt-4 text-red-600 font-semibold';
                }
                messageDiv.textContent = result.message || 'Operation completed.';
                messageDiv.classList.remove('hidden');
            } catch (error) {
                console.error('Reset password error:', error);
                messageDiv.className = 'mt-4 text-red-600 font-semibold';
                messageDiv.textContent = 'Failed to reset password. Please try again.';
                messageDiv.classList.remove('hidden');
            }
        });

        // Call on initial page load
        loadUsersForReset();
    </script>
</body>
</html>