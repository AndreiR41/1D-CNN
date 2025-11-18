function sinal = carregarSinal(file, key_substring)

    if nargin < 2
        key_substring = 'DE_time'; % padrão
    end

    % Carrega o .mat
    data = load(file);

    % Detecta automaticamente a variável pelo nome, no caso DE_time
    vars = fieldnames(data);
    idx = find(contains(vars, key_substring), 1); % dar uma olhada nessa linha

    if isempty(idx)
        error('Nenhuma variável contendo "%s" encontrada em %s', key_substring, file);
    end

    sinal = data.(vars{idx}); % carregando em y o valor do sensor em DE

end
