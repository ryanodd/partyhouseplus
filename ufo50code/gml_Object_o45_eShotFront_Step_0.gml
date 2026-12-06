if (target == -4)
{
    z = 24;
    
    if (y <= (camera_get_view_y(view_get_camera(0)) + 80))
        z = 72;
    
    zstart = z;
    targetX = ((o45__pEngle.x + randSpace(16)) div 16) * 16;
    targetY = (((o45__pEngle.y - 20) + randSpace(16)) div 12) * 12;
    targetX = clamp(targetX, xstart - 96, xstart + 96);
    targetZ = o45__pEngle.y - targetY;
    target = instance_create(targetX, targetY, o45_eCrosshair);
    exit;
}

x = round(lerp(xstart, targetX, lerpamt));
y = round(lerp(ystart, targetY, lerpamt));
z = round(lerp(zstart, targetZ, lerpamt));
var _lerpprev = lerpamt;

if (lerpamt < 1)
{
    lerpamt = approach(lerpamt, 1, 0.01 * bulletSpeed);
}
else
{
    lerpamt = approach(lerpamt, 2, 0.01 * bulletSpeed);
    depth = -20;
    visible = !visible;
}

if (lerpamt > 0.5)
    image_index = 3 + (image_index % 3);
else if (lerpamt > 0.25)
    image_index = 2 + (image_index % 3);
else
    image_index %= 3;

if (lerpamt == 1)
{
    var _dest = false;
    
    with (instance_place(x, y, o45__pEngle))
    {
        if (o45__Game.hp > 0 && o45__Game.state != -99)
            _dest = true;
        else
            break;
        
        if (o45__Game.hp > 0 && (invincibility == 0 || !other.can_dodge))
        {
            with (o45__Game)
                scrSfx(soundPlayerDamage, 50);
            
            o45__Game.hp = max(o45__Game.hp - 1, 0);
            combo = 0;
            comboCount = 0;
            invincibility = 50;
            blink = 50;
            alarm[11] = 1;
        }
    }
    
    with (target)
        instance_destroy();
    
    if (_dest)
    {
        instance_create(targetX, targetY, oFX_WhiteBall);
        instance_destroy();
    }
}

bulletSpeed += accelerate;

if (lerpamt >= 1.1)
{
    with (instance_create(targetX, targetY, oFX_WhiteBall))
        image_blend = global.palette[2];
    
    instance_destroy();
}
