<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>The AgroChat - Smart Nursery Partner 🌿</title>
    <link rel="icon" href="img/fav.ico" type="image/x-icon">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

    <style>
        .navbar-nav .nav-item { margin-right: 20px; }
        .bg-custom { background-color: #f8f9fa; }
        .text-custom { color: #212529; }

        #chatbotButton {
            position: fixed;
            bottom: 20px;
            right: 20px;
            z-index: 1000;
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background-color: #28a745;
            color: white;
            border: none;
            cursor: pointer;
            font-size: 28px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 6px rgba(0,0,0,0.3);
        }

        #chatbotWindow {
            position: fixed;
            bottom: 90px;
            right: 20px;
            width: 320px;
            max-height: 450px;
            background-color: white;
            border: 1px solid #ccc;
            border-radius: 10px;
            display: none;
            flex-direction: column;
            z-index: 1000;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
        }

        #chatHeader {
            background-color: #28a745;
            color: white;
            padding: 10px;
            font-weight: bold;
            border-top-left-radius: 10px;
            border-top-right-radius: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        #chatHeader button {
            background: none;
            border: none;
            color: white;
            font-size: 18px;
            cursor: pointer;
        }

        #chatMessages {
            padding: 10px;
            overflow-y: auto;
            flex: 1;
            max-height: 300px;
        }

        .chat-message { margin-bottom: 10px; display: inline-block; max-width: 80%; word-wrap: break-word; }
        .chat-message.user { color: white; background-color: #007bff; padding: 6px 10px; border-radius: 10px; align-self: flex-end; text-align: right; }
        .chat-message.bot { color: white; background-color: #28a745; padding: 6px 10px; border-radius: 10px; align-self: flex-start; text-align: left; }

        #chatInputSection { display: flex; border-top: 1px solid #ccc; }
        #chatInput { flex: 1; padding: 6px 10px; border: none; border-radius: 0 0 0 10px; }
        #sendBtn { background-color: #28a745; color: white; border: none; padding: 6px 15px; cursor: pointer; border-radius: 0 0 10px 0; }

        #questionButtons { display: flex; flex-wrap: wrap; gap: 5px; margin-bottom: 10px; }
        #questionButtons button { flex: 1 1 48%; font-size: 0.85rem; }
    </style>
</head>
<body>

<!-- Header Section -->
<div class="container-fluid bg-custom text-custom p-4">
    <h1 class="text-center">
        <img src="img/fav1.png" alt="Logo" class="me-3" style="height: 100px; width: 100px; border-radius: 50%;">
         The AgroChat - Smart Nursery Partner 🌿
    </h1>
    <p class="text-center">Manage your Plants, Buy and Sell Easily 🌱</p>

    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <div class="container">
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="btn btn-info nav-link" href="/cattle/add">Add Plant</a></li>
                    <li class="nav-item"><a class="btn btn-primary nav-link" href="/mycart/addtocart">Sell Plant</a></li>
                    <li class="nav-item"><a class="btn btn-info nav-link" href="/cattle/viewlist">View My Plants</a></li>
                    <li class="nav-item"><a class="btn btn-primary nav-link" href="/cattle/view">View All Plants</a></li>
                    <li class="nav-item"><a class="btn btn-primary nav-link" href="/mycart/transactions">🧾 Transactions</a></li>
                    <li class="nav-item"><a class="btn btn-info nav-link" href="/requirement/form">New Requirement</a></li>
                    <li class="nav-item"><a class="btn btn-info nav-link" href="/requirement/list">View Requirements</a></li>
                                    	<li class="nav-item">
   <a class="btn btn-outline-secondary nav-link" href="/${sessionScope.role}/profile">
    <i class="bi bi-person-circle"></i> My Profile
</a>

</li>
                    <li class="nav-item"><a class="btn btn-danger nav-link" href="/">Logout</a></li>

                	
                </ul>
            </div>
        </div>
    </nav>
</div>

<!-- Low Stock Notification -->
<c:if test="${not empty lowStockPlants}">
    <div class="alert alert-warning mt-4">
        <strong>⚠ Low Stock Alert!</strong>
        <ul class="mb-0">
            <c:forEach var="plant" items="${lowStockPlants}">
                <li>${plant.breed} — Only ${plant.qty} left!
                    <a href="/cattle/details/${plant.id}" class="btn btn-sm btn-outline-dark ms-2">View</a>
                </li>
            </c:forEach>
        </ul>
    </div>
</c:if>

<!-- Plant Listings -->
<div class="container mt-5">
    <h2 class="text-center mb-4">Available Plants for Sale</h2>
    <div class="row">
        <c:forEach var="cattl" items="${cattle}">
            <div class="col-md-4 mb-4">
                <div class="card">
                    <img src="/img/img.jpg" class="card-img-top" alt="Plant Image">
                    <div class="card-body">
                        <h5 class="card-title">${cattl.breed} - ${cattl.age} Years</h5>
                        <p class="card-text"><strong>Price:</strong> ₹${cattl.price}</p>
                        <p class="card-text"><strong>Qty:</strong> ${cattl.qty}</p>
                        <p class="card-text"><strong>Description:</strong> ${cattl.description}</p>
                        <a href="/cattle/details/${cattl.id}" class="btn btn-primary">View Details</a>
                    </div>
                </div>
            </div>
        </c:forEach>

        <c:if test="${empty cattle}">
            <div class="alert alert-info mt-4 text-center">No plants found. Add some plants to the list.</div>
        </c:if>
    </div>
</div>

<!-- Footer -->
<footer class="bg-dark text-white text-center py-3 mt-5">
    <p>&copy; 2025 Nursery. All rights reserved.</p>
</footer>

<!-- Chatbot Button -->
<button id="chatbotButton">💬</button>

<!-- Chatbot Window -->
<div id="chatbotWindow" class="d-flex flex-column">
    <div id="chatHeader">
        🌿 Nursery Bot
        <button id="closeChatBtn">✖</button>
    </div>

    <div id="questionButtons">
        <button class="btn btn-outline-success btn-sm question-btn" data-q="Show all plants">Show all plants</button>
        <button class="btn btn-outline-success btn-sm question-btn" data-q="Available indoor plants">Indoor plants</button>
        <button class="btn btn-outline-success btn-sm question-btn" data-q="Available fruit plants">Fruit plants</button>
        <button class="btn btn-outline-success btn-sm question-btn" data-q="Available flowering plants">Flowering plants</button>
        <button class="btn btn-outline-success btn-sm question-btn" data-q="Price of Mogra">Price of Mogra</button>
        <button class="btn btn-outline-success btn-sm question-btn" data-q="Stock of Mogra">Stock of Mogra</button>
        <button class="btn btn-outline-success btn-sm question-btn" data-q="How to take care of Mogra?">Care tips for Mogra</button>
        <button class="btn btn-outline-success btn-sm question-btn" data-q="Nursery opening hours">Nursery opening hours</button>
        <button class="btn btn-outline-success btn-sm question-btn" data-q="Payment methods">Payment methods</button>
        <button class="btn btn-outline-success btn-sm question-btn" data-q="Contact nursery">Contact nursery</button>
    </div>

    <div id="chatMessages"></div>

    <div id="chatInputSection">
        <input type="text" id="chatInput" list="plantSuggestions" placeholder="Type a message..." />
        <datalist id="plantSuggestions"></datalist>
        <button id="sendBtn">Send</button>
    </div>
</div>

<script>
$(document).ready(function() {
    const $chatbotButton = $('#chatbotButton');
    const $chatbotWindow = $('#chatbotWindow');
    const $chatMessages = $('#chatMessages');
    const $chatInput = $('#chatInput');
    const $plantSuggestions = $('#plantSuggestions');
    const $closeChatBtn = $('#closeChatBtn');

    // Toggle chatbot visibility
    $chatbotButton.click(() => $chatbotWindow.toggle());

    // Close chat window and clear messages
    $closeChatBtn.click(() => {
        $chatbotWindow.hide();
        $chatMessages.empty();
        $chatInput.val('');
    });

    // Append message
    function appendMessage(sender, message) {
        const cls = sender === 'user' ? 'user' : 'bot';
        const $msg = $('<div>').addClass('chat-message').addClass(cls).text(message);
        $chatMessages.append($msg);
        $chatMessages.scrollTop($chatMessages[0].scrollHeight);
    }

    // Detect intent and plant from message
    function detectIntent(msg) {
        msg = msg.toLowerCase();
        let intent = "", plant = "";

        if (msg.includes("show all") || msg.includes("available plants")) intent = "ShowAllPlants";
        else if (msg.includes("price")) { intent = "GetPlantPrice"; const m = msg.match(/price of ([a-zA-Z0-9-]+)/i); if(m) plant = m[1]; }
        else if (msg.includes("stock")) { intent = "GetPlantStock"; const m = msg.match(/stock of ([a-zA-Z0-9-]+)/i); if(m) plant = m[1]; }
        else if (msg.includes("care")) { intent = "GetPlantCare"; const m = msg.match(/care (of|tips for) ([a-zA-Z0-9-]+)/i); if(m) plant = m[2]; }
        else if (msg.includes("indoor")) intent = "ShowIndoorPlants";
        else if (msg.includes("fruit")) intent = "ShowFruitPlants";
        else if (msg.includes("flower")) intent = "ShowFloweringPlants";
        else if (msg.includes("opening") || msg.includes("hours")) intent = "NurseryOpeningHours";
        else if (msg.includes("payment") || msg.includes("method")) intent = "PaymentMethods";
        else if (msg.includes("contact") || msg.includes("phone") || msg.includes("whatsapp")) intent = "ContactNursery";
        else intent = "Unknown";

        return { intent, plant };
    }

    // Send message
    function sendMessage(message) {
        if(!message) return;

        // Exit commands
        const exitCommands = ["bye","exit","close","quit"];
        if(exitCommands.includes(message.toLowerCase())) {
            appendMessage('bot', "Chatbot closed. See you soon! 🌿");
            setTimeout(() => {
                $chatbotWindow.hide();
                $chatMessages.empty();
                $chatInput.val('');
            }, 500);
            return;
        }

        appendMessage('user', message);
        $chatInput.val('');

        const { intent, plant } = detectIntent(message);
        const reqBody = { queryResult: { queryText: message, parameters: plant ? { plant } : {}, intent: { displayName: intent } } };

        $.ajax({
            url: 'http://localhost:9090/api/chatbot/webhook',
            method: 'POST',
            contentType: 'application/json',
            data: JSON.stringify(reqBody),
            success: function(result) {
                if(result && result.fulfillmentText) appendMessage('bot', result.fulfillmentText);
                else appendMessage('bot', "[No response received]");
            },
            error: function() { appendMessage('bot', "Bot: Error contacting server."); }
        });
    }

    // Fetch plant suggestions dynamically
    function loadPlantSuggestions() {
        $.ajax({
            url: '/cattle/allPlantNames',
            method: 'GET',
            success: function(data) {
                $plantSuggestions.empty();
                data.forEach(p => $plantSuggestions.append(`<option value="${p}">`));
            }
        });
    }

    // Event bindings
    $('#sendBtn').click(() => sendMessage($chatInput.val().trim()));
    $chatInput.keypress(e => { if(e.which === 13) sendMessage($chatInput.val().trim()); });
    $('.question-btn').click(function(){ sendMessage($(this).data('q')); });

    // Load suggestions on page load
    loadPlantSuggestions();
});
</script>

</body>
</html>
