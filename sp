<!DOCTYPE html>
<html>
<head>
<title>Spin Wheel</title>

<style>

body{
font-family: Arial;
text-align:center;
background:#f2f2f2;
}

#wheelContainer{
position:relative;
width:400px;
margin:auto;
}

canvas{
margin-top:40px;
}

#pointer{
width:0;
height:0;
border-left:15px solid transparent;
border-right:15px solid transparent;
border-bottom:30px solid red;
position:absolute;
left:50%;
transform:translateX(-50%);
top:10px;
}

button{
padding:12px 25px;
font-size:18px;
background:#28a745;
color:white;
border:none;
cursor:pointer;
border-radius:5px;
}

button:disabled{
background:gray;
cursor:not-allowed;
}

#result{
margin-top:20px;
font-size:24px;
font-weight:bold;
}

</style>
</head>

<body>

<h1>Lucky Spin Wheel</h1>

<div id="wheelContainer">
<div id="pointer"></div>
<canvas id="wheel" width="400" height="400"></canvas>
</div>

<br><br>

<button id="spinBtn">SPIN</button>

<div id="result"></div>

<script>

const canvas = document.getElementById("wheel");
const ctx = canvas.getContext("2d");
const spinBtn = document.getElementById("spinBtn");

const options = [
"5% Discount",
"7% Discount",
"10% Discount",
"15% Discount",
"20% Discount",
"Better Luck Next Time"
];

const colors = [
"#ff6384",
"#36a2eb",
"#ffcd56",
"#4bc0c0",
"#9966ff",
"#ff9f40"
];

let startAngle = 0;
let spinVelocity = 0;

const arc = 2*Math.PI/options.length;

function drawWheel(){

ctx.clearRect(0,0,400,400);

for(let i=0;i<options.length;i++){

let angle=startAngle+i*arc;

ctx.beginPath();
ctx.fillStyle=colors[i];
ctx.moveTo(200,200);
ctx.arc(200,200,200,angle,angle+arc);
ctx.fill();

ctx.save();

ctx.fillStyle="black";
ctx.textAlign="center";
ctx.font="14px Arial";

ctx.translate(200,200);
ctx.rotate(angle+arc/2);

ctx.fillText(options[i],110,5);

ctx.restore();

}

}

drawWheel();

spinBtn.onclick=function(){

spinBtn.disabled=true;
document.getElementById("result").innerHTML="Spinning...";

spinVelocity=Math.random()*0.4+0.35;

let spinTime=0;
let spinTimeTotal=12000;

function rotate(){

spinTime+=30;

if(spinTime>=spinTimeTotal){

stopWheel();
return;

}

let spinAngle=spinVelocity*(1-spinTime/spinTimeTotal);

startAngle+=spinAngle;

drawWheel();

requestAnimationFrame(rotate);

}

rotate();

};

function stopWheel(){

spinBtn.disabled=false;

startAngle=startAngle%(2*Math.PI);

let degrees=startAngle*180/Math.PI+90;

let arcd=360/options.length;

let index=Math.floor((360-degrees%360)/arcd);

document.getElementById("result").innerHTML=
"Result: "+options[index];

}

</script>

</body>
</html>
