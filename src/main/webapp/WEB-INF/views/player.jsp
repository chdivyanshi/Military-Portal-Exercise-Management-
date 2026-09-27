<%@ include file="fragments/header.jsp" %>
<%@ include file="fragments/sidebar.jsp" %>

<body class="bg-gray-100">
    <div class="ml-64 p-8 min-h-screen">
        <div class="mb-8">
            <h2 class="text-3xl font-bold text-gray-800 mb-2">
                <i class="fas fa-user-soldier mr-3 text-blue-600"></i>Player Configuration
            </h2>
            <p class="text-gray-600">Set up soldier profiles and attributes</p>
        </div>

        <div class="bg-white rounded-lg shadow-lg p-6 max-w-2xl">
            <h3 class="text-xl font-semibold mb-6 text-gray-800">Create New Player Profile</h3>

            <form id="playerForm" class="space-y-6">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-user mr-2"></i>Player Name
                        </label>
                        <input type="text" name="playerName" required
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                               placeholder="Enter player name">
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-star mr-2"></i>Rank
                        </label>
                        <select name="rank" required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent">
                            <option value="">Select rank</option>
                            <option value="private">Private</option>
                            <option value="corporal">Corporal</option>
                            <option value="sergeant">Sergeant</option>
                            <option value="lieutenant">Lieutenant</option>
                            <option value="captain">Captain</option>
                            <option value="major">Major</option>
                            <option value="colonel">Colonel</option>
                            <option value="general">General</option>
                        </select>
                    </div>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-flag mr-2"></i>Unit
                        </label>
                        <input type="text" name="unit" required
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                               placeholder="e.g., Alpha Squad, Bravo Company">
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-cog mr-2"></i>Specialization
                        </label>
                        <select name="specialization" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent">
                            <option value="">Select specialization</option>
                            <option value="infantry">Infantry</option>
                            <option value="artillery">Artillery</option>
                            <option value="armor">Armor</option>
                            <option value="engineer">Engineer</option>
                            <option value="medic">Medic</option>
                            <option value="communications">Communications</option>
                            <option value="intelligence">Intelligence</option>
                            <option value="logistics">Logistics</option>
                        </select>
                    </div>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-calendar mr-2"></i>Years of Service
                        </label>
                        <input type="number" name="yearsOfService" min="0" max="40"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                               placeholder="Years">
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-heart mr-2"></i>Health Status
                        </label>
                        <select name="healthStatus" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent">
                            <option value="excellent">Excellent</option>
                            <option value="good">Good</option>
                            <option value="fair">Fair</option>
                            <option value="poor">Poor</option>
                        </select>
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-running mr-2"></i>Fitness Level
                        </label>
                        <select name="fitnessLevel" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent">
                            <option value="excellent">Excellent</option>
                            <option value="good">Good</option>
                            <option value="average">Average</option>
                            <option value="below_average">Below Average</option>
                        </select>
                    </div>
                </div>

                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                        <i class="fas fa-medal mr-2"></i>Special Skills/Certifications
                    </label>
                    <textarea name="specialSkills" rows="3"
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                              placeholder="List any special skills, certifications, or qualifications"></textarea>
                </div>

                <div class="flex space-x-4">
                    <button type="button" onclick="submitForm('player')" 
                            class="bg-blue-600 hover:bg-blue-700 text-white font-medium py-2 px-6 rounded-md transition duration-200 flex items-center">
                        <i class="fas fa-save mr-2"></i>Save Profile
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

            // Hide both messages first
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

            // Auto-hide after 5 seconds
            setTimeout(() => {
                container.classList.add('hidden');
            }, 5000);
        }
    </script>
</body>
</html>