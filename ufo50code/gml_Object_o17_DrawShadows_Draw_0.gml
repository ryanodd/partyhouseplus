if (!instance_exists(o17__Game))
    exit;

if (wave != o17__Game.wave)
{
    if (waveDly++ >= 30)
    {
        waveDly = 0;
        wave = o17__Game.wave;
    }
}

if (wave == 3)
    exit;

with (oPlayer)
{
    if (visible && sprite_index != -1)
    {
        var drawX = round(x + floor(z * 0.5));
        var drawY = round(y + z);
        scrSpriteColored(sprite_index, image_index, drawX, drawY, image_xscale, image_yscale, other.sColor[other.wave]);
        
        if (type == 2)
        {
            for (var i = p3bombs; i > 0; i--)
            {
                var j = i * 3;
                drawX = round(xTrail[j] + floor(z * 0.5));
                drawY = round(yTrail[j] + z + 6 + (10 * i));
                scrSpriteColored(s17_p3bomb, 0, drawX, drawY, 1, 1, other.sColor[other.wave]);
            }
        }
    }
}

with (o17_Option)
{
    if (visible && sprite_index != -1)
    {
        var drawX = round(x + 10);
        var drawY = round(y + 20);
        scrSpriteColored(sprite_index, n, drawX, drawY, image_xscale, image_yscale, other.sColor[other.wave]);
    }
}

with (o17__Enemy)
{
    if (visible && sprite_index != -1 && hasShadow)
    {
        var drawX = round(x + 10);
        var drawY = round(y + shadowOffY);
        scrSpriteColored(sprite_index, image_index, drawX, drawY, image_xscale, image_yscale, other.sColor[other.wave]);
    }
}

with (o17__Obstacle)
{
    if (visible && sprite_index != -1 && hasShadow)
    {
        var drawX = round(x + 10);
        var drawY = round(y + shadowOffY);
        scrSpriteColored(sprite_index, image_index, drawX, drawY, image_xscale, image_yscale, other.sColor[other.wave]);
    }
}

with (o17_MantisPod)
{
    var drawX = round(x + 10);
    var drawY = round(y + 20);
    scrSpriteColored(sprite_index, image_index, drawX, drawY, image_xscale, image_yscale, other.sColor[other.wave]);
}
