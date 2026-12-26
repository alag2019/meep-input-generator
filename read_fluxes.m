function d = read_fluxes(file)
%READ_FLUXES  Numbers of the "flux1:, f, a, b, ..." lines of a MEEP output file.
t = regexp(fileread(file),'flux1:,\s*([^\r\n]*)','tokens'); d = cell2mat(cellfun(@(c) sscanf(strrep(c{1},',',' '),'%f').',t(:),'UniformOutput',false));
end
