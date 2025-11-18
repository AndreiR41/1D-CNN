 % Sinal: matriz (x,y)
 % Tolerância : largura do portão
 % Comprimido: matriz de pontos comprimidos [x, y] (coleção de retas)
 % Tamanho do sinal : 10 segundos, 30 ...
function sinal_comprimido = SDA(sinal, tolerancia)
  
    x = sinal(:,1); %primeira linha x
    y = sinal(:,2); %segunda linha y
    
    
  
    % Inicialização
    n = length(x);                    % tamanho do sinal
    sinal_comprimido = [x(1), y(1)];  % Primeiro ponto sempre entra (Comçea em 1)
    indice_pivo = 1;                  % pivo para o portao (inicio)
    lim_sup = inf;                    % inclinação máxima 
    lim_inf = -inf;                   % inclinação mínima
    %procurar proximo ponto (i +1)
    i = 2;
    while i <=n
        %ponto atual (i)
        x_atual=x(i);
        y_atual=y(i);

        %ponto para o pivot 
        x_pivo=x(indice_pivo); % aqui serve para pegar o valor anterior ao atual e criar a inclinação
        y_pivo=y(indice_pivo);
        
        % Calcula inclinações com a tolerância desejada (atual+-tolerancia-pivo)/(atual-pivo) = (y+tol)/x
        sup_atual = (y_atual+tolerancia-y_pivo)/(x_atual-x_pivo);
        inf_atual = (y_atual-tolerancia-y_pivo)/(x_atual-x_pivo);

        %atualizacao dos limites
        lim_sup= min(lim_sup,sup_atual);
        lim_inf= max(lim_inf,inf_atual);

        % se o portao fechou( sem espaço entre os limites inf e sup)
        if lim_sup < lim_inf
            sinal_comprimido= [sinal_comprimido;x(i-1),y(i-1)]; %adiciona o ultimo ponto valido
            indice_pivo= i-1; % o pivo agora é o ultmo ponto valido
            %reinicializa
            lim_sup=  inf;
            lim_inf= -inf;
        else
            i= i+1; % vai passando de pontos até o portão fechar
        end
    end
    sinal_comprimido = [sinal_comprimido; x(end), y(end)];
end