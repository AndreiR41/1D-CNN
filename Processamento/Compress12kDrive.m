tol = 0.2025; %considerando que o artigo usou a largura total e eu usei metade na implementação

% Caminhos das pastas raiz
pastaEntrada = 'C:\Users\Trabalho\Documents\Dataset 12k drive bearing\SinaisHP';
pastaSaida   = 'C:\Users\Trabalho\Documents\Dataset 12k drive bearing\ComprimidoHP';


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
    sinal = converterSinal(caminhoCompleto, 'DE_time',12000);
    sinal_comp = SDA(sinal, tol); % aqui SDA assume amostragem 12k e transforma em pares de x,y para a saída

    % Salva arquivo com '_comp'
    [~, nome, ~] = fileparts(arquivos(k).name);
    save(fullfile(caminhoSaidaArquivo, [nome '_comp.mat']), 'sinal_comp');
end

disp('Processamento concluído!');

