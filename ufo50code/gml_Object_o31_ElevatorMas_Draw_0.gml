var xv = 0;
var yv = 1120;
draw_sprite(s31_ElevatorWallTop, estep, xv + 80, yv + 32);
draw_sprite(s31_ElevatorWallSides, estep, xv + 80, yv + 64);
draw_sprite_ext(s31_ElevatorWallSides, estep, xv + 304, yv + 64, -1, 1, 0, c_white, 1);
draw_sprite(s31_ElevatorChain, estep, xv + 96, yv + 16);
draw_sprite(s31_ElevatorChain, estep, xv + 272, yv + 16);

if (door == 1)
{
    if (estep == 2)
        draw_sprite_part(s31_ElevatorDoor, 0, 0, 16, 64, 16, xv + 160, yv + 32);
    else if (estep == 0)
        draw_sprite(s31_ElevatorDoor, 0, xv + 160, yv + 32);
}

if (door == 2)
{
    if (estep == 2)
    {
        draw_sprite_part(s31_ElevatorDoor, 0, 0, 16, 64, 16, xv + 112, yv + 32);
        draw_sprite_part(s31_ElevatorDoor, 0, 0, 16, 64, 16, xv + 208, yv + 32);
    }
    else if (estep == 0)
    {
        draw_sprite(s31_ElevatorDoor, 0, xv + 112, yv + 32);
        draw_sprite(s31_ElevatorDoor, 0, xv + 208, yv + 32);
    }
}
else if (door == 11)
{
    if (estep == 0)
        draw_sprite(s31_ElevatorDoor, 0, xv + 160, yv + 32);
    else
        draw_sprite_part(s31_ElevatorDoor, 0, 0, 0, 64, 16, xv + 160, yv + 48);
}
else if (door == 12)
{
    if (estep == 0)
    {
        draw_sprite(s31_ElevatorDoor, 0, xv + 112, yv + 32);
        draw_sprite(s31_ElevatorDoor, 0, xv + 208, yv + 32);
    }
    else
    {
        draw_sprite_part(s31_ElevatorDoor, 0, 0, 0, 64, 16, xv + 112, yv + 48);
        draw_sprite_part(s31_ElevatorDoor, 0, 0, 0, 64, 16, xv + 208, yv + 48);
    }
}
