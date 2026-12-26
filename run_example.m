% 2D bend in a square lattice of rods: write the control file and draw the set-up.
clear; close all; s = struct('cell',[16 16 0],'resolution',20,'pml',1,'eps_bg',1); o = struct('type',{},'eps',{},'size',{},'center',{});
for x = -7.5:7.5, for y = -7.5:7.5, if ~((y == 0.5 && x <= 0.5) || (x == 0.5 && y >= 0.5)), o(end+1) = struct('type','cylinder','eps',8.9,'size',[0.2 Inf],'center',[x y 0]); end, end, end %#ok<SAGROW>
s.objects = o; s.sources = struct('component','Ez','fcen',0.38,'df',0.1,'center',[-6.5 0.5 0],'size',[0 1 0]);
s.fluxes = [struct('name','incident','fcen',0.38,'df',0.1,'nfreq',100,'center',[-4 0.5 0],'size',[0 2 0]) struct('name','transmitted','fcen',0.38,'df',0.1,'nfreq',100,'center',[0.5 6 0],'size',[2 0 0])];
s.run = struct('decay',[50 1e-3],'component','Ez','at',[0.5 6 0]); write_meep_ctl('bend.ctl',s); figure('Color','w'); plot_meep(s); saveas(gcf,'example.png'); disp('bend.ctl written; run it with:  meep bend.ctl | tee bend.out');
