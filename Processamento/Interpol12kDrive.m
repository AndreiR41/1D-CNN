
% Caminhos das pastas raiz
pastaEntrada = 'C:\Users\Trabalho\Documents\Dataset 12k drive bearing\ComprimidoHP';
pastaSaida   = 'C:\Users\Trabalho\Documents\Dataset 12k drive bearing\InterpoladoHP';


%recurso do matlab para encontrar só arquivos .mat recursivamente
arquivos = dir(fullfile(pastaEntrada, '**', '*.mat'));


for k = 1:numel(arquivos)
    % encontra o caminho do arquivo.mat atual
    caminhoCompleto = fullfile(arquivos(k).folder, arquivos(k).name);

    % Cria subpasta de saída equivalente
    relPath = strrep(arquivos(k).folder, pastaEntrada, ''); % caminha relativo da pasta original
    caminhoSaidaArquivo = fullfile(pastaSaida, relPath); % novo caminho para a pasta de saida
    if ~exist(caminhoSaidaArquivo, 'dir')
        mkdir(caminhoSaidaArquivo);
    end

    % Carrega sinal e processa
    comp = load(caminhoCompleto);
    
    x = comp.sinal_comp(:,1);
    y = comp.sinal_comp(:,2);

    % Definir passo desejado
    dx = min(diff(x)); % min[x(i+1)-x(i)]

    % Vetor de pontos para interpolação
    xi = x(1):dx:x(end);

    % Interpolação linear -> trazendo o original de volta
    sinal_rec = interp1(x, y, xi, 'linear');

    % Salva arquivo com 
    [~, nome, ~] = fileparts(arquivos(k).name);
    save(fullfile(caminhoSaidaArquivo, [nome '_rec.mat']), 'sinal_rec');
end

disp('Processamento concluído!');

