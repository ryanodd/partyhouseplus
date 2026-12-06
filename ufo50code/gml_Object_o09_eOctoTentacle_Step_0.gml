obj = instance_nearest(x, y, o09__Player);

if (instance_exists(obj))
{
    if (obj.y > (y - 96) && oPlayer.y < (y + 96) && abs(obj.x - x) < 48)
    {
        with (o09__Game)
            scrSfx(soundTentacleEmerge, 50, false, false);
        
        instance_create(x, y - 16, o09_iWoodPiece);
        instance_create(x - 16, y + 16, o09_iWoodPiece);
        instance_create(x + 16, y + 16, o09_iWoodPiece);
        obj = instance_create(x, y, o09_eOctoTentacle2);
        obj.faceLeft = true;
        instance_destroy();
    }
}
