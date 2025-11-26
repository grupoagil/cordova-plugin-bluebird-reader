# Changelog - Cordova Plugin Bluebird Reader

## Versão 1.2.0 - Correções para Cordova Moderno

### Mudanças Principais

#### 1. Correção do config-file target
**Problema**: O plugin estava tentando modificar `res/xml/config.xml`, que não existe mais nas versões modernas do Cordova Android.

**Solução**: 
- Alterado de `target="res/xml/config.xml" parent="/widget"` 
- Para `target="config.xml" parent="/*"`

Isso corrige o erro:
```
config file undefined requested for changes not found at [...]/platforms/android/undefined
```

#### 2. Atualização da estrutura de diretórios Android
**Problema**: O plugin usava a estrutura antiga de diretórios do Cordova Android.

**Solução**: 
- Alterado de `target-dir="src/land/cookie/cordova/plugin/bluebirdreader"`
- Para `target-dir="app/src/main/java/land/cookie/cordova/plugin/bluebirdreader"`

Isso é compatível com a estrutura Gradle moderna do Cordova Android 9+.

#### 3. Adição de permissões Bluetooth modernas
**Problema**: Android 12+ (API 31+) requer novas permissões para Bluetooth.

**Solução**: Adicionadas as permissões:
- `android.permission.BLUETOOTH_CONNECT`
- `android.permission.BLUETOOTH_SCAN`

Essas permissões são necessárias para dispositivos Android 12 e superiores.

#### 4. Atualização das engines
**Problema**: O plugin não especificava requisitos mínimos de versão.

**Solução**: Adicionado requisito de:
- Cordova >= 9.0.0
- Cordova Android >= 9.0.0

#### 5. Remoção do atributo mode="merge"
**Problema**: O atributo `mode="merge"` no config-file do AndroidManifest pode causar conflitos.

**Solução**: Removido o atributo, pois o comportamento padrão já é adequado.

### Compatibilidade

- **Cordova**: >= 9.0.0
- **Cordova Android**: >= 9.0.0
- **Android API**: Compatível com Android 12+ (API 31+)

### Como Instalar

```bash
cordova plugin add /caminho/para/cordova-plugin-bluebird-reader-fixed
```

Ou via Git (após publicar):
```bash
cordova plugin add https://github.com/seu-usuario/cordova-plugin-bluebird-reader.git
```

### Notas de Migração

Se você estava usando a versão 1.1.0:
1. Remova o plugin antigo: `cordova plugin remove cordova-plugin-bluebird-reader`
2. Instale a nova versão: `cordova plugin add /caminho/para/plugin`
3. Reconstrua o projeto: `cordova clean && cordova build android`

### Problemas Conhecidos

- Para Android 12+, você precisará solicitar as permissões BLUETOOTH_CONNECT e BLUETOOTH_SCAN em tempo de execução
- A biblioteca bluebird-sled.jar incluída deve ser compatível com a versão do Android que você está usando
