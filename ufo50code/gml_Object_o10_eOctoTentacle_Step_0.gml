miscCount += 1;
appearTime = max(appearTime, 0);

if (miscCount < 130)
{
    if (appearTime < 64 && (appearTime % 8) == 0)
    {
        with (instance_create(xstart - lengthdir_x(8, image_angle), ystart - lengthdir_y(8, image_angle), oFX_CloudPuff))
        {
            direction = scrRandom(360);
            speed = 1;
            image_speed = 0.4;
        }
    }
    
    if (!position_meeting(xstart + lengthdir_x(appearTime + 8, image_angle), ystart + lengthdir_y(appearTime + 8, image_angle), obj_floor))
        appearTime = min(appearTime + 0.5, 64);
    else
        miscCount = 130;
}
else if (miscCount > 128 && (scrDistToPlayer() > 128 || appearTime < 64 || miscCount > 400))
{
    appearTime = max(appearTime - 1, 0);
    
    if (hp <= 0)
        appearTime = max(appearTime - 5, 0);
    
    if (appearTime == 0)
        instance_destroy();
}

x = xstart + lengthdir_x(((appearTime - 64) div 8) * 8, image_angle);
y = ystart + lengthdir_y(((appearTime - 64) div 8) * 8, image_angle);

if (((appearTime div 8) % 2) == 0)
    image_yscale = -1;
else
    image_yscale = 1;

if (hp <= 0)
{
    if (miscCount < 400)
    {
        for (var i = 1; i < appearTime; i += 10)
        {
            var fx = instance_create(round(xstart + lengthdir_x(i, image_angle)) + scrRandomRange(-4, 4), round(ystart + lengthdir_y(i, image_angle)) + scrRandomRange(-4, 4), oFX_Delay);
            fx.alarm[0] = clamp((appearTime / 4) - (i / 4), 1, 32);
            fx.createSpr = sFX_WhiteBall;
        }
        
        miscCount = 400;
    }
}
