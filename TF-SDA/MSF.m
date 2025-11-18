function msf = MSF(P_orig,f_orig)
    % MSF - Mean Square Frequency

    % Garantir que sejam vetores coluna 
    P_orig = P_orig(:);
    f_orig = f_orig(:);


    num = 0;
    den = 0;
    buffer = 10000;  
    msf =0;
      
    
    for k = 1:buffer:length(f_orig)
        %pegar o menor valor entre o tamanho do buffer e o ultimo valor do sinal
        fim = min(k+buffer-1, length(f_orig));
        %10000,20000,...
        f_temp = f_orig(k:fim);
        P_temp = P_orig(k:fim);
        
        % acumula numerador e denominador
        num = num + sum((f_temp.^2).*P_temp);
        den = den + sum(P_temp);
    end
 
    msf= num/den;
    
end
