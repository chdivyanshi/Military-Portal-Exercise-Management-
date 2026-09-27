<%@ include file="fragments/header.jsp" %>
<%@ include file="fragments/sidebar.jsp" %>

<body class="bg-gray-100">
    <div class="ml-64 p-8 min-h-screen">
        <div class="mb-8">
            <h2 class="text-3xl font-bold text-gray-800 mb-2">
                <i class="fas fa-users mr-3 text-yellow-600"></i>Player Group Configuration
            </h2>
            <p class="text-gray-600">Organize teams and squad formations</p>
        </div>

        <div class="bg-white rounded-lg shadow-lg p-6 max-w-2xl">
            <h3 class="text-xl font-semibold mb-6 text-gray-800">Create New Player Group</h3>

            <form id="groupForm" class="space-y-6">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-tag mr-2"></i>Group Name
                        </label>
                        <input type="text" name="groupName" required
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-yellow-500 focus:border-transparent"
                               placeholder="Enter group name">
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-user-tie mr-2"></i>Group Leader
                        </label>
                        <input type="text" name="leader" required
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-yellow-500 focus:border-transparent"
                               placeholder="Leader name or ID">
                    </div>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-hashtag mr-2"></i>Group Size
                        </label>
                        <input type="number" name="groupSize" required min="2" max="20"
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-yellow-500 focus:border-transparent"
                               placeholder="Number of members">
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-bullseye mr-2"></i>Mission Type
                        </label>
                        <select name="missionType" required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-yellow-500 focus:border-transparent">
                            <option value="">Select mission type</option>
                            <option value="reconnaissance">Reconnaissance</option>
                            <option value="assault">Assault</option>
                            <option value="defense">Defense</option>
                            <option value="support">Support</option>
                            <option value="logistics">Logistics</option>
                            <option value="training">Training</option>
                        </select>
                    </div>
                </div>

                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                        <i class="fas fa-map-marked-alt mr-2"></i>Operational Area
                    </label>
                    <input type="text" name="operationalArea"
                           class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-yellow-500 focus:border-transparent"
                           placeholder="e.g., Zone Alpha, Sector 7, Training Ground B">
                </div>

                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                        <i class="fas fa-cogs mr-2"></i>Special Equipment/Resources
                    </label>
                    <textarea name="equipment" rows="3"
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-yellow-500 focus:border-transparent"
                              placeholder="List any special equipment, vehicles, or resources assigned to this group"></textarea>
                </div>

                <div class="flex space-x-4">
                    <button type="button" onclick="submitForm('group')" 
                            class="bg-yellow-600 hover:bg-yellow-700 text-white font-medium py-2 px-6 rounded-md transition duration-200 flex items-center">
                        <i class="fas fa-save mr-2"></i>Save Group Config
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