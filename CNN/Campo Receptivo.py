def calc_receptive_field_layers(layers):
    """
    Calcula o campo receptivo considerando o stride acumulado em cada camada.
    
    Args:
        layers: lista de dicionários representando cada camada, ex:
            [{"type":"conv", "k":3, "s":1, "p":1},
             {"type":"pool", "k":2, "s":2, "p":0}]
    
    Returns:
        Lista com o campo receptivo acumulado em cada camada
    """
    rf = 1  # campo receptivo inicial
    stride_acc = 1  # stride acumulado até a camada anterior
    rf_list = []

    for layer in layers:
        k = layer["k"]
        s = layer["s"]
        p = layer.get("p", 0)
        
        # RF acumulado considerando produto de strides anteriores
        rf = rf + (k - 1) * stride_acc
        rf_list.append(rf)
        
        # Atualiza o stride acumulado para a próxima camada
        stride_acc *= s

    return rf_list

# Exemplo: alternando convoluções 3x3 e MaxPool 2x2
layers = [
    {"type":"conv", "k":3, "s":1, "p":1},  
    {"type":"conv", "k":3, "s":1, "p":1},  
    {"type":"pool", "k":2, "s":2, "p":0},   #maxpool
    {"type":"conv", "k":3, "s":1, "p":1},
    {"type":"conv", "k":3, "s":1, "p":1},
    {"type":"pool", "k":2, "s":2, "p":0},   #maxpool
    {"type":"conv", "k":3, "s":1, "p":1},
    {"type":"conv", "k":3, "s":1, "p":1},
    
    
 
   
   
]

rf_per_layer = calc_receptive_field_layers(layers)
print("Campo receptivo camada a camada:", rf_per_layer)
print("Campo receptivo final:", rf_per_layer[-1])
