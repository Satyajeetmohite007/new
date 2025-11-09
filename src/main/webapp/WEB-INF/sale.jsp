<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Plant - The AgroChat - Smart Nursery Partner 🌿</title>

 	<link rel="icon" href="img/fav.ico" type="image/x-icon">
    <!-- Bootstrap CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Custom CSS (if you want additional styling) -->
    <link rel="stylesheet" href="styles.css">
    <style>
        .navbar-nav .nav-item {
            margin-right: 20px; /* Adjust space as needed */
        }

        .card-body {
            padding: 1rem;
        }

        /* Update the background color to light grey or your preferred color */
        .bg-custom {
            background-color: #f8f9fa; /* Light grey background */
        }

        /* Optionally, adjust text colors if needed */
        .text-custom {
            color: #212529; /* Dark text color */
        }
    </style>
</head>

<body>

    <!-- Header Section -->
    <div class="container-fluid bg-custom text-custom p-4">
        <h1 class="text-center">Cattle Management System</h1>
        <p class="text-center">Manage your cattle, buy and sell easily.</p>
        <nav class="navbar navbar-expand-lg navbar-light bg-light">
            <div class="container">
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
     
<li class="nav-item">
    <a class="btn btn-info w-100 nav-link " href="/cattle/viewlist">View My Cattle</a>
</li>
<li class="nav-item">
    <a class="btn btn-primary w-100 " href="/cattle/view">View All Cattle</a>
</li>


                    </ul>
                </div>
            </div>
        </nav>
    </div>

    <!-- Back Button -->
    <div class="container mt-4">
        <a href="/welcome" class="btn btn-secondary"><i class="bi bi-arrow-left-circle"></i> Back</a>
    </div>

    <!-- Add Cattle Form Section -->
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-lg-8 col-md-10 col-sm-12">
                <div class="card shadow-lg">
                    <div class="card-body">
                        <h2 class="card-title mb-4 text-center text-primary">Add Your Cattle Information</h2>

                        <!-- Cattle Information Form -->
                        <form action="/saleC/setSale" method="POST">
                            <div class="mb-3">
    <label for="breed" class="form-label">Plant Name</label>
    <select name="breed" class="form-control" id="breed" required>
        <option value="Mehsana" selected>Mango</option>
        <option value="Murrah">Chikku</option>
        <option value="pandharpuri">Peru</option>
        <option value="haryani">Coconut</option>
        <option value="Jersey">Anjeer</option>
        <option value="Desi">Sitaphal</option>
        <option value="other">other</option>
    </select>
</div>

                              <div class="mb-3">
                                <label for="qty" class="form-label">Qty</label>
                                <input type="number" name="qty" class="form-control" id="qty" placeholder="total Qty" required>
                            </div>

                            <div class="mb-3">
                                <label for="price" class="form-label">Price</label>
                                <input type="number" name="price" class="form-control" id="price" placeholder="Price per each" required>
                            </div>


                            <div class="text-center">
                                <button type="submit" class="btn btn-primary btn-lg">Add product</button>
                                <a href="/welcome" class="btn btn-primary btn-lg">Back</a>

                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
<script>
    // Function to show or hide the "Is Pregnant" section based on "Semens" selection
    function togglePregnantSection() {
        var semensNo = document.getElementById("semensNo").checked;
        var pregnantSection = document.getElementById("pregnantSection");

        // Show "Is Pregnant" section only if "Yes" is selected for Semens
        if (semensNo) {
            // Automatically set the pregnancy to "No" if "Semens" is "No"
            document.getElementById("pregnantNo").checked = true;
            document.getElementById("pregnantYes").disabled = true; // Disable the "Yes" option
        } else {
            pregnantSection.style.display = "block";
            document.getElementById("pregnantYes").disabled = false; // Enable the "Yes" option again
        }
    }

    // Ensure the form submits correctly by logging the selected values
    document.getElementById("cattleForm").addEventListener("submit", function(event) {
        event.preventDefault(); // Prevent default form submission for debugging
        
        var semens = document.querySelector('input[name="semens"]:checked')?.value;
        var isPregnant = document.querySelector('input[name="isPregnant"]:checked')?.value;

        console.log("Semens:", semens); // Logs "Yes" or "No"
        console.log("Pregnant:", isPregnant); // Logs "Yes" or "No"
        
        // If form is valid, you can submit it here
        // event.target.submit(); // Uncomment to submit the form
    });
    function toggleDewormingDate() {
        var dewormingYes = document.getElementById("dewormingYes").checked;
        var dewormingDateSection = document.getElementById("dewormingDateSection");
        
        // If "Yes" is selected for Deworming, show the date input
        if (dewormingYes) {
            dewormingDateSection.style.display = "block"; // Show date input
        } else {
            dewormingDateSection.style.display = "none"; // Hide date input
            document.getElementById("dewormingDate").value = ""; // Clear any selected date
        }
    }

    // Optional: Ensure the form submission reflects the correct value
    document.getElementById("cattleForm").addEventListener("submit", function(event) {
        event.preventDefault(); // Prevent default form submission for debugging
        
        var deworming = document.querySelector('input[name="deworming"]:checked')?.value;
        var dewormingDate = document.getElementById("dewormingDate").value;

        // If "No" is selected, we can store "Not Given" for dewormingDate
        if (deworming === "No") {
            dewormingDate = "Not Given";
        }

        console.log("Deworming:", deworming); // Logs "Yes" or "No"
        console.log("Deworming Date:", dewormingDate); // Logs the date or "Not Given"
        
        // You can submit the form after this logging if needed
        // event.target.submit(); // Uncomment to submit the form
    });
</script>
    <!-- Footer Section -->
    <footer class="bg-dark text-white text-center py-3 mt-5">
        <p>&copy; 2025 Nursery Management System. All Rights Reserved.</p>
    </footer>

    <!-- Bootstrap JS and dependencies -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>
