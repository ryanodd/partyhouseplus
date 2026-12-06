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

event_inherited();

if (!instance_exists(o29_Game))
    exit;

if (aX < 8)
    aX = 8;

var _xv = camera_get_view_x(view_get_camera(0));

if (aX < (_xv + 8))
    aX = _xv + 8;

if ((fire2pressed && !disableMovement) || onLadder || onGround || instance_place(x, y, o29__Water))
{
    with (o29_Game)
        scrSfx(soundPlayerActivate, 50, false, false);
    
    var np = instance_create(x, y, o29_Player);
    
    with (np)
        faceDirection = other.faceDirection;
    
    if (onGround)
    {
        with (np)
            invincibility = max(0, 120 - other.disableTimer);
    }
    
    var para = scrFX(s29_Parachute, 0.2, x, y);
    para.speed = 0.5;
    para.direction = 90;
    
    if (controller == 2)
        para.sprite_index = s29_Parachute2;
    
    instance_destroy();
    exit;
}

disableTimer++;

if (!disableMovement && disableTimer >= 16)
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
        with (o29_Game)
            scrSfx(soundSacrificeStoneAir, 50);
        
        var roundedX = (round((x - 8) / 8) * 8) + 8;
        var playerStone = instance_create(roundedX, y, o29_PlayerTurnToStone);
        
        if (instance_exists(playerStone))
        {
            playerStone.image_speed = 0.15;
            playerStone.image_xscale = faceDirection;
            
            if (!onGround)
                playerStone.deltaY = playerStone.TERMINAL_VELOCITY;
        }
        
        instance_destroy();
        exit;
    }
    else if (fire1pressed && !holdUp && !holdDown)
    {
        with (o29_Game)
            scrSfx(soundSacrificeTorpedo, 50);
        
        var roundedY = (round(y / 8) * 8) + 1;
        var torpedo = instance_create(x, roundedY, o29_Torpedo);
        
        if (instance_exists(torpedo))
        {
            if (faceDirection == RIGHT)
                torpedo.direction = 0;
            else
                torpedo.direction = 180;
            
            torpedo.faceDirection = faceDirection;
            torpedo.speed = 4;
            
            if (global.cheatID == 4)
                torpedo.onFire = true;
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

if (y >= o29_Game.botY)
{
    if (o29_Game.lvl == 1 && x >= 2320 && x <= 2432 && o29_Game.myLives == 0)
        o29_Game.metaTrigger = true;
    
    instance_destroy();
    exit;
}
