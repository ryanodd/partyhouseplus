if (createCount > 0)
{
    createCount -= 1;
}
else if (instance_exists(o01__Player))
{
    if (point_distance(x, y, o01__Player.x, o01__Player.y) < 128)
    {
        if (faceLeft)
        {
            obj = instance_create(x - 8, y + 8, o01_Enemy2);
            obj.faceLeft = true;
            obj.direction = 180;
        }
        else
        {
            obj = instance_create(x + 24, y + 8, o01_Enemy2);
        }
        
        createCount = createCountMax;
    }
}
