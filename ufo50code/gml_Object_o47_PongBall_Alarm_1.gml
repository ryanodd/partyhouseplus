if (blockspawned[row] <= blocknum[row])
{
    with (o47_Control)
        scrSfx(soundPongBlockSpawn, 80);
    
    instance_create(blockx[row][blockspawned[row]], blocky[row][blockspawned[row]], o47_PongBlock);
    blockspawned[row] += 1;
    alarm[1] = 5;
}
else if (row < blockrows)
{
    row += 1;
    alarm[1] = 2;
}
