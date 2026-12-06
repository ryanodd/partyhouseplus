var flickerColor = false;

if (timer >= (TIME_TO_FIRE - 48))
{
    isFlickering = false;
    image_index = imageIndexBase + (floor((timer + 2) / 8) % 2);
}
else
{
    isFlickering = false;
    image_index = imageIndexBase;
}

var xShift = 0;
var yShift = 0;

if (dir == 1)
    yShift = 16;

if (dir == 2)
{
    xShift = 16;
    yShift = 16;
}

if (dir == 3)
    xShift = 16;

draw_sprite_ext(sprite_index, image_index, x + xShift, y + yShift, 1, 1, dir * 90, c_white, 1);
