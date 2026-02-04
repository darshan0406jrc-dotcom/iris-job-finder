<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Iris Job Finder - Tamil Nadu</title>

<link rel="stylesheet"
 href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

<style>
body{
  font-family: Arial, sans-serif;
  background:#f4f6f8;
}
.container{
  max-width:900px;
  margin:20px auto;
  background:#fff;
  padding:20px;
  border-radius:8px;
}
label{font-weight:bold;}
input,select,textarea{
  width:100%;
  padding:8px;
  margin-bottom:10px;
}
textarea{resize:none;}
#map{
  height:280px;
  margin-top:10px;
  border:1px solid #ccc;
}
.discount{
  color:green;
  font-weight:bold;
}
button{
  width:100%;
  padding:10px;
  background:#007bff;
  color:#fff;
  border:none;
  font-size:16px;
  border-radius:5px;
}
</style>
</head>

<body>

<div class="container">
<h2>Iris Job Finder (Tamil Nadu)</h2>

<form action="result.jsp" method="post">

<label>Name</label>
<input type="text" name="name" required>

<label>Role</label>
<select name="role" id="role" onchange="toggleDescription()" required>
  <option value="">-- Select Role --</option>
  <option value="Client">Client</option>
  <option value="Employee">Employee</option>
</select>

<label>District</label>
<select name="district" id="district" onchange="moveToDistrict()" required>
  <option value="">-- Select District --</option>
  <option>Ariyalur</option>
  <option>Chengalpattu</option>
  <option>Chennai</option>
  <option>Coimbatore</option>
  <option>Cuddalore</option>
  <option>Dharmapuri</option>
  <option>Dindigul</option>
  <option>Erode</option>
  <option>Kallakurichi</option>
  <option>Kanchipuram</option>
  <option>Kanyakumari</option>
  <option>Karur</option>
  <option>Krishnagiri</option>
  <option>Madurai</option>
  <option>Mayiladuthurai</option>
  <option>Nagapattinam</option>
  <option>Namakkal</option>
  <option>Nilgiris</option>
  <option>Perambalur</option>
  <option>Pudukkottai</option>
  <option>Ramanathapuram</option>
  <option>Ranipet</option>
  <option>Salem</option>
  <option>Sivagangai</option>
  <option>Tenkasi</option>
  <option>Thanjavur</option>
  <option>Theni</option>
  <option>Thoothukudi</option>
  <option>Tiruchirappalli</option>
  <option>Tirunelveli</option>
  <option>Tirupathur</option>
  <option>Tiruppur</option>
  <option>Tiruvallur</option>
  <option>Tiruvannamalai</option>
  <option>Tiruvarur</option>
  <option>Vellore</option>
  <option>Viluppuram</option>
  <option>Virudhunagar</option>
</select>

<label>Skill</label>
<select name="skill" id="skill" onchange="setWage()" required>
  <option value="">-- Select Skill --</option>
  <option value="Electrician">Electrician</option>
  <option value="Plumber">Plumber</option>
  <option value="Carpenter">Carpenter</option>
  <option value="Delivery">Delivery</option>
  <option value="HTML">HTML</option>
  <option value="CSS">CSS</option>
  <option value="Java">Java</option>
</select>

<label>Daily Wage (₹)</label>
<input type="text" name="wage" id="wage" readonly>

<p class="discount">10% discount applied for all users</p>

<!-- Job description (Client only) -->
<div id="jobBox">
  <label>Job Description</label>
  <textarea name="jobDesc" rows="3"></textarea>
</div>

<!-- Employee description (Employee only) -->
<div id="empBox" style="display:none;">
  <label>Employee Description</label>
  <textarea name="empDesc" rows="3"></textarea>
</div>

<label>Location (10 km radius)</label>
<div id="map"></div>

<br>
<button type="submit">Submit</button>

</form>
</div>

<script>
/* Toggle job / employee description */
function toggleDescription(){
  const role=document.getElementById("role").value;
  document.getElementById("jobBox").style.display =
    role==="Client" ? "block" : "none";
  document.getElementById("empBox").style.display =
    role==="Employee" ? "block" : "none";
}

/* Wage calculation */
function setWage(){
  let skill=document.getElementById("skill").value;
  let wage=0;
  if(skill==="Electrician") wage=800;
  if(skill==="Plumber") wage=700;
  if(skill==="Carpenter") wage=750;
  if(skill==="Delivery") wage=600;
  if(skill==="HTML") wage=900;
  if(skill==="CSS") wage=850;
  if(skill==="Java") wage=1200;
  document.getElementById("wage").value=wage;
}

/* Map setup */
var map=L.map('map').setView([11.1271,78.6569],7);
L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png')
.addTo(map);

var marker=L.marker([11.1271,78.6569]).addTo(map);
var circle=L.circle([11.1271,78.6569],{
  radius:10000,color:'blue',fillOpacity:0.3
}).addTo(map);

/* District coordinates */
const districtCoords={
  Ariyalur:[11.1401,79.0786],
  Chengalpattu:[12.6844,79.9836],
  Chennai:[13.0827,80.2707],
  Coimbatore:[11.0168,76.9558],
  Cuddalore:[11.7480,79.7714],
  Dharmapuri:[12.1211,78.1582],
  Dindigul:[10.3624,77.9695],
  Erode:[11.3410,77.7172],
  Kallakurichi:[11.7404,78.9624],
  Kanchipuram:[12.8342,79.7036],
  Kanyakumari:[8.0883,77.5385],
  Karur:[10.9601,78.0766],
  Krishnagiri:[12.5186,78.2137],
  Madurai:[9.9252,78.1198],
  Mayiladuthurai:[11.1035,79.6550],
  Nagapattinam:[10.7656,79.8424],
  Namakkal:[11.2194,78.1677],
  Nilgiris:[11.4064,76.6932],
  Perambalur:[11.2342,78.8800],
  Pudukkottai:[10.3813,78.8214],
  Ramanathapuram:[9.3716,78.8308],
  Ranipet:[12.9249,79.3330],
  Salem:[11.6643,78.1460],
  Sivagangai:[9.8433,78.4809],
  Tenkasi:[8.9590,77.3152],
  Thanjavur:[10.7867,79.1378],
  Theni:[10.0104,77.4768],
  Thoothukudi:[8.7642,78.1348],
  Tiruchirappalli:[10.7905,78.7047],
  Tirunelveli:[8.7139,77.7567],
  Tirupathur:[12.4960,78.5732],
  Tiruppur:[11.1085,77.3411],
  Tiruvallur:[13.1439,79.9083],
  Tiruvannamalai:[12.2253,79.0747],
  Tiruvarur:[10.7727,79.6368],
  Vellore:[12.9165,79.1325],
  Viluppuram:[11.9401,79.4861],
  Virudhunagar:[9.5680,77.9624]
};

/* Move map on district change */
function moveToDistrict(){
  let d=document.getElementById("district").value;
  if(!d) return;
  let c=districtCoords[d];
  map.setView(c,11);
  marker.setLatLng(c);
  circle.setLatLng(c);
}
</script>

</body>
</html>