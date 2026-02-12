// script.js - Grave Locator (full working version)

const markersDiv       = document.getElementById("markers");
const nameEl           = document.getElementById("name");
const sectionEl        = document.getElementById("section");
const lotEl            = document.getElementById("lot");
const statusEl         = document.getElementById("status");
const photoCont        = document.getElementById("photoContainer");
const photoImg         = document.getElementById("gravePhoto");
const actionBtns       = document.getElementById("actionButtons");
const addBtn           = document.getElementById("addBtn");
const deleteBtn        = document.getElementById("deleteBtn");
const reserveBtn       = document.getElementById("reserveBtn");
const removeReserveBtn = document.getElementById("removeReserveBtn");

let currentGrave = null;
let currentDot   = null;

// Load graves from database
fetch("fetch_graves.php")
    .then(res => {
        if (!res.ok) throw new Error("Failed to load graves");
        return res.json();
    })
    .then(graves => {
        graves.forEach(grave => {
            const dot = document.createElement("div");
            dot.className = `marker ${grave.status || 'available'}`;
            dot.style.left = grave.x_coord + "px";
            dot.style.top  = grave.y_coord + "px";
            dot.dataset.id = grave.id;
            dot.title = grave.name || "Empty (" + (grave.status || "available") + ")";

            dot.addEventListener("click", () => {
                currentGrave = grave;
                currentDot = dot;
                showGraveInfo(grave, dot);
            });

            markersDiv.appendChild(dot);
        });
    })
    .catch(err => {
        console.error("Load error:", err);
        alert("Cannot load the map. Check fetch_graves.php");
    });

// Show grave info + buttons
function showGraveInfo(grave, dot) {
    document.querySelectorAll(".marker").forEach(m => m.classList.remove("active"));
    dot.classList.add("active");

    nameEl.textContent    = grave.name    || "—";
    sectionEl.textContent = grave.section || "—";
    lotEl.textContent     = grave.lot_number || "—";
    statusEl.textContent  = grave.status ? 
        grave.status.charAt(0).toUpperCase() + grave.status.slice(1) : 
        "Available";

    // Photo only for Juan Dela Cruz
    if (grave.name === "Juan Dela Cruz") {
        photoImg.src = "renniel.jpg";
        photoImg.alt = "Juan Dela Cruz";
        photoCont.style.display = "block";
    } else {
        photoCont.style.display = "none";
    }

    actionBtns.style.display = "block";

    addBtn.style.display = "inline-block";

    if (grave.status === "available") {
        deleteBtn.style.display = "none";
        reserveBtn.style.display = "inline-block";
        removeReserveBtn.style.display = "none";
    } else if (grave.status === "reserved") {
        deleteBtn.style.display = "none";
        reserveBtn.style.display = "none";
        removeReserveBtn.style.display = "inline-block";
    } else {
        deleteBtn.style.display = "inline-block";
        reserveBtn.style.display = "none";
        removeReserveBtn.style.display = "none";
    }
}

// Add person → dot turns red
function addNewPerson() {
    if (!currentGrave) return alert("Select a dot first");

    const name = prompt("Full name of deceased:");
    if (!name) return;

    if (currentDot) {
        currentDot.className = "marker occupied";
        currentDot.title = name + " (occupied)";
    }

    nameEl.textContent = name;
    statusEl.textContent = "Occupied";

    addBtn.style.display = "inline-block";
    deleteBtn.style.display = "inline-block";
    reserveBtn.style.display = "none";
    removeReserveBtn.style.display = "none";

    currentGrave.name = name;
    currentGrave.status = "occupied";
}

// Delete person → dot turns green
function deletePerson() {
    if (!currentGrave || currentGrave.status !== "occupied") return alert("No occupied grave selected");

    if (!confirm(`Delete ${currentGrave.name}? Dot stays but turns green.`)) return;

    if (currentDot) {
        currentDot.className = "marker available";
        currentDot.title = "Empty (available)";
    }

    nameEl.textContent = "Available";
    statusEl.textContent = "Available";

    addBtn.style.display = "inline-block";
    deleteBtn.style.display = "none";
    reserveBtn.style.display = "inline-block";
    removeReserveBtn.style.display = "none";

    currentGrave.name = null;
    currentGrave.status = "available";
}

// Reserve niche → dot turns orange
function reserveNiche() {
    if (!currentGrave || currentGrave.status !== "available") return;

    if (!confirm("Reserve this niche? Dot turns orange.")) return;

    if (currentDot) {
        currentDot.className = "marker reserved";
        currentDot.title = "Reserved";
    }

    nameEl.textContent = "Reserved";
    statusEl.textContent = "Reserved";

    addBtn.style.display = "inline-block";
    deleteBtn.style.display = "none";
    reserveBtn.style.display = "none";
    removeReserveBtn.style.display = "inline-block";

    currentGrave.status = "reserved";
}

// Remove reservation → dot turns green
function removeReservation() {
    if (!currentGrave || currentGrave.status !== "reserved") return;

    if (!confirm("Remove reservation? Dot turns green.")) return;

    if (currentDot) {
        currentDot.className = "marker available";
        currentDot.title = "Empty (available)";
    }

    nameEl.textContent = "Available";
    statusEl.textContent = "Available";

    addBtn.style.display = "inline-block";
    deleteBtn.style.display = "none";
    reserveBtn.style.display = "inline-block";
    removeReserveBtn.style.display = "none";

    currentGrave.status = "available";
}

// Search - finds grave and highlights dot
function searchGrave() {
    const name = document.getElementById("searchInput").value.trim();
    if (!name) return alert("Please enter a name");

    fetch(`search_grave.php?name=${encodeURIComponent(name)}`)
        .then(res => {
            if (!res.ok) throw new Error("Search failed");
            return res.json();
        })
        .then(grave => {
            if (!grave || !grave.id) {
                alert("No grave found with that name");
                return;
            }

            // Remove active from all dots
            document.querySelectorAll(".marker").forEach(m => m.classList.remove("active"));

            // Find and highlight the matching dot
            const dot = document.querySelector(`.marker[data-id="${grave.id}"]`);
            if (dot) {
                dot.classList.add("active");
                dot.scrollIntoView({ behavior: "smooth", block: "center" });

                // Show info panel
                currentGrave = grave;
                currentDot = dot;
                showGraveInfo(grave, dot);
            } else {
                alert("Found in database but dot not visible on map");
            }
        })
        .catch(err => {
            console.error("Search error:", err);
            alert("Search failed – check console (F12)");
        });
}