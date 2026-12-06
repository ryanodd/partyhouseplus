event_inherited();
depth = ((camera_get_view_y(view_get_camera(0)) + 216) - y) + 10;

if (deathCount > 0)
    exit;

if (shotsFired == 0 || shotsFired == 10 || laserCount > 200)
{
    laserCount++;
    shotsFired = 0;
}

if (laserCount == 200)
{
    with (o45__Game)
        scrSfx(soundTankLaserCharge, 50, false, false);
}
else if (laserCount == 240)
{
    laserX = o45__pEngle.x;
}
else if (laserCount == 360)
{
    sfxTrig = false;
    laserCount = scrIRandomRange(0, 60 - hp);
}
else if (laserCount >= 300)
{
    if (!sfxTrig)
    {
        with (o45__Game)
            scrSfx(soundTankLaserShot, 70, false, false);
        
        sfxTrig = true;
    }
    
    with (o45__EnemyGeneric)
        shotsFired = 10;
    
    if (hp < 30 && (laserCount % 2) == 0)
        laserX = approach(laserX, o45__pEngle.x, 1);
    
    if ((laserCount % 10) == 0)
    {
        with (o45__pEngle)
        {
            if (x > (other.laserX - 56) && x < (other.laserX + 56))
            {
                instance_create(x + scrIRandomRange(-8, 8), y + scrIRandomRange(-16, 16), oFX_WhiteBall);
                o45__Game.hp = max(o45__Game.hp - 1, 0);
                
                if (invincibility == 0)
                {
                    combo = 0;
                    comboCount = 0;
                    invincibility = 50;
                    blink = 50;
                    alarm[11] = 1;
                }
            }
        }
    }
}

if (laserCount > 240 && ((laserCount % 2) == 1 || (laserCount > 300 && (laserCount % 2) == 0 && laserCount < 350)))
{
    if (laserCount > 300)
    {
        with (instance_create(scrIRandomRange(laserX - 56, laserX + 56), scrIRandomRange(o45__Game.areaY, o45__Game.areaY + o45__Game.areaHeight), oFX_WhiteBall))
        {
            depth = other.depth - 100;
            vspeed = -3;
            image_blend = global.palette[10];
        }
        
        with (instance_create(scrIRandomRange(laserX - 56, laserX + 56), scrIRandomRange((o45__Game.areaY + o45__Game.areaHeight) - 32, o45__Game.areaY + o45__Game.areaHeight), oFX_ExplosionBig))
        {
            depth = other.depth - 100;
            vspeed = -1;
        }
    }
}

if (hp < 30)
    sprite_index = s45_eFinalTank_HalfHealth;

if (instance_exists(o45_engle_eHawkEscape))
{
    moveCount = 100;
    hp = 160;
    alarm[0] = 200;
    laserCount = 0;
}

if (state == 0)
{
    speed = approach(speed, 0, 0.01);
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (shotsFired > 8)
    {
        shotsFired = 0;
        
        if (rand(1, 2) == 1)
            state = 4;
        else
            state = 5;
        
        moveCount = 120;
    }
    else
    {
        state = 3;
    }
}
else if (state == 3)
{
    faceLeft = false;
    
    with (instance_create(x + 12 + (10 * (shotsFired % 3)), y - 42, oFX_ExplosionSmall))
        hspd = -2;
    
    var obj = instance_create(x + 16 + (10 * (shotsFired % 3)), y - 38, o45_eShotFront);
    obj.bulletSpeed = 0.5;
    obj.accelerate = 0.05;
    
    with (obj)
    {
        z = 32;
        zstart = z;
        targetX = ((o45__pEngle.x + randSpace(16)) div 16) * 16;
        targetY = (((o45__pEngle.y - 20) + randSpace(16)) div 12) * 12;
        targetZ = o45__pEngle.y - targetY;
        target = instance_create(targetX, targetY, o45_eCrosshair);
    }
    
    state = 0;
    moveCount = 10;
    speed = approach(speed, 0, 0.05);
    shotsFired += 1;
}
else if (state == 4)
{
    faceLeft = false;
    direction = 0;
    speed = approach(speed, 1, 0.05);
    
    if (x > ((o45__Game.areaX + o45__Game.areaWidth) - 128))
        state = 5;
    else if (moveCount > 0)
        moveCount -= 1;
    else
        state = 0;
}
else if (state == 5)
{
    faceLeft = true;
    direction = 180;
    speed = approach(speed, 1, 0.05);
    
    if (x < (o45__Game.areaX + 128))
        state = 4;
    else if (moveCount > 0)
        moveCount -= 1;
    else
        state = 0;
}
