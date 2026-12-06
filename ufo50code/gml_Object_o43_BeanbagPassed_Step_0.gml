if (verify(target))
    move_towards_point(target.x, target.y + 8, speed);

if (x <= -32 || x >= 416 || y <= -32 || y >= 248)
    instance_destroy();

timer++;

if (isVortexed)
{
}
else if ((timer % 3) == 0)
{
    var vortex = instance_create(x, y - 12, oEffect);
    
    if (verify(passer) && verify(vortex))
    {
        if (passer.team == 1)
            vortex.sprite_index = s43_PassTrailRed;
        
        if (passer.team == 2)
            vortex.sprite_index = s43_PassTrailBlue;
        
        vortex.image_speed = 0.5;
    }
}
