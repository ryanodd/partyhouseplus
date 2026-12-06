image_speed = 0.2;
enemy = instance_place(x, y, o07__Enemy);

if (!instance_exists(enemy))
    enemy = instance_place(x, y, o07__EnemyMoveable);

if (instance_exists(enemy))
{
    with (enemy)
    {
        if (invincibility == 0)
        {
            hp -= 40;
            invincibility = 10;
            blink = 10;
            alarm[11] = 1;
        }
    }
}
