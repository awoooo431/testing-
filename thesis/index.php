<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Offline Cemetery Grave Locator System</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <h2>Offline Cemetery Grave Locator System</h2>

    <div class="search-area">
        <input type="text" id="searchInput" placeholder="Enter deceased name">
        <button onclick="searchGrave()">Search</button>
    </div>

    <div class="container">
        <div class="map-container">
            <img src="cemetery_map.jpg" id="cemeteryMap" alt="Cemetery Map">
            <div id="markers"></div>
        </div>

        <div class="info-panel">
            <h3>Grave Information</h3>

            <div id="photoContainer" style="margin-bottom:15px; min-height:220px; background:#f1f5f9; border-radius:8px; overflow:hidden; display:none; text-align:center;">
                <img id="gravePhoto" style="max-width:100%; max-height:220px; object-fit:contain;" alt="Person Photo">
            </div>

            <p><strong>Name:</strong> <span id="name">—</span></p>
            <p><strong>Section:</strong> <span id="section">—</span></p>
            <p><strong>Lot:</strong> <span id="lot">—</span></p>

            <div id="actionButtons" style="margin-top:20px; display:none;">
                <button id="addBtn" onclick="addNewPerson()" style="background:#3b82f6; color:white; padding:10px 16px; border:none; border-radius:6px; cursor:pointer;">
                    + Add Person
                </button>
                <button id="deleteBtn" onclick="deletePerson()" style="background:#ef4444; color:white; padding:10px 16px; border:none; border-radius:6px; cursor:pointer; margin-left:10px; display:none;">
                    Delete Person
                </button>
                <button id="reserveBtn" onclick="reserveNiche()" style="background:#f59e0b; color:white; padding:10px 16px; border:none; border-radius:6px; cursor:pointer; margin-left:10px; display:none;">
                    Reserve Niche
                </button>
                <button id="removeReserveBtn" onclick="removeReservation()" style="background:#f59e0b; color:white; padding:10px 16px; border:none; border-radius:6px; cursor:pointer; margin-left:10px; display:none;">
                    Remove Reservation
                </button>
            </div>
        </div>
    </div>

    <script src="script.js"></script>
</body>
</html>