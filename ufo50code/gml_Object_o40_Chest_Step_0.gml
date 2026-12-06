if (state == 1)
{
    if (special)
    {
        if (t == 0)
        {
            with (o40_Mas)
            {
                if (itemBank[ITEM_ROD])
                    other.type = 8;
            }
        }
    }
    
    if (t++ >= 30)
    {
        content = instance_create(x, y, content);
        content.conType = type;
        content.image_index = type;
        instance_destroy();
    }
}
