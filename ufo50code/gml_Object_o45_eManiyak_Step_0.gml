event_inherited();

if (instance_exists(oTextBox) || o45__Game.state == -99)
{
    speed = 0;
    hspd = 0;
    image_speed = 0;
    exit;
}

with (o45__pEngle)
{
    if (eng_intro < 150)
    {
        speed = 0;
        image_speed = 0;
        exit;
    }
}

image_speed = 0.1;

if (state == -1 && instance_exists(o45__pEngle))
{
    x = approach(x, o45__pEngle.x, 1);
    sprite_index = s45_eManiyakWalk;
    image_index = x div 8;
    
    if (x == o45__pEngle.x)
    {
        state = 1;
        moveCount = 30;
        origX = x;
        o45__pEngle.eng_intro = 0;
        o45__pEngle.eng_dialog = 2;
        sprite_index = s45_eManiyak;
        o45__pEngle.sprite_index = s45_pEngleStand;
    }
    
    exit;
}

if (state == 0)
{
    speed = 0;
    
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
else if (state == 1)
{
    faceLeft = false;
    direction = 0;
    speed = max_hspd;
    
    if (x >= min(origX + runDist, (o45__Game.areaX + o45__Game.areaWidth) - 32))
    {
        x = min(origX + runDist, (o45__Game.areaX + o45__Game.areaWidth) - 32);
        state = 0;
        moveCount = 60;
        speed = 0;
    }
}
else if (state == 2)
{
    faceLeft = true;
    direction = 180;
    speed = max_hspd;
    
    if (x <= max(origX - runDist, o45__Game.areaX + 32))
    {
        x = max(origX - runDist, o45__Game.areaX + 32);
        state = 0;
        moveCount = 60;
        speed = 0;
    }
}
else if (state == 3)
{
    if (scrOnScreenEx(0))
    {
        with (o45__Game)
            scrSfx(soundEnemyShotBurst, 50);
        
        obj = instance_create(x - 8, y - 22, o45_eShotFront);
        obj.bulletSpeed = 3;
    }
    
    sprite_index = s45_eManiyakShoot;
    faceLeft = false;
    state = 0;
    moveCount = 10;
    speed = 0;
    shotsFired += 1;
}
else if (state == 4)
{
    faceLeft = false;
    direction = 0;
    speed = max_hspd;
    
    if (x > ((o45__Game.areaX + o45__Game.areaWidth) - 64))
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
    speed = max_hspd;
    
    if (x < (o45__Game.areaX + 64))
        state = 4;
    else if (moveCount > 0)
        moveCount -= 1;
    else
        state = 0;
}

if (z > 0)
{
    if (zVel > -4)
        zVel -= grav;
    
    z += zVel;
    
    if (z <= 0)
    {
        if (abs(zVel) < 1)
        {
            z = 0;
            zVel = 0;
        }
    }
}

if (speed == 0 && sprite_index != s45_eManiyakShoot)
    sprite_index = s45_eManiyak;
else if (speed > 0)
    sprite_index = s45_eManiyakWalk;
