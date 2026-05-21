function tt = KUKAEulerToMatrix(aDeg, bDeg, cDeg)
    % ABC: Euler angles, A: round z-axis B: round y-axis C: round y-axis
    a = -aDeg * pi / 180;
    b = -bDeg * pi / 180;
    c = -cDeg * pi / 180;
    
    ca = cos(a);
    sa = sin(a);
    cb = cos(b);
    sb = sin(b);
    cc = cos(c);
    sc = sin(c);
    
    tt = zeros(3, 3);
    tt(1, :) = [ca * cb, sa * cc + ca * sb * sc, sa * sc - ca * sb * cc];
    tt(2, :) = [-sa * cb, ca * cc - sa * sb * sc, ca * sc + sa * sb * cc];
    tt(3, :) = [sb, -cb * sc, cb * cc];
end

