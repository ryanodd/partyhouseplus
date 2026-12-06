path_delete(patrolPath);

with (o45__EnemyTop)
    instance_destroy();

with (o45_eBulletTop)
    instance_destroy();

if (hp <= 0)
{
    with (o45__pTop)
    {
        gui_intro = 0;
        gui_dialog = 2;
    }
}
else
{
    with (o45_HackSquare)
    {
        active = true;
        event_user(0);
        alarm[0] = scrIRandomRange(60, 240);
        alarm[2] = 480;
    }
}
