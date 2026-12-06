fuel -= fuelDrain;
fuel = max(fuel, 0);
global.g03_totalFuelUse += fuelDrain;

if (fuel <= 30 && (fuel % 10) == 0)
    noFuelFxTrig = true;
