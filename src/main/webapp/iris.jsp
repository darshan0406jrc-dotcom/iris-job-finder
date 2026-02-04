<!DOCTYPE html>
<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
<title>Iris Job Finder - Tamil Nadu</title>

<!-- Leaflet CSS -->
<link rel="stylesheet"
 href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>

<!-- Leaflet JS -->
<script
 src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

<link rel="stylesheet" href="style.css">
</head>

<body>

<div class="container">
  <h2>Iris Job Finder (Tamil Nadu)</h2>

  <form action="hello" method="post">

    <label>Role</label>
    <select name="role" onchange="toggleRole(this.value)">
      <option value="">-- Select --</option>
      <option value="employee">Employee</option>
      <option value="client">Client</option>
    </select>

    <label>Name</label>
    <input type="text" name="name" required>

    <label>Location</label>
    <select name="location" onchange="updateMap(this.value)">
      <option value="chennai">Chennai</option>
      <option value="coimbatore">Coimbatore</option>
      <option value="madurai">Madurai</option>
      <option value="trichy">Trichy</option>
      <option value="salem">Salem</option>
      <option value="tirunelveli">Tirunelveli</option>
    </select>

    <!-- EMPLOYEE -->
    <div id="employeeFields" class="hidden">
      <label>Experience Level</label>
      <select name="level">
        <option value="Beginner">Beginner</option>
        <option value="Experienced">Experienced</option>
      </select>

      <label>Skills</label>
      <div class="skills">
        <label><input type="checkbox" name="skills" value="Java"> Java</label>
        <label><input type="checkbox" name="skills" value="HTML"> HTML</label>
        <label><input type="checkbox" name="skills" value="CSS"> CSS</label>
        <label><input type="checkbox" name="skills" value="JavaScript"> JavaScript</label>
        <label><input type="checkbox" name="skills" value="Electrician"> Electrician</label>
        <label><input type="checkbox" name="skills" value="Plumber"> Plumber</label>
        <label><input type="checkbox" name="skills" value="Carpenter"> Carpenter</label>
        <label><input type="checkbox" name="skills" value="Welding"> Welding</label>
      </div>

      <label>Employee Description</label>
      <textarea name="empDesc" placeholder="Describe your skills"></textarea>
    </div>

    <!-- CLIENT -->
    <div id="clientFields" class="hidden">
      <label>Company Name</label>
      <input type="text" name="company">

      <label>Job Description</label>
      <textarea name="jobDesc"></textarea>
    </div>

    <button type="submit">Find Jobs</button>
  </form>

  <h3>Nearby Jobs (10 km radius)</h3>
  <div id="map"></div>

  <p class="discount">🎉 10% discount for your first 3 jobs!</p>
</div>

<script>
/* Toggle Employee / Client */
function toggleRole(role) {
  document.getElementById("employeeFields").style.display =
    role === "employee" ? "block" : "none";
  document.getElementById("clientFields").style.display =
    role === "client" ? "block" : "none";
}

/* Tamil Nadu Map */
const bounds = [
  [8.0, 76.0],
  [13.6, 80.4]
];

const map = L.map('map', {
  center: [11.1271, 78.6569],
  zoom: 7,
  minZoom: 7,
  maxZoom: 10,
  maxBounds: bounds,
  maxBoundsViscosity: 1.0
});

L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
  attribution: '© OpenStreetMap contributors'
}).addTo(map);

const coords = {
  chennai: [13.0827, 80.2707],
  coimbatore: [11.0168, 76.9558],
  madurai: [9.9252, 78.1198],
  trichy: [10.7905, 78.7047],
  salem: [11.6643, 78.1460],
  tirunelveli: [8.7139, 77.7567]
};

let marker = L.marker(coords.chennai).addTo(map);
let circle = L.circle(coords.chennai, {
  radius: 10000,
  color: 'blue',
  fillOpacity: 0.2
}).addTo(map);

function updateMap(city) {
  const loc = coords[city];
  map.setView(loc, 8);
  marker.setLatLng(loc);
  circle.setLatLng(loc);
}
</script>

</body>
</html>










