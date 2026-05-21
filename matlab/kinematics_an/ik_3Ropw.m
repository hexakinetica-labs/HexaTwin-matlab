function theta = ik_3Ropw( robot_parameter, C )
%theta = ik_3Ropw( robot_parameter, C )
%   Computes the inverse kinematics of serial manipulators with an
%   ortho-parallel basis.
%
%   robot_parameter ... [a1, a2, b1, c1, c2, c3, c4]
%   C ... [cx0, cy0, cz0]
%   theta is a matrix with all four possible solutions.
%   (c) Mathias Brandstötter | IACE | UMIT | 2014 | Version 1.4

a1 = robot_parameter(1);
a2 = robot_parameter(2);
b1 = robot_parameter(3);
c1 = robot_parameter(4);
c2 = robot_parameter(5);
c3 = robot_parameter(6);
% c4 is not used in this function

cx0 = C(1);
cy0 = C(2);
cz0 = C(3);

nx1 = sqrt(cx0^2+cy0^2-b1^2)-a1;
s12 = nx1^2+(cz0-c1)^2; % s12 = s1^2
s22 = (nx1+2*a1)^2+(cz0-c1)^2; % s22 = s2^2
k = sqrt(a2^2+c3^2);

theta = ones(3,4)*1i; % alloction

if isreal(nx1)
    if isreal(nx1+a1)
        theta(1,1) = atan2(cy0,cx0)-atan2(b1,nx1+a1);
        theta(1,2) = theta(1,1);
        theta(1,3) = atan2(cy0,cx0)+atan2(b1,nx1+a1)-pi;
        theta(1,4) = theta(1,3);
    end % if

        theta(2,1) = -acos((s12+c2^2-k^2)/(2*s12^0.5*c2))+atan2(nx1,cz0-c1);
        theta(2,2) =  acos((s12+c2^2-k^2)/(2*s12^0.5*c2))+atan2(nx1,cz0-c1);
    if isreal(nx1+2*a1)
        theta(2,3) = -acos((s22+c2^2-k^2)/(2*s22^0.5*c2))-atan2(nx1+2*a1,cz0-c1);
        theta(2,4) =  acos((s22+c2^2-k^2)/(2*s22^0.5*c2))-atan2(nx1+2*a1,cz0-c1);
    end % if

    theta(3,1) =  acos((s12-c2^2-k^2)/(2*c2*k))-atan2(a2,c3);
    theta(3,2) = -acos((s12-c2^2-k^2)/(2*c2*k))-atan2(a2,c3);
    theta(3,3) =  acos((s22-c2^2-k^2)/(2*c2*k))-atan2(a2,c3);
    theta(3,4) = -acos((s22-c2^2-k^2)/(2*c2*k))-atan2(a2,c3);

end % if

% output cosmetics
% theta=theta+pi;
% theta=mod(real(theta),2*pi)+1i*imag(theta);
% theta=theta-pi;

end