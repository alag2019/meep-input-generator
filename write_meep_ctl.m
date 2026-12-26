function write_meep_ctl(file,s)
%WRITE_MEEP_CTL  Write a MEEP (Scheme) control file from a MATLAB description.
%   s.cell [sx sy sz] (0 = no extent), s.resolution, s.pml, s.eps_bg
%   s.objects  struct array: type 'block'|'cylinder'|'ellipsoid', eps, size (block,
%              ellipsoid: [x y z]; cylinder: [radius height]), center [x y z], and an
%              optional angle (deg, rotation of a block about z). Inf is allowed.
%   s.sources  struct array: component 'Ez'.., fcen, df, center, size
%   s.fluxes   struct array: name, fcen, df, nfreq, center, size
%   s.run      struct: until (time after the sources), or decay [dT tol], component, at
f = fopen(file,'w'); assert(f > 0,'cannot open %s',file); c = onCleanup(@() fclose(f)); v = @(x) strjoin(arrayfun(@num,x,'UniformOutput',false),' ');
z = arrayfun(@num,s.cell,'UniformOutput',false); z(s.cell == 0) = {'no-size'}; fprintf(f,'(set! geometry-lattice (make lattice (size %s)))\n',strjoin(z,' '));
fprintf(f,'(set-param! resolution %s)\n(set! pml-layers (list (make pml (thickness %s))))\n(set! default-material (make dielectric (epsilon %s)))\n(set! geometry (list\n',num(s.resolution),num(s.pml),num(s.eps_bg));
for o = s.objects(:).'
    m = sprintf('(material (make dielectric (epsilon %s))) (center %s)',num(o.eps),v(o.center));
    switch o.type
        case 'cylinder', fprintf(f,'  (make cylinder %s (radius %s) (height %s))\n',m,num(o.size(1)),num(o.size(2)));
        case {'block','ellipsoid'}
            r = ''; if isfield(o,'angle') && ~isempty(o.angle) && o.angle ~= 0, r = sprintf(' (e1 %s) (e2 %s) (e3 0 0 1)',v([cosd(o.angle) sind(o.angle) 0]),v([-sind(o.angle) cosd(o.angle) 0])); end
            fprintf(f,'  (make %s %s (size %s)%s)\n',o.type,m,v(o.size),r);
        otherwise, error('unknown object type %s',o.type);
    end
end
fprintf(f,'))\n(set! sources (list\n');
for o = s.sources(:).', fprintf(f,'  (make source (src (make gaussian-src (frequency %s) (fwidth %s))) (component %s) (center %s) (size %s))\n',num(o.fcen),num(o.df),o.component,v(o.center),v(o.size)); end
fprintf(f,'))\n'); nm = '';
if isfield(s,'fluxes'), for o = s.fluxes(:).', nm = [nm ' ' o.name]; fprintf(f,'(define %s (add-flux %s %s %d (make flux-region (center %s) (size %s))))\n',o.name,num(o.fcen),num(o.df),o.nfreq,v(o.center),v(o.size)); end, end
if isfield(s.run,'decay'), fprintf(f,'(run-sources+ (stop-when-fields-decayed %s %s (vector3 %s) %s) (at-beginning output-epsilon))\n',num(s.run.decay(1)),s.run.component,v(s.run.at),num(s.run.decay(2)));
else, fprintf(f,'(run-sources+ %s (at-beginning output-epsilon))\n',num(s.run.until)); end
if ~isempty(nm), fprintf(f,'(display-fluxes%s)\n',nm); end
end
function t = num(x), if isinf(x), t = 'infinity'; else, t = sprintf('%.10g',x); end, end
