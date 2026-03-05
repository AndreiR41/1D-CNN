import os
import shutil
from tqdm import tqdm

origem = r"C:\Users\Trabalho\Documents\Dataset 12k drive bearing\Dataset adaptado HP"
destino = r"C:\Users\Trabalho\Documents\Dataset 12k drive bearing\Dataset_unificadoHP"


os.makedirs(destino, exist_ok=True)

# contar total de arquivos
total_arquivos = 0
for root, _, files in os.walk(origem):
    total_arquivos += len(files)

with tqdm(total=total_arquivos, desc="Copiando arquivos") as pbar:

    for pasta_fonte in os.listdir(origem):
        caminho_fonte = os.path.join(origem, pasta_fonte)
        if not os.path.isdir(caminho_fonte):
            continue

        for classe in os.listdir(caminho_fonte):
            caminho_classe = os.path.join(caminho_fonte, classe)
            if not os.path.isdir(caminho_classe):
                continue

            pasta_destino_classe = os.path.join(destino, classe)
            os.makedirs(pasta_destino_classe, exist_ok=True)

            for arquivo in os.listdir(caminho_classe):

                src = os.path.join(caminho_classe, arquivo)

                nome_base, ext = os.path.splitext(arquivo)
                novo_nome = f"{nome_base}_{pasta_fonte}{ext}"
                dst = os.path.join(pasta_destino_classe, novo_nome)

                shutil.copy2(src, dst)
                pbar.update(1)

print("✅ Dataset unificado com sucesso!")