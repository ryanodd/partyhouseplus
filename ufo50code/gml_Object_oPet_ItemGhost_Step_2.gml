event_inherited();

if (scrPetInHouse())
{
    drawOn = false;
    sprite_index = sPet_ItemGhost;
    moveCount = rand(360, 3600);
}
else
{
    drawOn = true;
}
