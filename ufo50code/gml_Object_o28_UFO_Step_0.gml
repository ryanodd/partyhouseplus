if (!human)
{
    scr28_RaceAI();
    
    if (tHumanSlash > 0)
        tHumanSlash--;
    
    if (tHumanHurt > 0)
        tHumanHurt--;
}

event_inherited();

if (fire1pressed)
{
    if (slash == -4)
    {
        slash = instance_create(x + (10 * tdir), y, oUFOSlash);
        slash.face = tdir;
        slash.dad = id;
        slash.human = human;
        slash.type = gameNum;
        
        if (psychoSlash)
        {
            scrSfx(sfx_slash02, 60);
            slash.sprite_index = s28_PsychoSlash;
            slash.image_speed = 1;
            slash.force = 5;
        }
        else if (human || tHumanSlash > 0)
        {
            scrSfx(sfx_slash01, 30);
        }
        
        if (ySpeed > 0.4)
            ySpeed -= 0.3;
    }
}

if (damaged > 0)
    damaged--;

if (tSign > 0)
    tSign--;

if (heal > 0)
    heal--;

if (life == 1)
{
    tDamage++;
    
    if ((tDamage % 15) == 0)
    {
        fx = scrFX(s28_Smoke, 0.25, x, y);
        fx.depth = depth + 1;
        fx.direction = scrChoose(70, 80, 90, 100, 110);
        fx.speed = -ySpeed + 0.5;
    }
    
    if (tDamage >= 30)
    {
        tDamage = 0;
        fuelDist = 1;
    }
}

var wall = instance_place(x, y, oBlockPar);

if (wall)
{
    var xsp = xSpeed + xSpeedXtra;
    var ysp = ySpeed + ySpeedXtra;
    var mdir = point_direction(x, y, x + xsp, y + ysp);
    var mspd = point_distance(x, y, x + xsp, y + ysp);
    var dhit = false;
    var slope = instance_place(x, y, oBlockDPar);
    var ddir;
    
    if (slope)
    {
        dhit = true;
        
        if (slope.object_index == oBlockD1)
            ddir = 135 - angle_difference(mdir, 315);
        else if (slope.object_index == oBlockD2)
            ddir = 45 - angle_difference(mdir, 225);
        else if (slope.object_index == oBlockD3)
            ddir = 315 - angle_difference(mdir, 135);
        else if (slope.object_index == oBlockD4)
            ddir = 225 - angle_difference(mdir, 45);
    }
    
    while (place_meeting(x, y, oBlockPar))
    {
        xx -= (xsp * 0.25);
        yy -= (ysp * 0.25);
        x = round(xx);
        y = round(yy);
    }
    
    xx = x;
    yy = y;
    var dmgSpeed = 0;
    
    if (dhit)
    {
        xSpeedXtra = 0;
        ySpeedXtra = 0;
        xSpeed = lengthdir_x(mspd * 1.3, ddir);
        ySpeed = lengthdir_y(mspd * 1.3, ddir);
    }
    else
    {
        var wallBounce = 0;
        
        if (place_meeting(x - 1, y, oBlockPar) || place_meeting(x + 1, y, oBlockPar))
        {
            xSpeedXtra = 0;
            xSpeed = -xSpeed * 1.3;
            wallBounce++;
        }
        
        if (place_meeting(x, y - 1, oBlockPar) || place_meeting(x, y + 1, oBlockPar))
        {
            ySpeedXtra = 0;
            ySpeed = -ySpeed * 1.3;
            wallBounce++;
        }
        
        if (wallBounce == 0)
        {
            xSpeedXtra = 0;
            ySpeedXtra = 0;
            xSpeed = -xSpeed;
            ySpeed = -ySpeed;
        }
    }
    
    if (life > 1)
    {
        var _fx = scrFX(s28_Hit, 0.4, x, y);
        
        with (_fx)
            depth = -200;
    }
    
    scr28_Damage();
}

scr28_Checkpoints();
scr28_Powerup();

if (turboState == 0)
{
    var turbopad = instance_place(x, y, o28_TurbopadL);
    
    if (turbopad)
    {
        if (human)
            scrSfx(sfx_laser00, 60);
        
        turboDly = 10;
        turboSpd = turbopad.turbo * 0.1;
        xSpeedXtra += turboSpd;
        
        for (var i = 0; i < 15; i++)
        {
            xTurbo[i] = x;
            yTurbo[i] = y;
        }
        
        turboState++;
    }
}
else if (turboState == 1)
{
    for (var i = 14; i > 0; i--)
    {
        xTurbo[i] = xTurbo[i - 1];
        yTurbo[i] = yTurbo[i - 1];
    }
    
    xTurbo[0] = x;
    yTurbo[0] = y;
    
    if (turboDly > 0)
    {
        turboDly--;
        xSpeedXtra += turboSpd;
    }
    else
    {
        turboDly = 60;
        turboState++;
    }
}
else if (turboState == 2)
{
    if (turboDly > 0)
        turboDly--;
    else
        turboState = 0;
}

if (goalSign != -1)
{
    if (goalSign > 0)
        goalSign--;
    else
        goalSign = -1;
}

if (!scrOnScreenEx(0))
{
    damaged = 0;
    life = 0;
    scr28_Damage();
}
