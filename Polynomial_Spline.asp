<%@ Language="VBScript" %>
<%
Option Explicit

Dim nx(4), ny(4), rx(4), ry(4)
Dim tension, i

'====================
' SAFE NUMBER FUNCTION
'====================
Function SafeNumber(val, def)
    Dim s
    s = Trim(CStr(val))
    s = Replace(s, ",", ".")
    If s = "" Then
        SafeNumber = def
    ElseIf IsNumeric(s) Then
        SafeNumber = CDbl(s)
    Else
        SafeNumber = def
    End If
End Function

'====================
' INPUT / DEFAULT
'====================
tension = SafeNumber(Request("tension"), -0.5)

nx(1)=50  : ny(1)=200
nx(2)=200 : ny(2)=50
nx(3)=350 : ny(3)=200
nx(4)=500 : ny(4)=50

For i=1 To 4
    nx(i) = SafeNumber(Request("x"&i), nx(i))
    ny(i) = SafeNumber(Request("y"&i), ny(i))
Next

'====================
' CARDINAL TANGENTS
'====================
rx(1)=0.5*(1-tension)*(nx(2)-nx(1))
ry(1)=0.5*(1-tension)*(ny(2)-ny(1))

rx(2)=0.5*(1-tension)*(nx(3)-nx(1))
ry(2)=0.5*(1-tension)*(ny(3)-ny(1))

rx(3)=0.5*(1-tension)*(nx(4)-nx(2))
ry(3)=0.5*(1-tension)*(ny(4)-ny(2))

rx(4)=0.5*(1-tension)*(nx(4)-nx(3))
ry(4)=0.5*(1-tension)*(ny(4)-ny(3))
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="windows-1254">
<title>Polynomial Cardinal Spline</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<form method="post">
<div class="container">

<!-- CONTROL PANEL -->
<div class="panel">
<h2>Spline Control</h2>

Tension<br>
<input type="text" name="tension" value="<%=tension%>"><br><br>

<% For i=1 To 4 %>
<b>P<%=i%></b><br>
x <input type="text" name="x<%=i%>" value="<%=nx(i)%>">
y <input type="text" name="y<%=i%>" value="<%=ny(i)%>"><br><br>
<% Next %>

<button type="submit">ReDraw Curve</button>
</div>

<!-- CANVAS -->
<div class="canvas-box">
<canvas id="cnv" width="800" height="500"></canvas>
</div>

</div>
</form>

<script>
const canvas = document.getElementById("cnv");
const ctx = canvas.getContext("2d");
ctx.clearRect(0,0,canvas.width,canvas.height);

// Control points
const P = [
  {x:<%=nx(1)%>, y:<%=ny(1)%>},
  {x:<%=nx(2)%>, y:<%=ny(2)%>},
  {x:<%=nx(3)%>, y:<%=ny(3)%>},
  {x:<%=nx(4)%>, y:<%=ny(4)%>}
];

// Tangents
const R = [
  {x:<%=rx(1)%>, y:<%=ry(1)%>},
  {x:<%=rx(2)%>, y:<%=ry(2)%>},
  {x:<%=rx(3)%>, y:<%=ry(3)%>},
  {x:<%=rx(4)%>, y:<%=ry(4)%>}
];

// 🎨 Color mapping (SAFE)
let tension = <%=tension%>;
let tClamped = Math.max(-10, Math.min(10, tension));
let hue = 280 - (tClamped + 10) * 14;
ctx.fillStyle = `hsl(${hue},90%,50%)`;

// Hermite spline
for(let i=0;i<3;i++){
  for(let t=0;t<=1.0001;t+=0.02){

    let t2=t*t, t3=t2*t;
    let h00=2*t3-3*t2+1;
    let h10=t3-2*t2+t;
    let h01=-2*t3+3*t2;
    let h11=t3-t2;

    let x =
      h00*P[i].x +
      h01*P[i+1].x +
      h10*R[i].x +
      h11*R[i+1].x;

    let y =
      h00*P[i].y +
      h01*P[i+1].y +
      h10*R[i].y +
      h11*R[i+1].y;

    ctx.beginPath();
    ctx.arc(x,y,2,0,Math.PI*2);
    ctx.fill();
  }
}

// Control points
ctx.fillStyle="black";
ctx.font="bold 14px Arial";
P.forEach((p,i)=>{
  ctx.beginPath();
  ctx.arc(p.x,p.y,6,0,Math.PI*2);
  ctx.fill();
  ctx.fillText(i+1,p.x+10,p.y-10);
});
</script>

</body>
</html>
