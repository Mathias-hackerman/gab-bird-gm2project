ymove = rise*(floatspeed - drag*floatspeed*(abs(y-ystart)/height));
if (y > ybottom) rise = -1;
if (y < ytop) rise = 1;
y += ymove;