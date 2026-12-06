if (!instance_exists(o29_Game))
    exit;

controller = o29_Game.currPlayer + 1;

if (controller >= 1)
    scrGetInput(controller - 1);

if (!instance_exists(o29_Game))
    exit;

if (!onGround && o29_Game.ALLOW_SUPER_CHAINING)
{
    if (fire1 && holdUp)
    {
        with (o29_Game)
            scrSfx(soundSacrificeBomb, 80);
        
        scr29_BombSacrifice();
        scr29_Explode(s29_BodyPartStone);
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
            if (image_xscale == 1)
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

event_inherited();
scr29_Swim();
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
    instance_destroy();
    exit;
}

if (deltaY > 0)
{
    repeat (2)
    {
        var spikes = instance_place(x, y + 2, o29_Spikes);
        
        if (instance_exists(spikes))
        {
            with (o29_Game)
                scrSfx(soundCrush[scrIRandomRange(0, 4)], 60);
            
            scr29_Explode(s29_BodyPartStone);
            
            with (spikes)
                instance_destroy();
        }
    }
    
    repeat (2)
    {
        var bricks = instance_place(x, y + 2, o29_Bricks);
        
        if (instance_exists(bricks))
        {
            with (o29_Game)
                scrSfx(soundCrush[scrIRandomRange(0, 4)], 60);
            
            onGround = false;
            scr29_Explode(s29_Brick);
            
            with (bricks)
                instance_destroy();
        }
    }
    
    repeat (2)
    {
        var block = instance_place(x, y + 2, o29_GravityBlock);
        
        if (instance_exists(block))
        {
            with (o29_Game)
                scrSfx(soundCrush[scrIRandomRange(0, 4)], 60);
            
            onGround = false;
            scr29_Explode(s29_BodyPartStone);
            
            with (block)
                instance_destroy();
        }
    }
    
    repeat (2)
    {
        var crates = instance_place(x, y + 2, o29_WoodenCrate);
        
        if (instance_exists(crates))
        {
            with (o29_Game)
                scrSfx(soundCrush[scrIRandomRange(0, 4)], 60);
            
            crates.hp--;
            crates.hurtTimer = 24;
            
            if (crates.hp <= 0)
            {
                onGround = false;
                
                with (crates)
                {
                    scr29_Explode(s29_WoodPart);
                    instance_destroy();
                }
            }
            else
            {
                scr29_Explode(s29_BodyPartStone);
                instance_destroy();
                exit;
            }
        }
    }
    
    var body = instance_place(x, y + 1, o29_PlayerDead);
    
    if (instance_exists(body))
    {
        scr29_Explode(s29_BodyPart);
        
        with (body)
            instance_destroy();
    }
    
    body = instance_place(x, y + 1, o29_PlayerDeadNoPlat);
    
    if (instance_exists(body))
    {
        scr29_Explode(s29_BodyPart);
        
        with (body)
            instance_destroy();
    }
}

if (!landTrig && onGround && !inWater)
{
    with (o29_Game)
        scrSfx(soundStoneLand, 50);
    
    landTrig = true;
}

if (image_speed == 0 && onGround)
{
    var playerStone = instance_create(x, y, o29_PlayerStone);
    
    if (instance_exists(playerStone))
    {
        playerStone.image_xscale = image_xscale;
        playerStone.image_index = playerStone.image_number - 1;
        playerStone.image_speed = 0;
        
        if (depth < 0)
            playerStone.depth = depth;
    }
    
    with (oJPlat_PatrollerNS)
        scrJPlat_ObjectExitWall(id, true);
    
    instance_destroy();
    exit;
}
