var onWall = instance_position(x + 16, y + 16, o20_Wall);

if (onWall)
    yShift = -12;
else
    yShift = -4;

scrFlicker(id, -1, 12, 6, x, y + yShift, 1, 1, 0);

with (o20_Game)
{
    if (other.controller == 0)
    {
        if (traversing[0])
            draw_sprite(s20_HunterTraverse, poweredUp[0], other.x, other.y + other.yShift);
        
        if (aiming[0])
            draw_sprite(s20_HunterAim, o20_Game.poweredUp[0], other.x, other.y + other.yShift);
    }
    else if (other.controller == 1)
    {
        if (traversing[1])
            draw_sprite(s20_HunterTraverse2, poweredUp[1], other.x, other.y + other.yShift);
        
        if (aiming[1])
            draw_sprite(s20_HunterAim2, o20_Game.poweredUp[1], other.x, other.y + other.yShift);
    }
}
