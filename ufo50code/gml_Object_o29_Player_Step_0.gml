if (!instance_exists(o29_Game))
    exit;

controller = o29_Game.currPlayer + 1;
var obj = instance_place(x, y, oJPlat__Object);

if (instance_exists(obj))
{
    if (obj.deltaY > 0 || obj.elevatorY > 0)
    {
        if (controller == 1)
            scr29_Explode(s29_BodyPart);
        else
            scr29_Explode(s29_BodyPart2);
        
        instance_destroy();
        exit;
    }
}

if (laserTargeted)
{
    disableMovement = true;
    deltaX = 0;
    deltaY = 0;
    
    if (instance_number(o29_LaserShot) == 0)
    {
        disableMovement = false;
        laserTargeted = false;
    }
}

if (!jumping)
    jumpStartHeight = y;

event_inherited();

if (!instance_exists(o29_Game))
    exit;

if (invincibility)
    invincibility--;

if (aX < 8)
    aX = 8;

var _xv = camera_get_view_x(view_get_camera(0));

if (aX < (_xv + 8))
    aX = _xv + 8;

if (!disableMovement)
{
    if (fire1pressed && holdUp)
    {
        with (o29_Game)
            scrSfx(soundSacrificeBomb, 80);
        
        scr29_BombSacrifice();
        
        if (controller == 1)
            scr29_Explode(s29_BodyPart);
        else
            scr29_Explode(s29_BodyPart2);
        
        instance_destroy();
        exit;
    }
    else if (fire1pressed && holdDown)
    {
        if (onGround)
        {
            with (o29_Game)
                scrSfx(soundSacrificeStoneGround, 50, false, false);
        }
        else
        {
            with (o29_Game)
                scrSfx(soundSacrificeStoneAir, 50, false, false);
        }
        
        var numSolidObj = 0;
        
        with (o29__SolidObject)
        {
            if (scrOnScreenEx(96))
                numSolidObj++;
        }
        
        if (numSolidObj >= 16)
            exit;
        
        var roundedX = (round((x - 8) / 8) * 8) + 8;
        var playerStone = instance_create(roundedX, y, o29_PlayerTurnToStone);
        
        if (instance_exists(playerStone))
        {
            playerStone.image_speed = 0.15;
            playerStone.image_xscale = faceDirection;
            playerStone.onFire = onFire;
            playerStone.plantDisease = plantDisease;
            
            if (depth < 0)
                playerStone.depth = depth;
            
            if (!onGround)
            {
                playerStone.image_speed = 0;
                playerStone.image_index = 2;
                playerStone.deltaY = playerStone.TERMINAL_VELOCITY;
            }
            else
            {
                playerStone.landTrig = true;
            }
        }
        
        instance_destroy();
        exit;
    }
    else if (fire1pressed && !holdUp && !holdDown)
    {
        with (o29_Game)
            scrSfx(soundSacrificeTorpedo, 50, false, false);
        
        var roundedY = (round(y / 8) * 8) + 1;
        
        if (JUMP_ARROW_TWEAK && (jumpStartHeight - roundedY) >= 40)
            roundedY += 8;
        
        var torpedo = instance_create(x, roundedY, o29_Torpedo);
        
        if (instance_exists(torpedo))
        {
            if (faceDirection == RIGHT)
                torpedo.direction = 0;
            else
                torpedo.direction = 180;
            
            torpedo.speed = 4;
            torpedo.onFire = onFire;
            
            if (global.cheatID == 4)
                torpedo.onFire = true;
            
            torpedo.plantDisease = plantDisease;
        }
        
        instance_destroy();
        exit;
    }
}

var extraLife = instance_place(x, y, o29_ExtraLives);

if (instance_exists(extraLife))
{
    with (o29_Game)
        scrSfx(soundExtendBig, 80);
    
    instance_create(extraLife.x + 8, y - 24, o29_PointScoreLife);
    o29_Game.myLives += extraLife.numLives;
    
    with (extraLife)
        instance_destroy();
    
    scrFFrame(8);
}

if (instance_place(x, y, o29_Exit))
    burnCounter += 8;

if (scr29_Burn(200) && !invincibility)
{
    with (o29_Game)
        scrSfx(soundDamage, 50, false, false);
    
    if (controller == 1)
        scr29_Explode(s29_BodyPart);
    else
        scr29_Explode(s29_BodyPart2);
    
    instance_destroy();
    exit;
}

