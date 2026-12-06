event_inherited();

if (death > 0)
    exit;

var _groundlevel = 144;

if (yy >= _groundlevel)
{
    yy = _groundlevel;
    landframe++;
    xsp = 0;
    initialdrop = 0;
    
    if (landframe >= 4)
    {
        with (o47_Control)
            scrSfx(soundBossSphereBounce, 60);
        
        landframe = 0;
        ysp = -3.5;
        
        if (verify(oPlayer))
            xsp = clamp((oPlayer.x - x) / 126, -10, 10);
    }
}

if (hit)
{
    hit = false;
    
    if (ysp > 0.5)
        ysp = 0.5;
}

sondir = scrWrap(sondir + 3, 360);

for (var i = 0; i < sonnum; i++)
{
    if (verify(mySon[i]))
    {
        var _dir = sondir + ((360 / sonnum) * i);
        mySon[i].x = round(xx + lengthdir_x(48, _dir));
        mySon[i].y = round(yy + lengthdir_y(24, _dir)) + 18;
    }
}

ysp = approach(ysp, yspmax, ugrav);
var yspfinal = ysp;

if (initialdrop)
    yspfinal = clamp(ysp, -2, 2);

xx += xsp;
yy += yspfinal;
x = round(xx);
y = round(yy);
pysp = ysp;

if (damageTier > 0)
{
    var _hpThresh = (hpdefault / 3) * damageTier;
    
    if (hp < _hpThresh)
    {
        with (o47_Control)
            scrSfx(soundEnemyBreak, 50);
        
        image_index++;
        damageTier--;
    }
}
