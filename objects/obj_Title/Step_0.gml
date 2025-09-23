ymoveTitle = riseTitle*(floatspeedTitle - dragTitle*floatspeedTitle*(abs(y-ystart)/heightTitle));
if (y > ybottomTitle) riseTitle = -1;
if (y < ytopTitle) riseTitle = 1;
y += ymoveTitle;