if (!verify(dad))
    exit;

y -= ((y - dad.y) * 0.05);
var xGoal = dad.x + xOff;

if (abs(x - xGoal) > 1)
    x -= ((x - xGoal) * 0.08);
else
    x = xGoal;

scr08_perspective();
