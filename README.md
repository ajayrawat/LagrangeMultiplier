# Lagrange Multiplier Interactive Demo

An interactive teaching demo for understanding the geometric idea behind
Lagrange multipliers.

The example studies

```text
f(x, y) = 0.1x^2 + 0.1xy^2
```

subject to the circular constraint

```text
x^2 + y^2 = 16
```

The key idea is that at constrained extrema, the objective gradient and the
constraint gradient become parallel:

```text
grad f = lambda grad g
```

## Files

- `index.html` - modern interactive browser demonstration.
- `lagrange_multiplier_demo.m` - Octave script version of the same concept.
- `AGENTS.md` - lecture notes and project instructions.

## Browser Demo

Open `index.html` directly in a browser.

From WSL/Windows Explorer, the file may be available at:

```text
\\wsl$\Ubuntu\home\rawat\workspace\vibeCoding\LagrangeMultiplier\index.html
```

The HTML demo includes:

- draggable point on the constraint circle,
- objective and constraint gradients,
- tangent vector,
- contour lines for both `f` and `g`,
- rotatable and zoomable surface plot,
- one-variable reduction `F(t)=f(4cos(t),4sin(t))`,
- LaTeX-rendered mathematical explanation.

LaTeX rendering uses MathJax from a CDN, so internet access is needed for the
best formula rendering. The interactive demo itself works without a build step.

## Octave Demo

Run:

```bash
octave lagrange_multiplier_demo.m
```

The Octave script prints the analytic Lagrange multiplier solution and opens
figures showing the surface, constraint circle, gradients, and reduced
one-variable function.

## GitHub Pages

After pushing this repository to GitHub, enable GitHub Pages:

1. Go to repository **Settings**.
2. Open **Pages**.
3. Set source to **Deploy from a branch**.
4. Select branch `main` and folder `/root`.
5. Save.

The hosted demo will be available at:

```text
https://YOUR_USERNAME.github.io/LagrangeMultiplier/
```

## Reference

Reference lecture: <https://www.youtube.com/watch?v=8s8m72UjdT8>

Vibe coded with Codex. Developed by Ajay Rawat.
