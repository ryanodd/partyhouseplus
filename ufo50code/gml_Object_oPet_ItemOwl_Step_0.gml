event_inherited();

if (sprite_index == sPet_ItemOwlFly)
{
    image_speed = 0.1;
}
else if (sprite_index == sPet_ItemOwl)
{
    if (animCount > 0)
    {
        animCount -= 1;
    }
    else
    {
        image_index = rand(0, 2);
        image_speed = 0;
        animCount = rand(60, 360);
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        sprite_index = sPet_ItemOwlRuffle;
        image_index = 0;
        image_speed = 0.1;
        moveCount = rand(360, 3600);
    }
}
else if (scrAnimationOver())
{
    sprite_index = sPet_ItemOwl;
    image_speed = 0;
}
