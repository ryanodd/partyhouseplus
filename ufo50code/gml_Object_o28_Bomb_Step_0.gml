var ufo = instance_place(x, y, oUFO);

if (ufo)
{
    if (ufo != dad)
    {
        mute(sfx_plop00);
        scrSfx(sfx_damage01, 40);
        scrFX(sUFOExplode, 1, x, y);
        
        with (ufo)
        {
            xSpeed *= 0.4;
            ySpeed *= 0.4;
            var bdir = point_direction(other.x, other.y, x, y);
            xSpeed += lengthdir_x(0.5, bdir);
            ySpeed += lengthdir_y(0.5, bdir);
            scr28_Damage();
        }
        
        instance_destroy();
    }
}

if (t++ >= 240)
    instance_destroy();
