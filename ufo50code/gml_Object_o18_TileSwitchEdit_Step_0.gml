if (instance_place(x, y, o18__Block))
{
    if (!pressed)
    {
        scrSfx(sfx_switch02, 50);
        pressed = true;
        o18__Game.editMode = 1;
    }
}
else if (pressed)
{
    scrSfx(sfx_drop00, 30);
    pressed = false;
}
