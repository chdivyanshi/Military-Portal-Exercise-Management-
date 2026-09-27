<%@ include file="fragments/header.jsp" %>
<%@ include file="fragments/sidebar.jsp" %>

<body class="bg-gray-100">
    <div class="ml-64 p-8 min-h-screen">
        <div class="mb-8">
            <h2 class="text-3xl font-bold text-gray-800 mb-2">
                <i class="fas fa-dumbbell mr-3 text-green-600"></i>Exercise Configuration
            </h2>
            <p class="text-gray-600">Configure training exercises and scenarios</p>
        </div>

        <div class="bg-white rounded-lg shadow-lg p-6 max-w-2xl">
            <h3 class="text-xl font-semibold mb-6 text-gray-800">Create New Exercise</h3>

            <form id="exerciseForm" class="space-y-6">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-tag mr-2"></i>Exercise Name
                        </label>
                        <input type="text" name="name" required
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-green-500 focus:border-transparent"
                               placeholder="Enter exercise name">
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-clock mr-2"></i>Duration (minutes)
                        </label>
                        <input type="number" name="duration" required min="1"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-green-500 focus:border-transparent"
                               placeholder="Duration in minutes">
                    </div>
                </div>

                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                        <i class="fas fa-list mr-2"></i>Exercise Type
                    </label>
                    <select name="type" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-green-500 focus:border-transparent">
                        <option value="">Select exercise type</option>
                        <option value="basic_training">Basic Training</option>
                        <option value="combat_simulation">Combat Simulation</option>
                        <option value="tactical_maneuvers">Tactical Maneuvers</option>
                        <option value="emergency_response">Emergency Response</option>
                        <option value="leadership_training">Leadership Training</option>
                    </select>
                </div>

                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                        <i class="fas fa-info-circle mr-2"></i>Description
                    </label>
                    <textarea name="description" rows="4"
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-green-500 focus:border-transparent"
                              placeholder="Describe the exercise objectives and procedures"></textarea>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-users mr-2"></i>Max Participants
                        </label>
                        <input type="number" name="maxParticipants" min="1" max="100"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-green-500 focus:border-transparent"
                               placeholder="Maximum number of participants">
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-signal mr-2"></i>Difficulty Level
                        </label>
                        <select name="difficulty" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-green-500 focus:border-transparent">
                            <option value="">Select difficulty</option>
                            <option value="beginner">Beginner</option>
                            <option value="intermediate">Intermediate</option>
                            <option value="advanced">Advanced</option>
                            <option value="expert">Expert</option>
                        </select>
                    </div>
                </div>

                <div class="flex space-x-4">
                    <button type="button" onclick="submitForm()" 
                            class="bg-green-600 hover:bg-green-700 text-white font-medium py-2 px-6 rounded-md transition duration-200 flex items-center">
                        <i class="fas fa-save mr-2"></i>Save Configuration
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
        function submitForm() {
            const form = document.getElementById('exerciseForm');
            const formData = new FormData(form);
            const data = Object.fromEntries(formData);

            fetch('/api/exercise', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(data)
            })
            .then(response => response.json())
            .then(result => {
                showMessage(true, result.message || 'Exercise configuration saved successfully!');
                form.reset();
            })
            .catch(error => {
                console.error('Error:', error);
                showMessage(false, 'Failed to save exercise configuration. Please try again.');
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