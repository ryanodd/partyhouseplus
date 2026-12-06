if (instance_exists(owner))
{
    if (collision_rectangle(owner.bbox_left, owner.bbox_bottom, owner.bbox_right, owner.bbox_bottom + 1, id, false, false))
    {
        if (sprite_index == s29_TorpedoCrashed)
            scr29_Explode(s29_BodyPart);
        else
            scr29_Explode(s29_BodyPart2);
        
        instance_destroy();
        exit;
    }
    
    x = owner.x + shiftX;
    y = owner.y + shiftY;
}
else
{
    if (sprite_index == s29_TorpedoCrashed)
        scr29_Explode(s29_BodyPart);
    else
        scr29_Explode(s29_BodyPart2);
    
    instance_destroy();
    exit;
}
