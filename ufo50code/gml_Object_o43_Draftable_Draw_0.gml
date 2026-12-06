if (!verify(o43_Game))
    exit;

draw_sprite(s43_Shadow, 0, x, y);

if (flickerTimer)
    flickerTimer--;

if ((flickerTimer % 8) == 0)
    flickerFlag = !flickerFlag;

if (flickerTimer && flickerFlag)
    scrSpriteColored(sprite_index, image_index, x, y, image_xscale, image_yscale, 16777215);
else
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, c_white, 1);

if (special)
{
    var rad = 16;
    var rotSpeed = 5;
    draw_sprite(s43_Special, 0, x + (rad * dcos(specialDegree)), y + (rad * dsin(specialDegree)));
    draw_sprite(s43_Special, 1, x + (rad * dcos(specialDegree - 25)), y + (rad * dsin(specialDegree - 25)));
    draw_sprite(s43_Special, 2, x + (rad * dcos(specialDegree - 50)), y + (rad * dsin(specialDegree - 50)));
    specialDegree += rotSpeed;
    
    if (specialDegree >= 360)
        specialDegree -= 360;
}

if (crying)
{
    if (charID == o43_Game.JON)
        draw_sprite_part_ext(s43_Tears, round(timer / 5) % 4, 18, 0, 16, 32, x + (2 * image_xscale), y - 16, image_xscale, 1, c_white, 1);
    else if (charID != o43_Game.BLORG)
        draw_sprite_ext(s43_Tears, round(timer / 5) % 4, x, y, image_xscale, 1, 0, c_white, 1);
}
