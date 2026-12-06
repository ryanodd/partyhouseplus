lerptime++;
x = lerp(xstart, destx, min(lerptime / 40, 1));
y = lerp(ystart, desty, min(lerptime / 40, 1)) + lengthdir_y(8, min(lerptime * 4, 180));

if (alarm[0] < 20 && (alarm[0] % 2) == 0)
    visible = !visible;

depth = -100;
