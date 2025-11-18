function taxaCompressao(sinal_original, sinal_comprimido)
    % Função que calcula a taxa de compressão entre sinal original e comprimido
    %
    % Entradas:
    %   sinal_original  -> vetor com o sinal original
    %   sinal_comprimido -> matriz ou vetor do sinal comprimido
    %
    % Saída:
    %   taxa -> taxa de compressão em porcentagem

    N_original = length(sinal_original);
    N_comprimido = length(sinal_comprimido); 

    taxa_comp = (1 - N_comprimido / N_original) ;
    
    fprintf('Pontos originais: %d\n', N_original);
    fprintf('Pontos comprimidos: %d\n', N_comprimido);
    fprintf('Taxa de compressão: %.2f%%\n', taxa_comp* 100); %em porcentagem
    
    %Reconstruindo sinal comprimido para verificar o erro por interpolação
    % comprimido = [t, y]
    t_comp = sinal_comprimido(:,1);
    y_comp = sinal_comprimido(:,2);
    t_orig = sinal_original(:,1);
    sinal_reconstruido = interp1(t_comp, y_comp, t_orig, 'linear');
    

    % Erro de Compressão
    num = sum(abs(sinal_original - sinal_reconstruido));
    den = sum(abs(sinal_original));
    erro_comp = num / den;
    fprintf('Erro de compressão: %.4f\n',  erro_comp);
    
    % Critério de Compressão 1= Bom | 0= Ruim
    criterio_comp = (2*taxa_comp*(1-erro_comp))/(taxa_comp+(1-erro_comp));
    fprintf('Critério de compressão: %.4f\n',  criterio_comp);


%==============================================GRAFICOS==============================================

    figure;  % cria uma figura para os subplots

    % Subplot 1: Sinal Original
    subplot(2,1,1);   % 2 linhas, 1 coluna, posição 1
    plot(sinal_original(:,1), sinal_original(:,2), 'b-', 'DisplayName', 'Original');
    legend; grid on;
    title('Sinal Original');
    xlabel('Tempo'); ylabel('Amplitude');

    % Subplot 2: Sinal Comprimido
    subplot(2,1,2);   % 2 linhas, 1 coluna, posição 2
    plot(sinal_comprimido(:,1), sinal_comprimido(:,2), 'ro-', 'DisplayName', 'Comprimido');
    legend; grid on;
    title('Sinal Comprimido');
    xlabel('Tempo'); ylabel('Amplitude');


end
