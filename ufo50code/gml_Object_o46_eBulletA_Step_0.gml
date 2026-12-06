event_inherited();

if (speed < 4)
    speed += 0.05;

if (t > 0)
    t--;

var track = instance_position(x, y, o46_Railroad);

if (verify(track) && t == 0)
{
    if (verify(o46_Mas))
        scrSfx(o46_Mas.soundConductorShotB, 45);
    
    t = 15;
    var fx = instance_create(track.x + 8, track.y + 8, oFx2);
    fx.sprite_index = sWCircle;
    fx.image_index = 1;
    fx.depth = -55;
    var bul1 = instance_create(track.x + 8, track.y + 8, o46_eBulletB);
    
    with (bul1)
    {
        var safety = 0;
        direction = direction == (scrRandomRange(0, 3) * 45);
        
        while (!place_meeting(x + lengthdir_x(16, direction), y + lengthdir_y(16, direction), o46_Railroad))
        {
            direction += 90;
            
            if (safety++ >= 6)
                break;
        }
        
        var bulx = instance_create(x, y, o46_eBulletB);
        bulx.direction = direction;
        bulx.t = -7;
        bulx = instance_create(x, y, o46_eBulletB);
        bulx.direction = direction;
        bulx.t = -14;
    }
}
