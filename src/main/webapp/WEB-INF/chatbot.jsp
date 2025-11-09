<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title> The AgroChat - Chatbot</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f0f4f8;
            font-family: 'Poppins', sans-serif;
        }
        .chat-container {
            width: 450px;
            height: 600px;
            margin: 60px auto;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            background-color: #ffffff;
            display: flex;
            flex-direction: column;
            overflow: hidden;
        }
        .chat-header {
            background: #4CAF50;
            color: white;
            text-align: center;
            padding: 15px;
            font-size: 20px;
            font-weight: 600;
        }
        .chat-body {
            flex: 1;
            padding: 15px;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        .chat-message {
            max-width: 80%;
            padding: 10px 15px;
            border-radius: 12px;
            font-size: 15px;
            line-height: 1.4;
        }
        .bot-message {
            background: #e9ecef;
            align-self: flex-start;
        }
        .user-message {
            background: #4CAF50;
            color: white;
            align-self: flex-end;
        }
        .chat-footer {
            display: flex;
            padding: 10px;
            background: #f8f9fa;
            border-top: 1px solid #dee2e6;
        }
        .chat-footer input {
            flex: 1;
            border: none;
            border-radius: 20px;
            padding: 10px 15px;
            outline: none;
        }
        .chat-footer button {
            margin-left: 10px;
            border: none;
            border-radius: 20px;
            padding: 10px 20px;
            background: #4CAF50;
            color: white;
            cursor: pointer;
        }
        .quick-buttons {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-top: 10px;
        }
        .quick-buttons button {
            border: none;
            background: #4CAF50;
            color: white;
            padding: 8px 12px;
            border-radius: 15px;
            cursor: pointer;
            font-size: 14px;
        }
        .quick-buttons button:hover {
            background: #45a049;
        }
    </style>
</head>

<body>
    <div class="chat-container">
        <div class="chat-header">
            🌿 The AgroChat - Smart Nursery Partner 🌿 Chatbot
        </div>
        <div class="chat-body" id="chatMessages">
            <div class="chat-message bot-message">Hello! 👋 I’m your Plantwala Assistant. How can I help you today?</div>
        </div>
        <div class="chat-footer">
            <input type="text" id="userInput" placeholder="Type your message here..." onkeypress="handleKeyPress(event)">
            <button onclick="sendMessage()">Send</button>
        </div>
        <div class="quick-buttons">
            <button onclick="sendPredefined('Show all plants')">🌱 Show all plants</button>
            <button onclick="sendPredefined('What is the price of Mango plant?')">💰 Plant price</button>
            <button onclick="sendPredefined('How to care for Rose plant?')">🌹 Plant care</button>
            <button onclick="sendPredefined('Tell me about your nursery')">🏡 Nursery info</button>
        </div>
    </div>

    <script>
        async function sendMessage() {
            const input = document.getElementById('userInput');
            const userMessage = input.value.trim();
            if (!userMessage) return;

            appendMessage(userMessage, 'user');
            input.value = '';

            try {
                const response = await fetch('http://localhost:9090/api/chatbot/webhook', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({
                        queryResult: { queryText: userMessage }
                    })
                });

                const data = await response.json();
                const botReply = data.fulfillmentText || "🤖 Sorry, I didn't understand that.";
                appendMessage(botReply, 'bot');

            } catch (error) {
                console.error("Error:", error);
                appendMessage("⚠️ Oops! Something went wrong. Please try again.", 'bot');
            }
        }

        function appendMessage(message, sender) {
            const chatMessages = document.getElementById('chatMessages');
            const messageDiv = document.createElement('div');
            messageDiv.classList.add('chat-message', sender === 'user' ? 'user-message' : 'bot-message');
            messageDiv.innerHTML = message;
            chatMessages.appendChild(messageDiv);
            chatMessages.scrollTop = chatMessages.scrollHeight;
        }

        function handleKeyPress(event) {
            if (event.key === 'Enter') sendMessage();
        }

        function sendPredefined(text) {
            document.getElementById('userInput').value = text;
            sendMessage();
        }
    </script>
</body>
</html>
