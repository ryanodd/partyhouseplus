event_inherited();

if (sprite_index == sPet_ItemLily)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        sprite_index = sPet_ItemLilyHop;
        image_index = 0;
        image_speed = 0.1;
        moveCount = rand(360, 3600);
    }
}
else if (scrAnimationOver())
{
    sprite_index = sPet_ItemLily;
    image_speed = 0.05;
}
