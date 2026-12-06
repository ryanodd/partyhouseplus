event_inherited();

if (sprite_index == sPet_ItemGopherHole)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        sprite_index = sPet_ItemGopher;
        image_index = 0;
        moveCount = rand(360, 3600);
    }
}
else if (scrAnimationOver())
{
    sprite_index = sPet_ItemGopherHole;
}
