if (stepped)
{
    if (o01_Game.green == false)
    {
        scrSfx(sfx_slash09, 70);
        sprite_index = s01_ButtonPressed;
        o01_Game.green = true;
        scrWin(global.GARDEN_WIN);
    }
}
else
{
    sprite_index = s01_Button;
}

if (stepped && checkCount == 0)
{
    if (!instance_place(x, y - 1, o01__Player) && !instance_place(x, y - 1, obj_floor))
    {
        scrSfx(sfx_select07, 69);
        stepped = false;
        o01_Game.green = false;
    }
}

if (checkCount > 0)
    checkCount -= 1;
