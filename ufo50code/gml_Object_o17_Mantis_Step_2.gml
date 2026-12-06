event_inherited();

if (!scrOnScreen())
{
    canShoot = false;
}
else if (scrOnScreen() && !canShoot)
{
    canShoot = true;
    alarm[0] = 20;
    alarm[1] = 95;
}

if (instance_exists(pod))
{
    var podAnim = 4;
    
    if (tPod++ >= (podAnim * 4))
        tPod = 0;
    
    if (tPod == (0 * podAnim))
    {
        pod.image_index = 0;
        podYOffset = 0;
    }
    
    if (tPod == (1 * podAnim))
    {
        pod.image_index = 1;
        podYOffset = 1;
    }
    
    if (tPod == (2 * podAnim))
    {
        pod.image_index = 2;
        podYOffset = 2;
    }
    
    if (tPod == (3 * podAnim))
    {
        pod.image_index = 3;
        podYOffset = 1;
    }
    
    pod.x = x;
    pod.y = y + 7 + podYOffset;
}
