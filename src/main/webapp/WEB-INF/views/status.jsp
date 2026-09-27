<%@ include file="fragments/header.jsp" %>
<%@ include file="fragments/sidebar.jsp" %>

<body class="bg-gray-100">
    <div class="ml-64 p-8 min-h-screen">
        <div class="mb-8">
            <h2 class="text-3xl font-bold text-gray-800 mb-2">
                <i class="fas fa-chart-line mr-3 text-red-600"></i>Status Review
            </h2>
            <p class="text-gray-600">Monitor operations and system status</p>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-8">
            <!-- System Status Card -->
            <div class="bg-white rounded-lg shadow-lg p-6">
                <h3 class="text-xl font-semibold mb-4 text-gray-800">
                    <i class="fas fa-server mr-2 text-green-500"></i>System Status
                </h3>
                <div class="space-y-3">
                    <div class="flex justify-between items-center">
                        <span>Database Connection</span>
                        <span class="px-2 py-1 bg-green-100 text-green-800 rounded-full text-sm">Online</span>
                    </div>
                    <div class="flex justify-between items-center">
                        <span>Authentication Service</span>
                        <span class="px-2 py-1 bg-green-100 text-green-800 rounded-full text-sm">Running</span>
                    </div>
                    <div class="flex justify-between items-center">
                        <span>Training Simulator</span>
                        <span class="px-2 py-1 bg-yellow-100 text-yellow-800 rounded-full text-sm">Maintenance</span>
                    </div>
                    <div class="flex justify-between items-center">
                        <span>Communication Systems</span>
                        <span class="px-2 py-1 bg-green-100 text-green-800 rounded-full text-sm">Active</span>
                    </div>
                </div>
            </div>

            <!-- Active Operations Card -->
            <div class="bg-white rounded-lg shadow-lg p-6">
                <h3 class="text-xl font-semibold mb-4 text-gray-800">
                    <i class="fas fa-tasks mr-2 text-blue-500"></i>Active Operations
                </h3>
                <div class="space-y-3">
                    <div class="flex justify-between items-center">
                        <span>Exercise Alpha-7</span>
                        <span class="px-2 py-1 bg-blue-100 text-blue-800 rounded-full text-sm">In Progress</span>
                    </div>
                    <div class="flex justify-between items-center">
                        <span>Training Session B-2</span>
                        <span class="px-2 py-1 bg-green-100 text-green-800 rounded-full text-sm">Completed</span>
                    </div>
                    <div class="flex justify-between items-center">
                        <span>Tactical Drill C-1</span>
                        <span class="px-2 py-1 bg-orange-100 text-orange-800 rounded-full text-sm">Scheduled</span>
                    </div>
                    <div class="flex justify-between items-center">
                        <span>Emergency Response Test</span>
                        <span class="px-2 py-1 bg-red-100 text-red-800 rounded-full text-sm">Delayed</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Status Review Form -->
        <div class="bg-white rounded-lg shadow-lg p-6 max-w-2xl">
            <h3 class="text-xl font-semibold mb-6 text-gray-800">Submit Status Report</h3>

            <form id="statusForm" class="space-y-6">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-user mr-2"></i>Reporting Officer
                        </label>
                        <input type="text" name="reportingOfficer" required
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent"
                               placeholder="Officer name or ID">
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-calendar mr-2"></i>Report Date
                        </label>
                        <input type="datetime-local" name="reportDate" required
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent">
                    </div>
                </div>

                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                        <i class="fas fa-clipboard-list mr-2"></i>Status Category
                    </label>
                    <select name="statusCategory" required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent">
                        <option value="">Select category</option>
                        <option value="operational">Operational Status</option>
                        <option value="personnel">Personnel Status</option>
                        <option value="equipment">Equipment Status</option>
                        <option value="training">Training Status</option>
                        <option value="security">Security Status</option>
                        <option value="maintenance">Maintenance Status</option>
                    </select>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-traffic-light mr-2"></i>Overall Status
                        </label>
                        <select name="overallStatus" required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent">
                            <option value="">Select status</option>
                            <option value="green">Green - Normal</option>
                            <option value="yellow">Yellow - Caution</option>
                            <option value="red">Red - Critical</option>
                        </select>
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-exclamation-triangle mr-2"></i>Priority Level
                        </label>
                        <select name="priority" required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent">
                            <option value="">Select priority</option>
                            <option value="low">Low</option>
                            <option value="medium">Medium</option>
                            <option value="high">High</option>
                            <option value="critical">Critical</option>
                        </select>
                    </div>
                </div>

                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                        <i class="fas fa-file-alt mr-2"></i>Detailed Report
                    </label>
                    <textarea name="detailedReport" rows="6" required
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent"
                              placeholder="Provide detailed information about the current status, any issues encountered, actions taken, and recommendations"></textarea>
                </div>

                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                        <i class="fas fa-lightbulb mr-2"></i>Recommendations/Actions Required
                    </label>
                    <textarea name="recommendations" rows="3"
                              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent"
                              placeholder="List any recommended actions or immediate requirements"></textarea>
                </div>

                <div class="flex space-x-4">
                    <button type="button" onclick="submitForm('status')"
                            class="bg-red-600 hover:bg-red-700 text-white font-medium py-2 px-6 rounded-md transition duration-200 flex items-center">
                        <i class="fas fa-paper-plane mr-2"></i>Submit Report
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
        // Set current date and time when page loads
        document.addEventListener('DOMContentLoaded', function() {
            const now = new Date();
            const localDateTime = now.getFullYear() + '-' + 
                String(now.getMonth() + 1).padStart(2, '0') + '-' + 
                String(now.getDate()).padStart(2, '0') + 'T' + 
                String(now.getHours()).padStart(2, '0') + ':' + 
                String(now.getMinutes()).padStart(2, '0');
            document.querySelector('input[name="reportDate"]').value = localDateTime;
        });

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
                showMessage(true, result.message || 'Status report submitted successfully!');
                form.reset();
                // Reset the date field to current time
                const now = new Date();
                const localDateTime = now.getFullYear() + '-' + 
                    String(now.getMonth() + 1).padStart(2, '0') + '-' + 
                    String(now.getDate()).padStart(2, '0') + 'T' + 
                    String(now.getHours()).padStart(2, '0') + ':' + 
                    String(now.getMinutes()).padStart(2, '0');
                document.querySelector('input[name="reportDate"]').value = localDateTime;
            })
            .catch(error => {
                console.error('Error:', error);
                showMessage(false, 'Failed to submit status report. Please try again.');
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