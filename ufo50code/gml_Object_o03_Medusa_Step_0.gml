if (!verify(o03_MedusaCon))
    exit;

if (!verify(oPlayer))
    exit;

if (collision_rectangle(x - 16, y - 16, x + 32, y + 32, oPlayer, 0, 0) || collision_rectangle(x - 32, y, x + 48, y + 16, oPlayer, 0, 0) || collision_rectangle(x, y - 32, x + 16, y + 48, oPlayer, 0, 0))
{
    with (o03_MedusaCon)
        trig = true;
}
