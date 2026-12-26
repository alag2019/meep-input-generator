function plot_meep(s)
%PLOT_MEEP  Draw the xy cross-section (z = 0) of the described simulation.
hold on; C = s.cell/2; rectangle('Position',[-C(1:2) 2*C(1:2)]); rectangle('Position',[-C(1:2)+s.pml 2*C(1:2)-2*s.pml],'LineStyle','--'); t = linspace(0,2*pi,61);
for o = s.objects(:).'
    switch o.type, case 'cylinder', x = o.size(1)*cos(t); y = o.size(1)*sin(t); case 'ellipsoid', x = o.size(1)/2*cos(t); y = o.size(2)/2*sin(t); otherwise, h = min(o.size(1:2),4*C(1:2))/2; x = [-1 1 1 -1]*h(1); y = [-1 -1 1 1]*h(2); end
    a = 0; if isfield(o,'angle') && ~isempty(o.angle), a = o.angle; end, fill(o.center(1)+x*cosd(a)-y*sind(a),o.center(2)+x*sind(a)+y*cosd(a),[0.6 0.75 0.95]);
end
for o = s.sources(:).', plot(o.center(1)+[-1 1]*o.size(1)/2,o.center(2)+[-1 1]*o.size(2)/2,'r.-','LineWidth',2,'MarkerSize',12); end
if isfield(s,'fluxes'), for o = s.fluxes(:).', plot(o.center(1)+[-1 1]*o.size(1)/2,o.center(2)+[-1 1]*o.size(2)/2,'g-','LineWidth',2); end, end
axis equal; axis([-C(1) C(1) -C(2) C(2)]*1.02); box on; xlabel('x'); ylabel('y'); title('blue objects, red sources, green flux planes');
end
