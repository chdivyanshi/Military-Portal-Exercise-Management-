<%@ include file="fragments/header.jsp" %>
<%@ include file="fragments/sidebar.jsp" %>

<body class="bg-gray-100">
    <div class="ml-64 p-8 min-h-screen">
        <div class="mb-8">
            <h2 class="text-3xl font-bold text-gray-800 mb-2">
                <i class="fas fa-gamepad mr-3 text-purple-600"></i>Game Configuration
            </h2>
            <p class="text-gray-600">Configure simulation parameters and rules</p>
        </div>

        <div class="bg-white rounded-lg shadow-lg p-6 max-w-2xl">
            <h3 class="text-xl font-semibold mb-6 text-gray-800">Create New Game Scenario</h3>

            <form id="gameForm" class="space-y-6">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-tag mr-2"></i>Game Name
                        </label>
                        <input type="text" name="gameName" required
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                               placeholder="Enter game scenario name">
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-list mr-2"></i>Game Type
                        </label>
                        <select name="gameType" required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent">
                            <option value="">Select game type</option>
                            <option value="simulation">Combat Simulation</option>
                            <option value="training">Training Exercise</option>
                            <option value="strategy">Strategy Game</option>
                            <option value="tactical">Tactical Operations</option>
                        </select>
                    </div>
                </div>

                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                        <i class="fas fa-map mr-2"></i>Scenario Description
                    </label>
                    <textarea name="scenario" rows="4" required
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                              placeholder="Describe the game scenario, objectives, and environment"></textarea>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-users mr-2"></i>Max Players
                        </label>
                        <input type="number" name="maxPlayers" required min="1" max="50"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                               placeholder="Max players">
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-signal mr-2"></i>Difficulty Level
                        </label>
                        <select name="difficultyLevel" required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent">
                            <option value="">Select difficulty</option>
                            <option value="1">Level 1 - Easy</option>
                            <option value="2">Level 2 - Medium</option>
                            <option value="3">Level 3 - Hard</option>
                            <option value="4">Level 4 - Expert</option>
                            <option value="5">Level 5 - Extreme</option>
                        </select>
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-clock mr-2"></i>Duration (hours)
                        </label>
                        <input type="number" name="duration" min="0.5" max="24" step="0.5"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                               placeholder="Duration">
                    </div>
                </div>

                <div class="flex space-x-4">
                    <button type="button" onclick="submitForm('game')" 
                            class="bg-purple-600 hover:bg-purple-700 text-white font-medium py-2 px-6 rounded-md transition duration-200 flex items-center">
                        <i class="fas fa-save mr-2"></i>Save Game Config
                    </button>

                    <button type="reset" 
                            class="bg-gray-500 hover:bg-gray-600 text-white font-medium py-2 px-6 rounded-md transition duration-200 flex items-center">
                        <i class="fas fa-undo mr-2"></i>Reset
                    </button>

                    <a href="/dashboard" 
                       class="bg-blue-500 hover:bg-blue-600 text-white font-medium py-2 px-6 rounded-md transition duration-200 flex items-center">
                        <i class="fas fa-arrow-left mr-2"></i>Back to Dashboard
                    </a>
                </div>
            </form>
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
        function submitForm(type) {
            const form = document.getElementById(type + 'Form');
            const formData = new FormData(form);
            const data = Object.fromEntries(formData);

            fetch('/api/' + type, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(data)
            })
            .then(response => response.json())
            .then(result => {
                showMessage(true, result.message || 'Configuration saved successfully!');
                form.reset();
            })
            .catch(error => {
                console.error('Error:', error);
                showMessage(false, 'Failed to save configuration. Please try again.');
            });
        }

        function showMessage(isSuccess, message) {
            const container = document.getElementById('messageContainer');
            const successDiv = document.getElementById('successMessage');
            const errorDiv = document.getElementById('errorMessage');
            const successText = document.getElementById('successText');
            const errorText = document.getElementById('errorText');

            successDiv.classList.add('hidden');
            errorDiv.classList.add('hidden');

            if (isSuccess) {
                successText.textContent = message;
                successDiv.classList.remove('hidden');
            } else {
                errorText.textContent = message;
                errorDiv.classList.remove('hidden');
            }

            container.classList.remove('hidden');
            setTimeout(() => container.classList.add('hidden'), 5000);
        }
    </script>
</body>
</html>