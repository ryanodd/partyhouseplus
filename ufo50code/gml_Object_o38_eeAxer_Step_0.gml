event_inherited();

if (!active)
{
    image_index %= 2;
    exit;
}

if (state == 0)
{
    if (image_index >= 2)
        image_index -= 2;
    
    if (face == -1)
    {
        if (!place_meeting(x - 1, y, oBlockPar) && (position_meeting(x - 9, y + 16, oBlockPar) || position_meeting(x - 9, y + 16, oCliff)))
            xsp -= acc;
        else
            face *= -1;
    }
    else if (!place_meeting(x + 1, y, oBlockPar) && (position_meeting(x + 8, y + 16, oBlockPar) || position_meeting(x + 8, y + 16, oCliff)))
    {
        xsp += acc;
    }
    else
    {
        face *= -1;
    }
    
    if (instance_exists(oPlayer))
    {
        if (abs(x - oPlayer.x) < 112)
        {
            if (oPlayer.x < x)
                face = -1;
            else
                face = 1;
            
            image_index = 2;
            image_speed = 0;
            state = 2;
        }
    }
}
else if (instance_exists(oPlayer))
{
    var dist = abs(x - oPlayer.x);
    
    if (dist > 96)
    {
        if (oPlayer.x < x)
        {
            xsp -= acc;
            face = -1;
        }
        else
        {
            xsp += acc;
            face = 1;
        }
    }
    else if (dist < 80)
    {
        var am = 2 - (dist / 80);
        
        if (oPlayer.x < x)
        {
            xsp += (acc * am);
            face = -1;
        }
        else
        {
            xsp -= (acc * am);
            face = 1;
        }
    }
}

var enm = instance_place(x, y, o38_eeAxer);

if (enm)
{
    if (enm.x < (x + scrChoose(0, 1)))
        xsp += (acc * 3);
    else
        xsp -= (acc * 3);
}

xsp = clamp(xsp, -0.5, 0.5);
var xc;

if (xsp < 0)
    xc = -9;
else
    xc = 8;

if (position_meeting(x + xc, y + 16, oBlockPar) || position_meeting(x + xc, y + 16, oCliff))
    scrMovX(xsp);

if (state == 1)
{
    if (image_index >= 2)
        image_index -= 2;
    
    if (t-- <= 1)
    {
        t = 15;
        image_index = 2;
        state++;
    }
}
else if (state == 2)
{
    t++;
    
    if ((t % 30) == 0)
    {
        image_index = 3;
        
        if (scrOnScreenEx(32))
        {
            with (o38_Mas)
                scrSfx(soundAxerShoot, 50);
            
            var ax = instance_create(x + (8 * face), y - 12, o38_Bullet02);
            ax.hspeed = face * scrChoose(0.6, 0.8, 1, 1.2);
            ax.vspeed = -3;
            ax.face = face;
            ax.active = true;
        }
    }
    
    if ((t % 30) == 15)
        image_index = 2;
    
    if (t >= 105)
    {
        t = scrChoose(120, 120, 120, 240);
        image_index = 0;
        image_speed = 0.05;
        state = 1;
    }
}
