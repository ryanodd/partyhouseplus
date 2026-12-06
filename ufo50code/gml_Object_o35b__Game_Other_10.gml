tx = 112 + (16 * rand(0, 9));
ty = 32 + (16 * rand(0, 9));

while (tx == o35b_hackPlayer.x && ty == o35b_hackPlayer.y)
{
    tx = 112 + (16 * rand(0, 9));
    ty = 32 + (16 * rand(0, 9));
}

instance_create(tx, ty, o35b_hackExit);

for (i = 0; i < 2; i++)
{
    tx = 112 + (16 * rand(0, 9));
    ty = 32 + (16 * rand(0, 9));
    
    if (!instance_position(tx + 8, ty + 8, o35b__hackObj))
        instance_create(tx, ty, o35b_hackData);
}

for (i = 0; i < 12; i++)
{
    tx = 112 + (16 * rand(0, 9));
    ty = 32 + (16 * rand(0, 9));
    
    if (!instance_position(tx + 8, ty + 8, o35b__hackObj))
        instance_create(tx, ty, o35b_hackWall);
}
