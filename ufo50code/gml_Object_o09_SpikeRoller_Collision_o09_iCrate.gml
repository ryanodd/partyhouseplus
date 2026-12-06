scr09_CreatePow(other.x, other.y);

with (other)
{
    scr09_HitSound(3);
    
    if (sprite_index == s09_iTreeDead)
    {
        obj = instance_create(x, y - 16, o09_iWoodPiece);
        obj.sprite_index = s09_iTreeTop;
        obj = instance_create(x, y, o09_iWoodPiece);
        obj.sprite_index = s09_iTreeTop;
    }
    else
    {
        instance_create(x, y - 16, o09_iWoodPiece);
        instance_create(x - 16, y + 16, o09_iWoodPiece);
        instance_create(x + 16, y + 16, o09_iWoodPiece);
        obj = instance_create(x, y - 16, o09_iWoodPiece);
        obj.sprite_index = s09_iCrateTop;
        obj = instance_create(x, y, o09_iWoodPiece);
        obj.sprite_index = s09_iCrateBot;
    }
    
    instance_destroy();
}
