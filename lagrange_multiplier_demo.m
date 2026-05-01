% lagrange_multiplier_demo.m
%
% A pedagogical Octave demonstration of Lagrange multipliers.
%
% Goal:
%   Find maxima and minima of
%
%       f(x,y) = 0.1*x^2 + 0.1*x*y^2
%
%   subject to the circular constraint
%
%       x^2 + y^2 = 16.
%
% Big idea:
%   On the constraint curve, we can only move along the tangent direction.
%   At a constrained maximum or minimum, f does not increase or decrease
%   in that allowed tangent direction. Therefore grad(f) is perpendicular
%   to the tangent.
%
%   But grad(g) is also perpendicular to the constraint curve g(x,y)=0.
%   So, at constrained extrema, grad(f) and grad(g) must be parallel:
%
%       grad(f) = lambda * grad(g).

clear; close all; clc;

function [ux, uy] = normalize_vectors(vx, vy, desired_length)
  lengths = sqrt(vx.^2 + vy.^2);
  lengths(lengths == 0) = 1;
  ux = desired_length * vx ./ lengths;
  uy = desired_length * vy ./ lengths;
endfunction

more off;

printf("\nLAGRANGE MULTIPLIERS: GEOMETRIC DEMONSTRATION\n");
printf("================================================\n\n");

% Objective and constraint.
f = @(x, y) 0.1*x.^2 + 0.1*x.*y.^2;
g = @(x, y) x.^2 + y.^2 - 16;

% Gradients.
grad_f = @(x, y) [0.2*x + 0.1*y.^2; 0.2*x.*y];
grad_g = @(x, y) [2*x; 2*y];

printf("Objective:  f(x,y) = 0.1*x^2 + 0.1*x*y^2\n");
printf("Constraint: g(x,y) = x^2 + y^2 - 16 = 0\n\n");

printf("The constraint is the circle of radius 4.\n");
printf("Parametrize it as c(t) = (4 cos(t), 4 sin(t)).\n\n");

% Parametrize the constraint circle.
t = linspace(0, 2*pi, 1200);
x = 4*cos(t);
y = 4*sin(t);
z = f(x, y);

% The derivative of c(t), tangent to the constraint circle.
dxdt = -4*sin(t);
dydt =  4*cos(t);

% Directional derivative of f along the constraint.
% Chain rule:
%   d/dt f(c(t)) = grad(f)(c(t)) dot c'(t)
dfdt = (0.2*x + 0.1*y.^2).*dxdt + (0.2*x.*y).*dydt;

printf("Along the circle, f becomes a one-variable function F(t)=f(c(t)).\n");
printf("At constrained maxima/minima, F'(t)=grad(f) dot c'(t)=0.\n\n");

% Analytic Lagrange multiplier solution.
%
% grad(f) = lambda grad(g) gives
%   0.2*x + 0.1*y^2 = 2*lambda*x
%   0.2*x*y           = 2*lambda*y
%   x^2 + y^2         = 16
%
% If y = 0, the circle gives x = +/-4.
% If y != 0, lambda = 0.1*x. Substitution gives
%   y^2 = 16 - x^2
%   2*x + y^2 = 2*x^2
%   3*x^2 - 2*x - 16 = 0
% so x = 8/3 or x = -2.
critical_points = [
   4,              0;
  -4,              0;
   8/3,            4*sqrt(5)/3;
   8/3,           -4*sqrt(5)/3;
  -2,              2*sqrt(3);
  -2,             -2*sqrt(3)
];

critical_values = f(critical_points(:,1), critical_points(:,2));

printf("Solving grad(f) = lambda grad(g), with g=0, gives six points:\n\n");
printf("        x              y              f(x,y)        type\n");
printf("  ----------------------------------------------------------\n");
for k = 1:rows(critical_points)
  point_type = "local";
  if abs(critical_values(k) - max(critical_values)) < 1e-10
    point_type = "maximum";
  elseif abs(critical_values(k) - min(critical_values)) < 1e-10
    point_type = "minimum";
  endif

  printf("  %11.6f    %11.6f    %11.6f    %s\n", ...
    critical_points(k,1), critical_points(k,2), critical_values(k), point_type);
endfor
printf("\n");

% Verify the geometric condition at each critical point.
printf("Parallel-gradient check at the six points:\n");
printf("The 2D cross product ax*by - ay*bx is zero when vectors are parallel.\n\n");
printf("        x              y          cross(grad f, grad g)\n");
printf("  ------------------------------------------------------\n");
for k = 1:rows(critical_points)
  p = critical_points(k,:);
  gf = grad_f(p(1), p(2));
  gg = grad_g(p(1), p(2));
  cross2 = gf(1)*gg(2) - gf(2)*gg(1);
  printf("  %11.6f    %11.6f       % .3e\n", p(1), p(2), cross2);
endfor
printf("\n");

