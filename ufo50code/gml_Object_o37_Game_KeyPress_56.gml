exit;
shop[0] = 0;
shop[1] = 1;
shop[2] = 2;
shop[3] = 3;
shop[4] = 4;
shop[5] = 5;
shop[6] = 6;

for (i = 0; i < 50; i++)
{
    n = rand(0, 6);
    m = rand(0, 6);
    k = shop[n];
    shop[n] = shop[m];
    shop[m] = k;
}
