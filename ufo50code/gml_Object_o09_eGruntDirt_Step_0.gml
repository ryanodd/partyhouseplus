obj = instance_nearest(x, y, o09__Player);

if (instance_exists(obj))
{
    if (obj.y > (y - 96) && obj.y < (y + 96) && abs(obj.x - x) < 32)
    {
        with (o09__Game)
            scrSfx(soundGraveDig[scrIRandom(2)], 50, false, false);
        
        instance_create(x, y, o09_eGruntDirt2);
        instance_create(x, y, o09_eGruntGrave);
        instance_destroy();
    }
}
