if (sprite_index == s37_PlayerDis)
    exit;

if (verify(oTextBox))
    exit;

var dam = scr37_DamCalc(other.damage);
o37_Game.meatTime -= dam * 60;
var obj = instance_create(x, y, o37_fxDam);
obj.val = dam;
invincibility = 36;
blink = 36;
stagger = 8;
alarm[11] = 1;

if (o37_Game.meatTime > 0)
{
    if (verify(o37_Game))
        scrSfx(o37_Game.soundPilotDamage, 60);
    
    if (abs(other.x - x) > abs(other.y - y))
    {
        if (x < other.x)
            direction = 180;
        else
            direction = 0;
    }
    else if (y < other.y)
    {
        direction = 90;
    }
    else
    {
        direction = 270;
    }
    
    xVel = 0;
    yVel = 0;
    speed = 4;
    
    if (instance_place(x + hspeed, y, obj_floor) || instance_place(x + hspeed, y, o37__Water) || instance_place(x + hspeed, y, o37__Slope))
        hspeed = 0;
    
    if (instance_place(x, y + vspeed, obj_floor) || instance_place(x, y + vspeed, o37__Water) || instance_place(x, y + vspeed, o37__Slope))
        vspeed = 0;
}
else
{
    muteBGM();
    
    if (verify(o37_Game))
        scrSfx(o37_Game.soundPilotDie, 80);
    
    hp = 0;
    moveCount = 120;
    alarm[10] = 1;
    scr37_DropResources();
    
    with (o37_Game)
    {
        with (o37_eTwister)
            instance_destroy();
        
        alarm[0] = -1;
    }
}
