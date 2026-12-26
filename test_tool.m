s = struct('cell',[8 6 0],'resolution',10,'pml',1,'eps_bg',2.25); s.objects = [struct('type','cylinder','eps',12,'size',[0.25 Inf],'center',[1 2 0],'angle',0) struct('type','block','eps',9,'size',[2 1 Inf],'center',[0 0 0],'angle',30)];
s.sources = struct('component','Hz','fcen',0.2,'df',0.1,'center',[-2 0 0],'size',[0 4 0]); s.fluxes = struct('name','tr','fcen',0.2,'df',0.1,'nfreq',50,'center',[2 0 0],'size',[0 4 0]); s.run = struct('until',200);
f = [tempname '.ctl']; write_meep_ctl(f,s); t = fileread(f); d = cumsum((t == '(')-(t == ')')); assert(d(end) == 0 && all(d >= 0),'parentheses');
for k = {'(size 8 6 no-size)','(epsilon 2.25)','(radius 0.25) (height infinity)','(e1 0.8660254038 0.5 0)','(component Hz)','(add-flux 0.2 0.1 50','(run-sources+ 200 (at-beginning output-epsilon))','(display-fluxes tr)'}, assert(contains(t,k{1}),'missing %s',k{1}); end
s.run = struct('decay',[50 1e-3],'component','Ez','at',[1 0 0]); write_meep_ctl(f,s); assert(contains(fileread(f),'(stop-when-fields-decayed 50 Ez (vector3 1 0 0) 0.001)'),'decay');
h = fopen(f,'w'); fprintf(h,'junk\nflux1:, 0.15, 1.5, 0.75\nflux1:, 0.2, 2, -1e-3\n'); fclose(h); assert(isequal(read_fluxes(f),[0.15 1.5 0.75; 0.2 2 -1e-3]),'reader'); delete(f);
disp('PASS meep-input-generator');
