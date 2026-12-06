draw_sprite(s13_HorseShadow, 0, x, y);
animationTimer++;

if (animationTimer >= 8)
{
    animationTimer = 0;
    
    if (rideFrame == RIDE_FRAME_1)
        rideFrame = RIDE_FRAME_2;
    else
        rideFrame = RIDE_FRAME_1;
}

draw_self();

if (objectSprite != -4)
    draw_sprite(objectSprite, 0, x + 16, y + 4);

for (var i = 0; i < 3; i++)
{
    if (riderSprite[i] != -4)
        draw_sprite(riderSprite[i], rideFrame, (x + 40) - (8 * i), y + 24);
}
