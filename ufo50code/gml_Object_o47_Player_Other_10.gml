burstAmount = 3;
aimAngles = 8;
aimUnit = 180 / aimAngles;

if (fire1pressed)
    latestFire = 1;
else if (fire2pressed)
    latestFire = -1;

if (fire2 && !shootInterval && (!latestFire || !fire1))
{
    if (holdLeft)
        aim = aimAngles;
    else if (holdRight)
        aim = 0;
    else if (aim > 4)
        aim = aimAngles;
    else
        aim = 0;
    
    aimGoal = aim;
    shoot = burstAmount;
}

if (fire1 && !shootInterval && (latestFire || !fire2))
{
    if (holdLeft)
        aimGoal = aimAngles - 2;
    else if (holdRight)
        aimGoal = 2;
    else if (aimGoal > (aimAngles - 2))
        aimGoal = aimAngles - 2;
    else if (aimGoal < 2)
        aimGoal = 2;
    else
        aimGoal = aim;
    
    shoot = burstAmount;
}

if (holdUp && fire1 && !shootInterval && !fire2)
{
    aimGoal = aimAngles / 2;
    
    if (holdLeft)
        aimGoal = (aimAngles / 2) + (aimAngles / 4);
    
    if (holdRight)
        aimGoal = (aimAngles / 2) - (aimAngles / 4);
    
    shoot = burstAmount;
}

if (abs(aim - aimGoal) > 4)
    pRelease = 0;

if (pRelease == 0)
    aim = aimGoal;

pRelease = fire1 + fire2 + holdUp;

if (shootInterval > 0)
    shootInterval--;

if (shoot > 0 && !shootInterval)
{
    if (aim < aimGoal)
        aim++;
    
    if (aim > aimGoal)
        aim--;
    
    shoot--;
    muzzlex = lengthdir_x(4, (aim * aimUnit) + (20 * muzzleSide));
    muzzley = lengthdir_y(4, (aim * aimUnit) + (20 * muzzleSide));
    
    if (coopEnabled)
        muzzley -= 3;
    
    if (drift)
    {
        muzzlex -= 2;
        
        if (coopEnabled)
            muzzlex += 4;
        
        muzzley += 2;
    }
    
    aimFinal = aim;
    var _shotSprite, _shootIntervalTime;
    
    if (driftgrade == 1)
    {
        _shootIntervalTime = 8;
        _shotSprite = s47_CarBullet;
    }
    else if (driftgrade == 2)
    {
        _shootIntervalTime = 5;
        _shotSprite = s47_CarBulletGreen;
    }
    else
    {
        _shootIntervalTime = 3;
        _shotSprite = s47_CarBulletRed;
    }
    
    var _shotScale = driftgrade - 1;
    
    if (aimFinal == aimAngles || aimFinal == 0)
    {
        with (o47_Control)
            scrSfx(soundPlayerShotB[_shotScale], 20 + _shotScale);
        
        _shootIntervalTime = 6;
        var myBullet = instance_create(x + muzzlex, y + muzzley, o47_Bullet);
        
        if (verify(myBullet))
        {
            myBullet.shotangle = -1;
            myBullet.speed = 7;
            myBullet.direction = aimFinal * aimUnit;
            myBullet.sprite_index = _shotSprite;
            
            if (driftgrade == 3)
                myBullet.damage = 2;
        }
        
        myBullet = instance_create(x + muzzlex, y + muzzley, o47_Bullet);
        
        if (verify(myBullet))
        {
            myBullet.shotangle = -1;
            myBullet.speed = 7;
            myBullet.direction = (aimFinal * aimUnit) + (sign((aimAngles / 2) - aimFinal) * 8);
            myBullet.sprite_index = _shotSprite;
            
            if (driftgrade == 3)
                myBullet.damage = 2;
        }
    }
    else
    {
        with (o47_Control)
            scrSfx(soundPlayerShotA[_shotScale], 20 + _shotScale);
        
        var myBullet = instance_create(x + muzzlex, y + muzzley, o47_Bullet);
        
        if (verify(myBullet))
        {
            myBullet.shotangle = aimFinal;
            myBullet.speed = 7;
            myBullet.direction = aimFinal * aimUnit;
            myBullet.sprite_index = _shotSprite;
        }
    }
    
    shootInterval = _shootIntervalTime;
    muzzleSide *= -1;
}
else
{
    shoot = 0;
}
