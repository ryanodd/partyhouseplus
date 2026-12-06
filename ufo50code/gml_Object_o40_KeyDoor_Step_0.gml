if (!trig)
{
    if (place_meeting(x - 1, y, oPlayer))
    {
        with (o40_Mas)
        {
            if (itemBank[ITEM_KEY])
            {
                scrSfx(sfx_penalty00, 70);
                other.image_speed = 0.2;
                other.trig = true;
            }
        }
    }
}
