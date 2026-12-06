if (!instance_exists(o29_Game))
    exit;

event_inherited();
scr29_Burn(200);
scr29_PlantInfection(200);

if (scrAnimationOver())
    image_speed = 0;

var explosion = instance_place(x, y, o29__ExplosionBig);

if (instance_exists(explosion))
{
    if (sprite_index == s29_PlayerDie)
        scr29_Explode(s29_BodyPart);
    else
        scr29_Explode(s29_BodyPart2);
    
    instance_destroy();
    exit;
}

if (y >= o29_Game.botY)
{
    instance_destroy();
    exit;
}

var roundedX = (round((x - 8) / 8) * 8) + 8;

if (instance_place(x, y - 3, o29__Water))
{
    var playerDead = instance_create(roundedX, y, o29_PlayerDead);
    
    if (instance_exists(playerDead))
    {
        playerDead.image_xscale = image_xscale;
        playerDead.sprite_index = sprite_index;
    }
    
    instance_destroy();
    exit;
}

if (onGround && image_speed == 0)
{
    if (collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o29_Spikes, 0, 1) || collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o29_TorpedoCrashed, 0, 1) || collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o29_PlayerDead, 0, 1))
    {
        var playerDead = instance_create(roundedX, y, o29_PlayerDead);
        
        if (instance_exists(playerDead))
        {
            playerDead.image_xscale = image_xscale;
            playerDead.sprite_index = sprite_index;
            playerDead.plantDisease = plantDisease;
            playerDead.plantCounter = plantCounter;
            playerDead.onFire = onFire;
            playerDead.burnCounter = burnCounter;
        }
    }
    else
    {
        var playerDead = instance_create(roundedX, y, o29_PlayerDeadNoPlat);
        
        if (instance_exists(playerDead))
        {
            playerDead.image_xscale = image_xscale;
            playerDead.sprite_index = sprite_index;
            playerDead.plantDisease = plantDisease;
            playerDead.plantCounter = plantCounter;
            playerDead.onFire = onFire;
            playerDead.burnCounter = burnCounter;
        }
    }
    
    instance_destroy();
    exit;
}
