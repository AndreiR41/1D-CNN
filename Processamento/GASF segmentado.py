#pix parcelado em 1024 vezes sem juros
import os
import numpy as np
from scipy.io import loadmat
from pyts.image import GramianAngularField
from PIL import Image
from tqdm import tqdm 
import torch

#pasta origem e destino
base_dir = r"C:\Users\Trabalho\Documents\Dataset 12k drive bearing\Interpolado"
output_dir = r"C:\Users\Trabalho\Documents\Dataset 12k drive bearing\Dataset adaptado"
os.makedirs(output_dir, exist_ok=True) #cria a pasta se ela não existir
# inicializar
gasf = GramianAngularField(method='summation', image_size=1024) # a partir dessa dimensao determina o receptive field !!
tamanho_janela = 1024

# percorrer as subpastas
for root, dirs, files in os.walk(base_dir):
    for file in files:
        if not file.endswith(".mat"):
            continue

        file_path = os.path.join(root, file) # encontra o caminho do arquivo .mat
        data = loadmat(file_path) # carregando o arquivo nesse caminho
        sinal = data['sinal_rec'].squeeze() # no interpolado usei a key 'sinal_rec' para representar o reconstruido no dicionario
        # segmentacao em janelas de 1024
        # preencher com zeros para o resto ser divisivel
        resto = len(sinal) % tamanho_janela
        if resto != 0:
            padding = tamanho_janela - resto
            sinal = np.concatenate([sinal, np.zeros(padding)])  # completa com zeros no final
        segmentos = sinal.reshape(-1, tamanho_janela) # matriz de N linhas por tamanho da janela colunas

        # preparando a pasta destino para as classes do dataset
        relative_path = os.path.relpath(root, base_dir)
        first_folder = relative_path.split(os.sep)[0]  # pega só a primeira subpasta
        save_dir = os.path.join(output_dir, first_folder)
        os.makedirs(save_dir, exist_ok=True)

# ----------------------------------------------------------------CONTINUAR AQUI--------------------------------------
        #gerando a imagem para cada segmento
        for i, segmento in enumerate(tqdm(segmentos, desc=f"{file} ({first_folder})", unit="segmento", leave=False)):
            X = segmento.reshape(1, -1)
            X_gasf = gasf.fit_transform(X)[0] # conversão em uma imagem 2D
            
            #salvando o arquivo , tenho que ver se é melhor salvar
            # Convert to tensor once
            gasf_tensor = torch.from_numpy(X_gasf).float().unsqueeze(0)  # (1, 128, 128)

            nome_arquivo = f"{file.replace('.mat', '')}_seg{i:04d}.pt"
            save_path = os.path.join(save_dir, nome_arquivo)
        
            # Save only once to the correct path
            torch.save(gasf_tensor, save_path)

        print(f"✅ {file} → {len(segmentos)} segmentos salvos em {save_dir}")







