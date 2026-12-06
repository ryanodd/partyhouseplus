if (!verify(o13_Game))
    exit;

if (frozen)
    exit;

if (moveDirection == RIGHT)
{
    x += 2;
    image_speed = 0.25;
    
    if (x >= o13_Game.horseX)
    {
        x = o13_Game.horseX;
        moveDirection = false;
    }
}
else if (moveDirection == LEFT)
{
    x -= 2;
    image_speed = 0.2;
    
    if (x <= o13_Game.horseX)
    {
        x = o13_Game.horseX;
        moveDirection = false;
    }
}
else
{
    image_speed = 0.25;
    
    if (o13_Game.trainSpeed == 0)
    {
        image_speed = 0;
        image_index = 3;
    }
}
