event_inherited();

if (sprite_index == sPet_ItemGhost)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        sprite_index = sPet_ItemGhostAppear;
        image_index = 0;
        moveCount = rand(360, 3600);
    }
}
else if (scrAnimationOver())
{
    sprite_index = sPet_ItemGhost;
}
