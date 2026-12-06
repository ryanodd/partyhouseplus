if (scr29_Burn(200))
{
    if (sprite_index == s29_TorpedoCrashed)
        scr29_Explode(s29_BodyPart);
    else
        scr29_Explode(s29_BodyPart2);
    
    instance_destroy();
    exit;
}

var explosion = instance_place(x, y, o29__ExplosionBig);

if (instance_exists(explosion))
{
    if (sprite_index == s29_TorpedoCrashed)
        scr29_Explode(s29_BodyPart);
    else
        scr29_Explode(s29_BodyPart2);
    
    instance_destroy();
    exit;
}

var rammer = instance_place(x, y - 1, o29_EnemyRammer);

if (instance_exists(rammer))
{
    if (sprite_index == s29_TorpedoCrashed)
        scr29_Explode(s29_BodyPart);
    else
        scr29_Explode(s29_BodyPart2);
    
    instance_destroy();
    exit;
}

if (instance_place(x, y, o29_Elevator))
{
    if (sprite_index == s29_TorpedoCrashed)
        scr29_Explode(s29_BodyPart);
    else
        scr29_Explode(s29_BodyPart2);
    
    instance_destroy();
    exit;
}
