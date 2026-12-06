if (blink > 0)
{
    if (blinkToggle)
        draw_sprite_ext(s45_eFinalTank_Flash, image_index, x, y - z, 1, image_yscale, image_angle, image_blend, image_alpha);
    else
        draw_sprite_ext(sprite_index, image_index, x, y - z, 1, image_yscale, image_angle, image_blend, image_alpha);
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y - z, 1, image_yscale, image_angle, image_blend, image_alpha);
}

if (deathCount > 0)
    exit;

if (laserCount > 200 && laserCount < 240)
{
    draw_set_color(global.palette[2]);
    var _w = laserCount;
    
    if ((laserCount % 2) == 0)
        draw_rectangle(x - 49, 0, x - 34, (y - 50) + floor(image_index), 0);
    
    draw_set_color(global.palette[0]);
}

if (laserCount > 240)
{
    var _w = laserCount;
    
    if (laserCount < 300)
    {
        draw_sprite(s45_eFinalTank_Crosshair, laserCount / 4, laserX - 60, (o45__Game.areaY + o45__Game.areaHeight) - 28);
        draw_set_color(global.palette[2]);
        draw_rectangle(laserX - (10 * min(1, (laserCount - 240) / 30)), 0, laserX + (10 * min(1, (laserCount - 240) / 30)), (o45__Game.areaY + o45__Game.areaHeight) - 18, 0);
        draw_set_color(global.palette[0]);
    }
    
    if ((laserCount % 2) == 1 || (laserCount > 300 && (laserCount % 2) == 0 && laserCount < 350))
    {
        draw_set_color(global.palette[0]);
        
        if (laserCount > 300)
        {
            draw_rectangle((laserX - 64) + (32 * min(2, (laserCount - 300) / 30)), 0, (laserX + 64) - (32 * min(2, (laserCount - 300) / 30)), o45__Game.areaY + o45__Game.areaHeight, 0);
            
            for (var i = 0; i < o45__Game.areaHeight; i += 16)
            {
                draw_sprite(s45_eFinalTank_Laser, laserCount / 4, (laserX - 80) + (32 * min(2, (laserCount - 300) / 30)), o45__Game.areaY + i);
                draw_sprite_ext(s45_eFinalTank_Laser, laserCount / 4, (laserX + 80) - (32 * min(2, (laserCount - 300) / 30)), o45__Game.areaY + i, -1, 1, 0, c_white, 1);
            }
        }
    }
}
