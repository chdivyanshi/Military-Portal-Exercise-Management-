<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<div class="bg-gray-800 text-white h-screen w-64 fixed left-0 top-0 overflow-y-auto z-50">
    <div class="p-4 border-b border-gray-700">
        <h2 class="text-xl font-bold text-center">
            <i class="fas fa-shield-alt mr-2"></i>HQ Console
        </h2>
    </div>

    <nav class="mt-4">
        <div class="px-4 py-2 text-sm text-gray-400 uppercase tracking-wider">Navigation</div>

        <a href="/dashboard" class="flex items-center px-4 py-3 text-white hover:bg-gray-700 transition duration-200 ${pageContext.request.requestURI == '/dashboard' ? 'bg-gray-700 border-r-4 border-blue-500' : ''}">
            <i class="fas fa-tachometer-alt mr-3"></i>
            <span>Dashboard</span>
        </a>

        <div class="px-4 py-2 mt-4 text-sm text-gray-400 uppercase tracking-wider">Configuration</div>

        <a href="/exercise" class="flex items-center px-4 py-3 text-white hover:bg-gray-700 transition duration-200 ${pageContext.request.requestURI == '/exercise' ? 'bg-gray-700 border-r-4 border-green-500' : ''}">
            <i class="fas fa-dumbbell mr-3"></i>
            <span>Exercise Config</span>
        </a>

        <a href="/player" class="flex items-center px-4 py-3 text-white hover:bg-gray-700 transition duration-200 ${pageContext.request.requestURI == '/player' ? 'bg-gray-700 border-r-4 border-blue-500' : ''}">
            <i class="fas fa-user-shield mr-3"></i>
            <span>Player Config</span>
        </a>

        <a href="/game" class="flex items-center px-4 py-3 text-white hover:bg-gray-700 transition duration-200 ${pageContext.request.requestURI == '/game' ? 'bg-gray-700 border-r-4 border-purple-500' : ''}">
            <i class="fas fa-gamepad mr-3"></i>
            <span>Game Config</span>
        </a>

        <a href="/group" class="flex items-center px-4 py-3 text-white hover:bg-gray-700 transition duration-200 ${pageContext.request.requestURI == '/group' ? 'bg-gray-700 border-r-4 border-yellow-500' : ''}">
            <i class="fas fa-users mr-3"></i>
            <span>Player Group Config</span>
        </a>

        <div class="px-4 py-2 mt-4 text-sm text-gray-400 uppercase tracking-wider">Management</div>

        <a href="/loginMgmt" class="flex items-center px-4 py-3 text-white hover:bg-gray-700 transition duration-200 ${pageContext.request.requestURI == '/loginMgmt' ? 'bg-gray-700 border-r-4 border-orange-500' : ''}">
            <i class="fas fa-key mr-3"></i>
            <span>Login Management</span>
        </a>

        <a href="/status" class="flex items-center px-4 py-3 text-white hover:bg-gray-700 transition duration-200 ${pageContext.request.requestURI == '/status' ? 'bg-gray-700 border-r-4 border-red-500' : ''}">
            <i class="fas fa-chart-line mr-3"></i>
            <span>Status Review</span>
        </a>

        <div class="px-4 py-2 mt-8 border-t border-gray-700">
            <form action="/logout" method="post" class="w-full">
                <button type="submit" class="flex items-center w-full px-0 py-2 text-red-400 hover:text-red-300 transition duration-200">
                    <i class="fas fa-sign-out-alt mr-3"></i>
                    <span>Logout</span>
                </button>
            </form>
        </div>
    </nav>
</div>