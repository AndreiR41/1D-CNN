%Carregando o sinal de teste e suas características
file = 'C:\Users\Trabalho\Documents\CWRU-dataset-main\12k_Drive_End_Bearing_Fault_Data\IR\007\105_0.mat';
fs=12000;
sinal = converterSinal(file, 'DE_time',fs); % caminh,variavel,frequencia de amostragem
% Parametros para a estimativa da PSD com Welch
window_size = 512;           
noverlap = 256;               
window = hamming(window_size); 
nfft=512;
epsilon = 3;
%Parametros que serão alterados no decorrer do loop
tol =1.0;
msf = 0.1;
S= 10.0;

%Loop principal do TF-SDA
iterations= 0;
while(msf<S)
    % para acelerar a convergencia
    if (S > 2*msf)
        tol= tol/2;
    else
        tol= 0.9*tol;
    end
    
    %compressão
    sinal_comp = SDA(sinal, tol);

    %estimando a PSD de ambos o sinais
    [pxx, f] = pwelch(sinal(:,2),window,noverlap,nfft,fs);%x,window,noverlap,f,fs

    sinal_rec = interp1(sinal_comp(:,1), sinal_comp(:,2), sinal(:,1), 'linear');
    [pxx_comp, f_comp] = pwelch(sinal_rec,window,noverlap,nfft,fs);

    %normalizando entre 0 e 1 para analise das metricas
    pxx_rescale = rescale(pxx);
    f_rescale = rescale(f);

    pxx_comp_rescale = rescale(pxx_comp);

    %calculo de MSF e S
    msf = MSF(pxx_rescale,f_rescale);
    S= RMSD(pxx_rescale,pxx_comp_rescale,epsilon); %constante para aplicações práticas
    
    iterations= iterations+1;
    if iterations >= 10000
        fprintf('Limite de 10000 iterações atingido!\n');
        break;  % Sai do loop imediatamente
    end
    
    fprintf('Iteração %d - MSF: %.4f, S: %.4f, tol: %.4f\n', iterations, msf, S,tol);
end

taxaCompressao(sinal, sinal_comp);

%comparando o espectro
figure;
subplot(1,2,1);
plot(pxx_rescale);
title('Sinal Original');
subplot(1,2,2);
plot(pxx_comp_rescale);
title('Sinal Comprimido');


