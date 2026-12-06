event_inherited();

if (photoed)
    exit;

if (state < 0)
    exit;

tAim--;
tShoot--;

if (tAim <= 0)
{
    tAim = 20;
    var pp = scr46_ClosestPlayer(x, y);
    
    if (verify(pp))
    {
        var aimTest = point_direction(x, y, pp.x, pp.y);
        
        if (aimTest > 270)
            aimTest = 70;
        
        aimTest = round(aimTest / 20) * 20;
        aimTest = clamp(aimTest, 70, 110);
        
        if (aimTest < aim)
            aim -= 20;
        else if (aimTest > aim)
            aim += 20;
        
        if (aim == 110)
            image_index = 0;
        else if (aim == 90)
            image_index = 1;
        else
            image_index = 2;
    }
}

if (tShoot <= 0)
{
    tShoot = 100;
    
    if (!place_meeting(x, y - 1, oBlockPar))
    {
        if (verify(o46_Mas))
            scrSfx(o46_Mas.soundTrainShot, 45);
        
        var xb = x + lengthdir_x(12, aim);
        var yb = y + lengthdir_y(12, aim);
        var bul = instance_create(xb, yb, o46_eBullet6);
        bul.direction = aim;
    }
}
