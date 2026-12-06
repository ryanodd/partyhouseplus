draw_self();

for (var i = 0; i < 3; i++)
{
    with (head[i])
    {
        if (!init)
            continue;
        
        for (var j = 0; j < 4; j++)
        {
            var ni = 0;
            
            if (j < 2)
                ni = 1;
            
            if (dflash == 0)
                draw_sprite(s24_eTriyeNeck, ni, xNode[j], yNode[j]);
            else
                scrSpriteColored(s24_ePlantStem, ni, xNode[j], yNode[j], 1, 1, 16777215);
        }
    }
}
