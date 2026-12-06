if (instance_exists(obj))
{
    if (obj.on)
    {
        if (obj.struggle)
        {
            obj.animTimer++;
            
            if (obj.animTimer >= obj.struggle)
            {
                obj.animTimer = 0;
                obj.animFrame++;
            }
        }
        else
        {
            obj.animFrame = obj.image;
        }
        
        var objDir;
        
        if (obj.asymmetrical)
            objDir = faceDirection;
        else
            objDir = RIGHT;
        
        draw_sprite_ext(obj.carrySprite, obj.animFrame, x + obj.shiftX, (y - 28) + obj.shiftY, objDir, 1, 0, c_white, 1);
    }
}

event_inherited();
