if (state < 10)
{
    if (state == 1 && (t % 6) < 3)
        draw_sprite(sprite_index, image_index, x, y - (ysp * 3));
    
    draw_self();
    exit;
}

draw_sprite(s31_eZalfadorBody, sBody, xBody, yBody);

if (state == 60 && (t % 6) < 2)
    scrSpriteColored(sprite_index, image_index, x, y, 1, 1, global.palette[9]);
else
    draw_self();

for (var i = 0; i < 6; i++)
{
    if (instance_exists(arm[i]))
    {
        for (var j = orbArmNum; j > 0; j--)
        {
            var xb, yb;
            
            if (i < 3)
            {
                xb = xBody - (xArmPos[i][6] * 16);
                yb = (yBody + (yArmPos[i][6] * 16)) - 40;
            }
            else
            {
                xb = xBody + (xArmPos[i - 3][6] * 16);
                yb = (yBody + (yArmPos[i - 3][6] * 16)) - 40;
            }
            
            var xa = arm[i].x;
            var ya = arm[i].y;
            xa = lerp(xa, xb, j / orbArmNum) + xArmsOff[(i * 10) + j];
            ya = lerp(ya, yb, j / orbArmNum);
            var s = max(0, 48 - point_distance(xa, ya, xb, yb));
            ya += (((orbArmNum * 0.5) - abs(j - (orbArmNum * 0.5))) * (s * 0.15));
            draw_sprite(s31_eZalfadorArm, sArm, xa, ya);
        }
    }
}

if (state < 20 || dead)
    exit;

scr31_DrawBossHUD(bossName, life, lifeMax, 5);