scr29_Swim();

if (inWater)
{
    if (!invincibility)
    {
        if (o29_Game.oxygen > 0)
            o29_Game.oxygen -= 0.62;
        
        if (o29_Game.oxygen < 0)
            o29_Game.oxygen = 0;
    }
    
    var headAbove;
    
    if (!instance_exists(collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_top + 4, o29__Water, 0, 1)))
        headAbove = true;
    else
        headAbove = false;
    
    if (headAbove)
        o29_Game.oxygen = o29_Game.OXYGEN_MAX;
    
    ALLOW_JUMPING = false;
    
    if (!disableMovement)
    {
        if (deltaX > 1.2)
            deltaX = 1.2;
        
        if (deltaX < -1.2)
            deltaX = -1.2;
        
        if (fire2 && !onLadder && !headAbove)
        {
            scrJPlat_Accelerate(id, 0, -0.12, faceDirection, true);
            
            if (deltaY < -1.6)
                deltaY = -1.6;
        }
        
        if (fire2 && headAbove && (deltaY < 0 || onGround))
        {
            deltaY = -1;
        }
        else if (fire2pressed && onLadder)
        {
            onLadder = false;
            gravityOn = true;
            ignoreFloor = false;
        }
    }
}
else
{
    o29_Game.oxygen = 144;
    ALLOW_JUMPING = true;
}

if (!invincibility && scr29_PlantInfection(200))
{
    if (controller == 1)
        scr29_Explode(s29_BodyPart);
    else
        scr29_Explode(s29_BodyPart2);
    
    instance_destroy();
    exit;
}

if (!invincibility)
{
    var explosion = instance_place(x, y, o29__ExplosionBig);
    
    if (instance_exists(explosion))
    {
        if (controller == 1)
            scr29_Explode(s29_BodyPart);
        else
            scr29_Explode(s29_BodyPart2);
        
        instance_destroy();
        exit;
    }
    
    spikes = instance_place(x, y, o29_SpikesLeft);
    
    if (!instance_exists(spikes))
        spikes = instance_place(x, y, o29_SpikesRight);
    
    if (instance_exists(spikes))
    {
        with (o29_Game)
            scrSfx(soundDamage, 50, false, false);
        
        if (controller == 1)
            scr29_Explode(s29_BodyPart);
        else
            scr29_Explode(s29_BodyPart2);
        
        instance_destroy();
        exit;
    }
}

if (y >= o29_Game.botY && !instance_place(x, y, o29_ExitPit))
{
    if (o29_Game.lvl == 1 && x >= 2320 && x <= 2432 && o29_Game.myLives == 0)
        o29_Game.metaTrigger = true;
    
    instance_destroy();
    exit;
}

if (o29_Game.oxygen <= 0)
    o29_Game.hp--;

var spikes = collision_rectangle(bbox_left, bbox_bottom - 2, bbox_right, bbox_bottom + 1, o29_Spikes, 0, 1);

if (instance_exists(spikes) && deltaY >= 0 && !invincibility)
    o29_Game.hp--;

if (o29_Game.hp <= 0)
{
    with (o29_Game)
        scrSfx(soundPlayerDie, 50, false, false);
    
    var dyingPlayer = instance_create(x, y, o29_PlayerDie);
    
    if (instance_exists(dyingPlayer))
    {
        if (o29_Game.currPlayer == 1)
            dyingPlayer.sprite_index = s29_PlayerDie2;
        
        dyingPlayer.image_xscale *= faceDirection;
        dyingPlayer.image_speed = 0.3;
        dyingPlayer.burnCounter = burnCounter;
        dyingPlayer.onFire = onFire;
        dyingPlayer.plantDisease = plantDisease;
        dyingPlayer.plantCounter = plantCounter;
        
        if (global.cheatID == 5)
        {
            dyingPlayer.plantDisease = true;
            dyingPlayer.plantCounter = 150;
        }
        
        dyingPlayer.x = scrQuantize(dyingPlayer.x, 8);
        aX = x;
    }
    
    instance_destroy();
    exit;
}

if (jumping && !jumpSoundTrig)
{
    with (o29_Game)
        scrSfx(soundPlayerJump, 20, false, false);
    
    jumpSoundTrig = true;
}
else if (onGround)
{
    jumpSoundTrig = false;
}
