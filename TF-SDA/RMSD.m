function S= RMSD(P_orig,P_comp,epsilon)
    
    P_orig = P_orig(:);
    P_comp = P_comp(:);

    N = length(P_orig);
    
    diff_mean=0;
    buffer = 10000;
   
    for k = 1:buffer:N
        fim = min(k+buffer-1, N);
        diff_temp = P_comp(k:fim) - P_orig(k:fim);
        diff_mean = diff_mean + sum(diff_temp.^2);
        
    end

    S = epsilon*sqrt(diff_mean/N);
end

