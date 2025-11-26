#!/bin/bash

# Script de Instalação - Cordova Plugin Bluebird Reader v1.2.0
# Este script automatiza a instalação do plugin corrigido

set -e

echo "=========================================="
echo "Cordova Plugin Bluebird Reader v1.2.0"
echo "Script de Instalação Automatizada"
echo "=========================================="
echo ""

# Verificar se está em um projeto Cordova
if [ ! -f "config.xml" ]; then
    echo "❌ ERRO: Este script deve ser executado na raiz de um projeto Cordova."
    echo "   Arquivo config.xml não encontrado."
    exit 1
fi

echo "✅ Projeto Cordova detectado"
echo ""

# Verificar se Cordova está instalado
if ! command -v cordova &> /dev/null; then
    echo "❌ ERRO: Cordova CLI não está instalado."
    echo "   Instale com: npm install -g cordova"
    exit 1
fi

CORDOVA_VERSION=$(cordova -v)
echo "✅ Cordova CLI versão: $CORDOVA_VERSION"
echo ""

# Perguntar o caminho do plugin
echo "Digite o caminho completo para o diretório do plugin corrigido:"
echo "(Exemplo: /home/usuario/cordova-plugin-bluebird-reader-fixed)"
read -r PLUGIN_PATH

if [ ! -d "$PLUGIN_PATH" ]; then
    echo "❌ ERRO: Diretório não encontrado: $PLUGIN_PATH"
    exit 1
fi

if [ ! -f "$PLUGIN_PATH/plugin.xml" ]; then
    echo "❌ ERRO: plugin.xml não encontrado em: $PLUGIN_PATH"
    exit 1
fi

echo ""
echo "✅ Plugin encontrado: $PLUGIN_PATH"
echo ""

# Remover versão antiga
echo "🔄 Removendo versão antiga do plugin (se existir)..."
cordova plugin remove cordova-plugin-bluebird-reader 2>/dev/null || echo "   Nenhuma versão anterior encontrada"
echo ""

# Limpar projeto
echo "🧹 Limpando projeto..."
cordova clean
echo ""

# Instalar plugin corrigido
echo "📦 Instalando plugin corrigido..."
cordova plugin add "$PLUGIN_PATH"
echo ""

# Verificar instalação
echo "🔍 Verificando instalação..."
if cordova plugin list | grep -q "cordova-plugin-bluebird-reader"; then
    echo ""
    echo "=========================================="
    echo "✅ INSTALAÇÃO CONCLUÍDA COM SUCESSO!"
    echo "=========================================="
    echo ""
    cordova plugin list | grep cordova-plugin-bluebird-reader
    echo ""
    echo "Próximos passos:"
    echo "1. Execute: cordova build android"
    echo "2. Teste o plugin em seu dispositivo Bluebird"
    echo "3. Consulte INSTALLATION.md para mais informações"
    echo ""
else
    echo ""
    echo "❌ ERRO: Plugin não foi instalado corretamente."
    echo "   Execute 'cordova plugin list' para verificar."
    exit 1
fi
