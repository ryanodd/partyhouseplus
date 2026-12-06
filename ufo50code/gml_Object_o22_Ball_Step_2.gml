if (stopped > 0)
{
    stopped--;
    x = xprevious;
    y = yprevious;
}

if (invisCount > 0)
{
    if (invisCount == 15)
        scrSfx(sfx_slip00, 62);
    
    if ((invisCount % 12) == 0)
        instance_create(x, y, oFX_CloudPuff);
}

if (flameCount > 0)
{
    sprite_index = s22_BallFire;
}
else if (spinActive && abs(spin) > 0 && alarm[1] == -1 && alarm[2] == -1 && speed > 2)
{
    sprite_index = s22_BallSpin;
    image_speed = 0.1;
}
else
{
    sprite_index = s22_Ball;
}

depth = (camera_get_view_y(view_get_camera(0)) + 216) - y;

if (combo > 4 && invisCount < 10 && !instance_exists(o22_BallFake))
{
    for (var i = 0; i < 10; i++)
    {
        var trail = instance_create(lerp(xprevious, x, i / 10), lerp(yprevious, y, i / 10) - z, oFX_TimedSprite);
        
        with (trail)
        {
            sprite_index = other.sprite_index;
            depth = other.depth + 15;
            image_speed = 0.2;
            flicker = 0;
            alarm[0] = 2;
            matteCol = global.palette[4];
        }
    }
}

if (flameCount > 0 && invisCount < 10 && !instance_exists(o22_BallFake))
{
    for (var i = 0; i < 10; i++)
    {
        var trail = instance_create(lerp(xprevious, x, i / 10), lerp(yprevious, y, i / 10) - z, oFX_TimedSprite);
        
        with (trail)
        {
            sprite_index = other.sprite_index;
            depth = other.depth + 16;
            image_speed = 0.2;
            flicker = 0;
            alarm[0] = 3;
            matteCol = global.palette[2];
        }
    }
}
