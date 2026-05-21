function re = multiplyMatrixVector(a, b)
    len = length(a(1, :));
    re = zeros(1, 3);
    
    if len == 4 % matrix a includes both rotation and the position of the current frame
        for i = 1:3
            re(i) = a(i, 1) * b(1) + a(i, 2) * b(2) + a(i, 3) * b(3) + a(i, 4);
        end
    elseif len == 3 % only rotation
        for i = 1:3
            re(i) = a(i, 1) * b(1) + a(i, 2) * b(2) + a(i, 3) * b(3);
        end
    end
end

