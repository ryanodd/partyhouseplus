event_inherited();
ysp += ugrav;
var _groundLevel = 158;

if ((yy + ysp) > _groundLevel)
{
    if (scrOnScreenEx(8) && ysp >= 2)
    {
        with (o47_Control)
            scrSfx(soundEnemyBounceNormal[scrChoose(0, 1, 2)], 50);
    }
    
    yy = _groundLevel;
    ysp *= -0.75;
    
    if (abs(ysp) < 0.2)
        ysp = scrRandomRange(-0.2, -1.5);
    
    xsp += (-spawnSide * 0.025);
    var _fx = scrFX(s47_drifting, 0.5, x - 4, 172);
    _fx.depth = -100;
}

if (hit)
{
    if (y > 60)
        ysp = -2;
    
    hit = 0;
}

ysp = clamp(ysp, -yspmax, yspmax);

if (!hitstun)
{
    xx += xsp;
    yy += ysp;
    x = round(xx);
    y = round(yy);
}

var _otherEnemy = instance_place(x, y, o47__pEnemy);

with (_otherEnemy)
    event_user(0);
