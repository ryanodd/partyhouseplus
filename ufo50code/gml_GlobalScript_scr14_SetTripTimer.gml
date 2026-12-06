function scr14_SetTripTimer(arg0, arg1)
{
    var n = (arg0 * 50) + (arg1 * 20);
    var m = 2 * n;
    
    if (m > 1000)
        m = 1000;
    
    return 1001 - rand(n, m);
}