% Demonstrate that grad(g) is perpendicular to the tangent everywhere.
sample_t = pi/5;
sample_x = 4*cos(sample_t);
sample_y = 4*sin(sample_t);
sample_tangent = [-4*sin(sample_t); 4*cos(sample_t)];
sample_grad_g = grad_g(sample_x, sample_y);
sample_dot = dot(sample_grad_g, sample_tangent);

printf("One sample point on the circle:\n");
printf("  c(t)       = (% .6f, % .6f), where t = pi/5\n", sample_x, sample_y);
printf("  c'(t)      = (% .6f, % .6f)\n", sample_tangent(1), sample_tangent(2));
printf("  grad(g)    = (% .6f, % .6f)\n", sample_grad_g(1), sample_grad_g(2));
printf("  grad(g) dot c'(t) = %.3e, so grad(g) is perpendicular to the circle.\n\n", sample_dot);

printf("Opening figures...\n");
printf("Figure 1: surface z=f(x,y), with the constrained path highlighted.\n");
printf("Figure 2: top-down contour view with grad(f), grad(g), and tangent vectors.\n");
printf("Figure 3: one-variable graph F(t)=f(4cos(t),4sin(t)).\n\n");

% ---------- Figure 1: surface and constrained space curve ----------
figure(1);
clf;
[X, Y] = meshgrid(linspace(-5, 5, 90), linspace(-5, 5, 90));
Z = f(X, Y);
surf(X, Y, Z);
shading interp;
colormap(jet(128));
hold on;
plot3(x, y, z, "k", "linewidth", 3);
plot3(critical_points(:,1), critical_points(:,2), critical_values, ...
      "yo", "markersize", 9, "markerfacecolor", "y", "linewidth", 1.5);
hold off;
grid on;
xlabel("x");
ylabel("y");
zlabel("f(x,y)");
title("Surface z=f(x,y) and the constrained path x^2+y^2=16");
view(45, 28);

% ---------- Figure 2: contour plot and gradients ----------
figure(2);
clf;
contour(X, Y, Z, 28);
hold on;
plot(x, y, "k", "linewidth", 2.5);
axis equal;
grid on;
xlabel("x");
ylabel("y");
title("Top view: at extrema, grad(f) and grad(g) are parallel");

% Draw vectors only at the Lagrange points.
% This keeps the picture focused: these are the points where grad(f)
% and grad(g) become parallel.
vx = critical_points(:,1)';
vy = critical_points(:,2)';

gf_x = 0.2*vx + 0.1*vy.^2;
gf_y = 0.2*vx.*vy;
gg_x = 2*vx;
gg_y = 2*vy;
tan_x = -vy;
tan_y =  vx;

% Normalize vectors so the picture teaches direction, not magnitude.
[gf_xn, gf_yn] = normalize_vectors(gf_x, gf_y, 0.75);
[gg_xn, gg_yn] = normalize_vectors(gg_x, gg_y, 0.75);
[tn_xn, tn_yn] = normalize_vectors(tan_x, tan_y, 0.55);

quiver(vx, vy, gg_xn, gg_yn, 0, "r", "linewidth", 1.6);
quiver(vx, vy, gf_xn, gf_yn, 0, "b", "linewidth", 1.6);
quiver(vx, vy, tn_xn, tn_yn, 0, "color", [0.1 0.55 0.1], "linewidth", 1.2);

plot(critical_points(:,1), critical_points(:,2), ...
     "yo", "markersize", 9, "markerfacecolor", "y", "linewidth", 1.5);
legend("level curves of f", "constraint g=0", "grad(g)", "grad(f)", ...
       "tangent to constraint", "Lagrange points", "location", "southoutside");
hold off;

% ---------- Figure 3: one-variable constrained function ----------
figure(3);
clf;
plot(t, z, "b", "linewidth", 2);
hold on;

critical_t = atan2(critical_points(:,2), critical_points(:,1));
negative_angles = critical_t < 0;
critical_t(negative_angles) = critical_t(negative_angles) + 2*pi;
[critical_t, order] = sort(critical_t);
ordered_values = critical_values(order);

plot(critical_t, ordered_values, ...
     "yo", "markersize", 9, "markerfacecolor", "y", "linewidth", 1.5);
plot(t, zeros(size(t)), "k:");

% Add scaled derivative to show that extrema occur when derivative is zero.
scale = 0.20 * (max(z) - min(z)) / max(abs(dfdt));
plot(t, scale*dfdt, "r--", "linewidth", 1.2);

hold off;
grid on;
xlabel("t");
ylabel("value");
title("Constrained problem becomes one-variable: F(t)=f(4cos(t),4sin(t))");
legend("F(t)", "points where F'(t)=0", "zero line", "scaled F'(t)", ...
       "location", "southoutside");
xlim([0, 2*pi]);

printf("Conceptual takeaway:\n");
printf("  grad(g) is normal to the allowed path.\n");
printf("  At a constrained extremum, grad(f) is also normal to that path.\n");
printf("  Therefore grad(f) and grad(g) are parallel there.\n\n");

printf("Done. Inspect the three figures and compare the blue/red arrows at the yellow points.\n\n");

pause;
