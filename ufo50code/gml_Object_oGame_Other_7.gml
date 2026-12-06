if (fadeStyle == 1)
{
    if (sprite_index == sFadeOutDither)
    {
        sprite_index = sFadeBlack;
        fadeOut = false;
    }
    else if (sprite_index == sFadeBlack)
    {
        sprite_index = sFadeInDither;
        fadeIn = true;
    }
    else if (sprite_index == sFadeInDither)
    {
        sprite_index = -1;
        fadeIn = false;
    }
}
else if (sprite_index == sFadeOutDiamond)
{
    sprite_index = sFadeBlack;
    fadeOut = false;
}
else if (sprite_index == sFadeBlack)
{
    sprite_index = sFadeInDiamond;
    fadeIn = true;
}
else if (sprite_index == sFadeInDiamond)
{
    sprite_index = -1;
    fadeIn = false;
}
