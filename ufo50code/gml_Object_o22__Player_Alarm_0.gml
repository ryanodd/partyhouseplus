var _owner = id;

with (o22_BallFuture)
{
    if (owner == _owner)
        instance_destroy();
}

with (o22_Ball)
{
    if (object_index == o22_Ball)
    {
        if (invisCount == 0 && state == STATE_ACTIVE)
        {
            var obj = instance_create(x, y, o22_BallFuture);
            obj.direction = direction;
            obj.mySpeed = speed;
            obj.spin = spin;
            obj.hitDir = hitDir;
            obj.owner = _owner;
            
            if (scrIRandomRange(1, 10) >= other.aiLevel && instance_exists(o22_BallFake))
            {
                with (o22_BallFake)
                {
                    obj.x = x;
                    obj.y = y;
                    obj.direction = direction;
                    obj.mySpeed = speed;
                    obj.spin = spin;
                    obj.hitDir = hitDir;
                }
            }
        }
    }
}
