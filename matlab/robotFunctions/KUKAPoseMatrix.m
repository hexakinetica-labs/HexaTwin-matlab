function tt = KUKAPoseMatrix(x, y, z, aDeg, bDeg, cDeg)
    a = -aDeg * pi / 180;
    b = -bDeg * pi / 180;
    c = -cDeg * pi / 180;
    
    ca = cos(a);
    sa = sin(a);
    cb = cos(b);
    sb = sin(b);
    cc = cos(c);
    sc = sin(c);
    
    tt = zeros(4, 4);
    tt(1, :) = [ca * cb, sa * cc + ca * sb * sc, sa * sc - ca * sb * cc, x];
    tt(2, :) = [-sa * cb, ca * cc - sa * sb * sc, ca * sc + sa * sb * cc, y];
    tt(3, :) = [sb, -cb * sc, cb * cc, z];
    tt(4, :) = [0, 0, 0, 0];
end
