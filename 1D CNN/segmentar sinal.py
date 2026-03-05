import os
import numpy as np
import torch
from scipy.io import loadmat
from tqdm import tqdm

# Configuração de diretórios
base_dir = r"C:\Users\Trabalho\Documents\Dataset 12k drive bearing\InterpoladoHP"
output_dir = r"C:\Users\Trabalho\Documents\Dataset 12k drive bearing\DatasetUnidimensionalHP"

tamanho_janela = 5000
total_segmentos = 0

os.makedirs(output_dir, exist_ok=True)

# Contar total de arquivos para barra de progresso
total_arquivos_mat = 0
for root, dirs, files in os.walk(base_dir):
    for file in files:
        if file.endswith(".mat"):
            total_arquivos_mat += 1

print(f"📊 Processando {total_arquivos_mat} arquivos .mat...")

with tqdm(total=total_arquivos_mat, desc="Processamento", unit="arquivo") as pbar:
    for root, dirs, files in os.walk(base_dir):
        for file in files:
            if not file.endswith(".mat"):
                continue

            file_path = os.path.join(root, file)
            data = loadmat(file_path)
            sinal = data['sinal_rec'].squeeze()

            # Padding para ajustar ao tamanho da janela
            resto = len(sinal) % tamanho_janela
            if resto != 0:
                padding = tamanho_janela - resto
                sinal = np.concatenate([sinal, np.zeros(padding)])

            segmentos = sinal.reshape(-1, tamanho_janela)
            total_segmentos += len(segmentos)

            # Extrai o nome da classe (segunda subpasta)
            relative_path = os.path.relpath(root, base_dir)
            partes = relative_path.split(os.sep)
            classe = partes[1] if len(partes) > 1 else partes[0]
            
            # Cria pasta da classe no output_dir
            pasta_classe = os.path.join(output_dir, classe)
            os.makedirs(pasta_classe, exist_ok=True)

            # Salvar segmentos
            for i, segmento in enumerate(segmentos):
                segmento_tensor = torch.from_numpy(segmento).float()
                nome_arquivo = f"{file.replace('.mat', '')}_seg{i:04d}.pt"
                save_path = os.path.join(pasta_classe, nome_arquivo)
                torch.save(segmento_tensor, save_path)

            pbar.update(1)
            pbar.set_description(f"Processamento - {file} ({len(segmentos)} segmentos)")

print(f"\n✅ Dataset processado e salvo com sucesso!")
print(f"📊 Total de segmentos processados: {total_segmentos}")
print(f"📁 Arquivos salvos em: {output_dir}")