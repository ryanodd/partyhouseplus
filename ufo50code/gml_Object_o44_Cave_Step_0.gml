if (!active)
    exit;

if (tDamageBlink)
    tDamageBlink--;

var enemy = instance_place(x, y, o44__Enemy);

if (verify(enemy))
{
    if (instance_exists(o44__Game))
    {
        if (!o44__Game.godModeOn)
        {
            tDamageBlink = 3;
            o44__Game.hp -= enemy.damage;
            
            if (o44__Game.hp > 0)
                scrSfx(sfx_damage03, 60);
            
            scrTextPopup(x + 8, y, "-" + string(enemy.damage), 60);
        }
    }
    
    with (enemy)
        instance_destroy();
}

depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 12;
