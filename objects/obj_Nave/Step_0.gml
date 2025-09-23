ymove3 = rise3*(floatspeed3 - drag3*floatspeed3*(abs(y-ystart)/height3));
if (y > ybottom3) rise3 = -1;
if (y < ytop3) rise3 = 1;
y += ymove3;
