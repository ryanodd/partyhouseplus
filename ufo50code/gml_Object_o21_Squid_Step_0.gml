if (!verify(o21_Waldorf))
    exit;

if (o21_Waldorf.state == o21_Waldorf.LISTENING || o21_Waldorf.state == o21_Waldorf.READING || o21_Waldorf.state == o21_Waldorf.SHOPPING)
{
    deltaX = 0;
    exit;
}

event_inherited();

if (!verify(o21_Game))
    exit;

if (o21_Game.windDirection == -1)
    deltaX = -1.2;
else if (o21_Game.windDirection == 1)
    deltaX = -0.4;
else
    deltaX = -0.8;

if (x <= 16)
{
    x = room_width - 16;
    aX = x;
}
