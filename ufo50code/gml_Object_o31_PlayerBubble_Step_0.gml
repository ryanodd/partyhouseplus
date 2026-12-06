if (!control)
    exit;

scrGetInput(nPlayer);

if (state == 0)
{
    var dirTest = scr8dir(holdLeft, holdRight, holdUp, holdDown);
    
    if (dirTest != -1)
    {
        dir = dirTest;
        xsp = lengthdir_x(spd, dir);
        ysp = lengthdir_y(spd, dir);
        scr31_pMove(xsp, ysp);
    }
    
    ysin = scrWrap(ysin + 5, 360);
    yDif += (dsin(ysin) * 0.5);
    yDifBody += (dsin(ysin + 90) * 0.1);
    t++;
    
    if (t >= 180 || (t > 30 && fire2pressed))
    {
        with (o31_Mas)
            scrSfx(soundPlayerRespawn, 60);
        
        var popdir = scrIRandom(23) * 15;
        
        for (var i = 0; i < 6; i++)
        {
            var xd = round(x + lengthdir_x(22, popdir + (60 * i)));
            var yd = round((y - 12) + yDif + lengthdir_y(22, popdir + (60 * i)));
            scrFX(sSpark, 1/3, xd, yd);
        }
        
        state = 1;
    }
}
else if (state == 1)
{
    yDrop += 0.1;
    yDif += yDrop;
    
    if (yDif > 0)
    {
        var _nPlayer = nPlayer;
        var _newPlayer = instance_create(x, y, o31_Player);
        
        with (_newPlayer)
        {
            nPlayer = _nPlayer;
            scr31_pSprite(nPlayer);
            dir = other.dir;
            dirAim = other.dir;
            sDir = other.sDir;
            sFace = other.sFace;
            damaged = 1;
        }
        
        with (o31_Mas)
        {
            player[_nPlayer] = _newPlayer;
            cameraFreeze[_nPlayer] = false;
            
            if (!cameraFreeze[0] && !cameraFreeze[1])
                cameraMode = cameraModePrevious;
        }
        
        instance_destroy();
        exit;
    }
}

if (dir == 0)
{
    sDir = 2;
    sFace = 1;
}
else if (dir == 45)
{
    sDir = 1;
    sFace = 1;
}
else if (dir == 90)
{
    sDir = 0;
    sFace = 1;
}
else if (dir == 135)
{
    sDir = 1;
    sFace = -1;
}
else if (dir == 180)
{
    sDir = 2;
    sFace = -1;
}
else if (dir == 225)
{
    sDir = 3;
    sFace = -1;
}
else if (dir == 270)
{
    sDir = 4;
    sFace = 1;
}
else if (dir == 315)
{
    sDir = 3;
    sFace = 1;
}

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
x = clamp(x, _xview + 48 + 8, (_xview + 384) - 48 - 8);
xx = clamp(xx, _xview + 48 + 8, (_xview + 384) - 48 - 8);
y = clamp(y, _yview + 64, _yview + 216);
yy = clamp(yy, _yview + 64, _yview + 216);
