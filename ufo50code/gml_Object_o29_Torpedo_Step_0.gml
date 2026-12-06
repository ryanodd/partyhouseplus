if (!instance_exists(o29_Game))
    exit;

controller = o29_Game.currPlayer + 1;

if (controller >= 1)
    scrGetInput(controller - 1);

if (!instance_exists(o29_Game))
    exit;

if (fire1 && holdUp)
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
else if (fire1 && holdDown)
{
    with (o29_Game)
        scrSfx(soundSacrificeStoneAir, 50);
    
    var roundedX = (round((x - 8) / 8) * 8) + 8;
    var playerStone = instance_create(roundedX, y, o29_PlayerTurnToStone);
    
    with (playerStone)
    {
        image_speed = 0;
        image_index = 2;
        
        if (other.direction == 0)
            image_xscale = 1;
        else
            image_xscale = -1;
        
        onFire = other.onFire;
        plantDisease = other.plantDisease;
        deltaY = TERMINAL_VELOCITY;
    }
    
    instance_destroy();
    exit;
}

var extraLife = collision_rectangle(bbox_left, bbox_top - 4, bbox_right, bbox_bottom, o29_ExtraLives, 0, 1);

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

if (scr29_Burn(200))
{
    if (controller == 1)
        scr29_Explode(s29_BodyPart);
    else
        scr29_Explode(s29_BodyPart2);
    
    instance_destroy();
    exit;
}

if (instance_place(x, y, o29__Water))
    speed = 2;

scr29_PlantInfection(2000);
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

var spikes = instance_place(x, y, o29_SpikesLeft);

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

var _xv = camera_get_view_x(view_get_camera(0));

if (x >= (_xv + 400) || x <= (_xv - 16))
{
    instance_destroy();
    exit;
}

var nest = instance_place(x, y, o29_Nest);

if (instance_exists(nest))
{
    if (nest.bonusCount > 0)
    {
        if ((x >= (nest.x + 8) && nest.dir == nest.RIGHT) || (x <= (nest.x + 8) && nest.dir == nest.LEFT))
        {
            with (o29_Game)
                scrSfx(soundEaten, 50);
            
            if (onFire)
                nest.onFire = true;
            
            instance_destroy();
            exit;
        }
    }
}

nest = instance_place(x, y, o29_BossNest);

if (instance_exists(nest))
{
    if ((x >= (nest.x + 8) && nest.faceDirection == 1) || (x <= (nest.x + 8) && nest.faceDirection == -1))
    {
        with (o29_Game)
            scrSfx(soundEaten, 50);
        
        if (onFire)
            nest.onFire = true;
        
        instance_destroy();
        exit;
    }
}

var pipe = instance_place(x, y, o29_FaucetHead);

if (instance_exists(pipe))
{
    if ((x >= (pipe.x + 8) && pipe.image_index == 0) || (x <= (pipe.x + 8) && pipe.image_index == 1))
    {
        with (o29_Game)
            scrSfx(soundEaten, 50);
        
        instance_destroy();
        exit;
    }
}

var wall = instance_place(x, y, oJPlat___Wall);

if (instance_exists(wall))
{
    with (o29_Game)
        scrSfx(soundTorpedoStick, 50);
    
    if (direction == 0)
        x = wall.bbox_left - 4;
    else
        x = bboxRight(wall) + 5;
    
    var tc = instance_create(x, y, o29_TorpedoCrashed);
    
    if (instance_exists(tc))
    {
        if (direction == 0)
            tc.image_xscale = 1;
        else
            tc.image_xscale = -1;
        
        tc.onFire = onFire;
        tc.burnCounter = burnCounter;
        tc.plantDisease = plantDisease;
        tc.owner = wall;
        tc.shiftX = tc.x - wall.x;
        tc.shiftY = tc.y - wall.y;
        
        if (o29_Game.currPlayer == 1)
            tc.sprite_index = s29_TorpedoCrashed2;
    }
    
    instance_destroy();
    exit;
}
