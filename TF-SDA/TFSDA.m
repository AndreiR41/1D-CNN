file = 'C:\Users\Trabalho\Documents\CWRU-dataset-main\12k_Drive_End_Bearing_Fault_Data\IR\007\105_0.mat';
fs=12000;
sinal = converterSinal(file, 'DE_time',fs); % caminh,variavel,frequencia de amostragem

% Estimativa de densidade espectral de potência usando Welch
window_size = 512;            % Tamanho da janela
noverlap = 256;               % 50% de sobreposição (512/2)
window = hamming(window_size); % Janela de Hamming
[pxx, f] = pwelch(sinal(:,2),window,noverlap,fs);

% escalando a potencia e frequencia entre 0-1
pxx_rescale = rescale(pxx);
f_rescale = rescale(f);
%plot(f_rescale,pxx_rescale)
%Mean Square Frequency
msf = MSF(pxx_rescale,f_rescale)

tol =0.2025;
sinal_comp = SDA(sinal, tol);
% taxaCompressao(sinal, sinal_comp);

sinal_rec = interp1(sinal_comp(:,1), sinal_comp(:,2), sinal(:,1), 'linear');
[pxx_comp, f_comp] = pwelch(sinal_rec,window,noverlap,fs);
pxx_comp_rescale = rescale(pxx_comp);


S= RMSD(pxx_rescale,pxx_comp_rescale)

figure;
plot(pxx_rescale)

figure;
plot(pxx_comp_rescale)

