function S= RMSD(P_orig,P_comp)
    % P_orig : espectro original 
    % P_comp : espectro após TF-SDA
    % epsilon: parâmetro de ajuste
    % S      : métrica do artigo
    
    P_orig = P_orig(:);
    P_comp = P_comp(:);

    % Verificar se interpolar o sinal comprido seria melhor !!!
    N = length(P_orig);
    
    diff_mean=0;
    buffer = 10000;
    % Loop em blocos
    for k = 1:buffer:N
        fim = min(k+buffer-1, N);
        diff_temp = P_comp(k:fim) - P_orig(k:fim);
        diff_mean = diff_mean + sum(diff_temp.^2);
        
    end

    S = sqrt(diff_mean/N);
end

