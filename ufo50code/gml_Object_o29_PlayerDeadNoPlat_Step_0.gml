if (!instance_exists(o29_Game))
    exit;

if (scr29_Burn(200))
{
    if (sprite_index == s29_PlayerDie)
        scr29_Explode(s29_BodyPart);
    else
        scr29_Explode(s29_BodyPart2);
    
    instance_destroy();
    exit;
}

if (scr29_PlantInfection(200))
{
    if (sprite_index == s29_PlayerDie)
        scr29_Explode(s29_BodyPart);
    else
        scr29_Explode(s29_BodyPart2);
    
    instance_destroy();
    exit;
}

if (instance_place(x, y, o29__ExplosionBig))
{
    if (sprite_index == s29_PlayerDie)
        scr29_Explode(s29_BodyPart);
    else
        scr29_Explode(s29_BodyPart2);
    
    instance_destroy();
    exit;
}

var ground = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, oJPlat____Floor, false, true);

if (!instance_exists(ground))
{
    instance_destroy();
    exit;
}

if (y >= o29_Game.botY)
{
    instance_destroy();
    exit;
}
