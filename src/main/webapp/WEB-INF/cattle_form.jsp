<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Add Plants - Plant Management System</title>

    <link rel="icon" href="img/fav.ico" type="image/x-icon" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        .navbar-nav .nav-item {
            margin-right: 20px;
        }

        .card-body {
            padding: 1rem;
        }

        .bg-custom {
            background-color: #f8f9fa;
        }

        .text-custom {
            color: #212529;
        }
    </style>
</head>
<body>
    <div class="container-fluid bg-custom text-custom p-4">
        <h1 class="text-center">Plant Management System</h1>
        <p class="text-center">Manage your Plants, buy and sell easily.</p>
        <nav class="navbar navbar-expand-lg navbar-light bg-light">
            <div class="container">
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="btn btn-info w-100 nav-link" href="/cattle/viewlist">View My Plants</a>
                        </li>
                        <li class="nav-item">
                            <a class="btn btn-primary w-100" href="/cattle/view">View All Plants</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
    </div>

    <div class="container mt-4">
        <a href="/welcome" class="btn btn-secondary">← Back</a>
    </div>

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-lg-8 col-md-10 col-sm-12">
                <div class="card shadow-lg">
                    <div class="card-body">
                        <h2 class="card-title mb-4 text-center text-primary">Add Your Plant Information</h2>

                        <form id="cattleForm" action="/cattle/add" method="POST" onsubmit="return checkDuplicateBreed();">

                            <!-- Plant Name -->
                            <div class="mb-3">
                                <label for="breed" class="form-label">Plant Name</label>
                                <input
                                    type="text"
                                    name="breed"
                                    class="form-control"
                                    id="breed"
                                    list="breedList"
                                    placeholder="Enter or select plant name"
                                    required
                                />
                                <datalist id="breedList">
                                    <c:forEach var="b" items="${breeds}">
                                        <option value="${b}" />
                                    </c:forEach>
                                </datalist>
                                <div id="breedWarning" class="form-text text-danger" style="display: none;">
                                    This plant name already exists. Please use the modify tab to update it.
                                </div>
                            </div>

                            <select name="category" class="form-control" id="category" required>
                             <option value="" disabled selected>Select category</option>

								<option value="Indoor">Indoor</option>
								<option value="Outdoor">Outdoor</option>
								<option value="Flowering">Flowering</option>
								<option value="Fruit">Fruit</option>
								<option value="Ornamental">Ornamental</option>
								<option value="Succulent">Succulent</option>
								<option value="Medicinal">Medicinal</option>
								<option value="Cactus">Cactus</option>
								<option value="Aromatic">Aromatic</option>
								<option value="Shrub">Shrub</option>
								<option value="Tree">Tree</option>
								<option value="Climber">Climber</option>
								<option value="Herb">Herb</option>
								<option value="Palm">Palm</option>
								<option value="Ground Cover">Ground Cover</option>
								<option value="Bonsai">Bonsai</option>
								<option value="Seasonal">Seasonal</option>
								<option value="Foliage">Foliage</option>
								<option value="Aquatic">Aquatic</option>

                                <!-- Dynamically loaded categories (if any) -->
                                <c:forEach var="cat" items="${categories}">
                                    <c:if
                                        test="${cat != 'Indoor' && cat != 'Fruit' && cat != 'Flowering' && cat != 'Outdoor' && cat != 'Ornamental' && cat != 'Succulent'}"
                                    >
                                        <option value="${cat}">${cat}</option>
                                    </c:if>
                                </c:forEach>
                            </select>

                            <!-- Sub Plant Name -->
                            <div class="mb-3">
                                <label for="subBreed" class="form-label">Sub Plant Name (Optional)</label>
                                <input
                                    type="text"
                                    name="subBreed"
                                    class="form-control"
                                    id="subBreed"
                                    list="subBreedList"
                                    placeholder="Enter sub plant name (e.g. Kesar, Hapus)"
                                />
                                <datalist id="subBreedList">
                                    <!-- Will be loaded dynamically -->
                                </datalist>
                            </div>

                            <div class="mb-3">
                                <label for="color" class="form-label">Color</label>
                                <select name="color" class="form-control" id="color" required>
                                    <option value="Green" selected>Green</option>
                                    <option value="White">White</option>
                                    <option value="Red">Red</option>
                                    <option value="Golden">Golden</option>
                                    <option value="Other">Other</option>
                                </select>
                            </div>

                            <div class="mb-3">
                                <label for="bag" class="form-label">Bag-size</label>
                                <input type="number" name="bag" class="form-control" id="bag" placeholder="Bag-size" required />
                            </div>

                            <div class="mb-3">
                                <label for="age" class="form-label">Age</label>
                                <input type="number" name="age" class="form-control" id="age" placeholder="Age" required />
                            </div>

                            <div class="mb-3">
                                <label for="qty" class="form-label">Qty</label>
                                <input type="number" name="qty" class="form-control" id="qty" placeholder="Total Qty" required />
                            </div>

                            <div class="mb-3">
                                <label for="price" class="form-label">Price</label>
                                <input
                                    type="number"
                                    name="price"
                                    class="form-control"
                                    id="price"
                                    placeholder="Price per each"
                                    required
                                />
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Date Received</label><br />
                                <div class="form-check form-check-inline">
                                    <input
                                        type="radio"
                                        name="deworming"
                                        value="Yes"
                                        id="dewormingYes"
                                        class="form-check-input"
                                        onchange="toggleDewormingDate()"
                                    />
                                    <label for="dewormingYes" class="form-check-label">Yes</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input
                                        type="radio"
                                        name="deworming"
                                        value="No"
                                        id="dewormingNo"
                                        class="form-check-input"
                                        onchange="toggleDewormingDate()"
                                    />
                                    <label for="dewormingNo" class="form-check-label">No</label>
                                </div>
                            </div>

                            <div class="mb-3" id="dewormingDateSection" style="display: none;">
                                <label for="dewormingDate" class="form-label">Date of Purchasing</label>
                                <input type="date" name="dewormingDate" id="dewormingDate" class="form-control" />
                            </div>

                            <div class="mb-3">
                                <label for="description" class="form-label">Description</label>
                                <textarea
                                    name="description"
                                    class="form-control"
                                    id="description"
                                    placeholder="Description"
                                    rows="4"
                                    required
                                ></textarea>
                            </div>

                            <div class="text-center">
                                <button type="submit" class="btn btn-success btn-lg">Add Plant</button>
                                <a href="/welcome" class="btn btn-secondary btn-lg">Back</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        function toggleDewormingDate() {
            const isYes = document.getElementById("dewormingYes").checked;
            const dateSection = document.getElementById("dewormingDateSection");
            dateSection.style.display = isYes ? "block" : "none";
            if (!isYes) document.getElementById("dewormingDate").value = "";
        }

        function checkDuplicateBreed() {
            const inputVal = document.getElementById("breed").value.toLowerCase();
            const options = document.querySelectorAll("#breedList option");
            for (let option of options) {
                if (option.value.toLowerCase() === inputVal) {
                    document.getElementById("breedWarning").style.display = "block";
                    return false;
                }
            }
            document.getElementById("breedWarning").style.display = "none";
            return true;
        }

        document.getElementById("breed").addEventListener("input", function () {
            const inputVal = this.value.toLowerCase();
            const options = document.querySelectorAll("#breedList option");
            let exists = false;
            options.forEach((option) => {
                if (option.value.toLowerCase() === inputVal) {
                    exists = true;
                }
            });
            document.getElementById("breedWarning").style.display = exists ? "block" : "none";

            // Fetch subplants dynamically
            let encodedVal = encodeURIComponent(this.value);
            fetch("/subplants/byPlantName?name=" + encodedVal)
                .then((res) => res.json())
                .then((data) => {
                    const list = document.getElementById("subBreedList");
                    list.innerHTML = "";
                    data.forEach((sp) => {
                        const opt = document.createElement("option");
                        opt.value = sp.subBreed; // <-- UPDATED here: Adjust if your field is named differently
                        list.appendChild(opt);
                    });
                })
                .catch((error) => {
                    console.error("Error fetching subplants:", error);
                });
        });
    </script>

    <footer class="bg-dark text-white text-center py-3 mt-5">
        <p>&copy; 2024 Plant Management App. All Rights Reserved.</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
