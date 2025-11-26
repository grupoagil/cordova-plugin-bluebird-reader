# Guia de Instalação - Cordova Plugin Bluebird Reader v1.2.0

## Pré-requisitos

- **Cordova CLI**: >= 9.0.0
- **Cordova Android**: >= 9.0.0
- **Node.js**: Versão LTS recomendada
- **Android SDK**: API Level 21 ou superior (Android 5.0+)
- **Dispositivo Bluebird**: Com leitor RFID/Barcode compatível

## Instalação

### Opção 1: Instalação Local

```bash
# Remover versão antiga (se existir)
cordova plugin remove cordova-plugin-bluebird-reader

# Instalar a versão corrigida
cordova plugin add /caminho/para/cordova-plugin-bluebird-reader-fixed

# Reconstruir o projeto
cordova clean
cordova build android
```

### Opção 2: Instalação via Git

```bash
# Após publicar em um repositório Git
cordova plugin add https://github.com/seu-usuario/cordova-plugin-bluebird-reader.git#v1.2.0
```

### Opção 3: Adicionar ao config.xml

Adicione ao arquivo `config.xml` do seu projeto:

```xml
<plugin name="cordova-plugin-bluebird-reader" spec="/caminho/para/cordova-plugin-bluebird-reader-fixed" />
```

Ou via Git:

```xml
<plugin name="cordova-plugin-bluebird-reader" spec="https://github.com/seu-usuario/cordova-plugin-bluebird-reader.git#v1.2.0" />
```

## Verificação da Instalação

Após instalar o plugin, verifique se foi instalado corretamente:

```bash
cordova plugin list
```

Você deve ver:
```
cordova-plugin-bluebird-reader 1.2.0 "Bluebird RFID/Barcode Reader Cordova Plugin"
```

## Configurações Adicionais para Android 12+

Para dispositivos Android 12 (API 31) ou superior, você precisa solicitar permissões em tempo de execução. Adicione ao seu código JavaScript:

```javascript
// Verificar e solicitar permissões Bluetooth
function checkBluetoothPermissions() {
    if (typeof cordova !== 'undefined' && cordova.plugins && cordova.plugins.permissions) {
        const permissions = cordova.plugins.permissions;
        
        const requiredPermissions = [
            permissions.BLUETOOTH_CONNECT,
            permissions.BLUETOOTH_SCAN
        ];
        
        permissions.checkPermission(requiredPermissions, function(status) {
            if (!status.hasPermission) {
                permissions.requestPermissions(requiredPermissions, 
                    function(status) {
                        if (status.hasPermission) {
                            console.log("Permissões Bluetooth concedidas");
                        }
                    },
                    function() {
                        console.warn("Permissões Bluetooth negadas");
                    }
                );
            }
        });
    }
}

// Chamar após deviceready
document.addEventListener('deviceready', checkBluetoothPermissions, false);
```

**Nota**: Para usar o código acima, você precisa instalar o plugin de permissões:

```bash
cordova plugin add cordova-plugin-android-permissions
```

## Uso Básico

```javascript
// Aguardar o dispositivo estar pronto
document.addEventListener('deviceready', onDeviceReady, false);

function onDeviceReady() {
    // Conectar ao leitor Bluebird
    bluebirdReader.connect(
        "00:11:22:33:44:55", // Endereço MAC do dispositivo
        function(result) {
            console.log("Conectado:", result);
        },
        function(error) {
            console.error("Erro ao conectar:", error);
        }
    );
    
    // Assinar eventos do leitor
    bluebirdReader.subscribe(
        function(event) {
            console.log("Evento recebido:", event);
            
            switch(event.action) {
                case 'rfidRead':
                    console.log("RFID lido:", event.data);
                    break;
                case 'barcodeRead':
                    console.log("Código de barras lido:", event.data);
                    break;
            }
        },
        function(error) {
            console.error("Erro na assinatura:", error);
        }
    );
}
```

## Solução de Problemas

### Erro: "config file undefined"

Este erro ocorria na versão antiga. Se ainda aparecer:
1. Remova completamente o plugin antigo
2. Limpe o projeto: `cordova clean`
3. Remova a plataforma: `cordova platform remove android`
4. Adicione novamente: `cordova platform add android@latest`
5. Instale o plugin corrigido

### Erro: "Permission denied" no Android 12+

Certifique-se de:
1. Ter adicionado as permissões BLUETOOTH_CONNECT e BLUETOOTH_SCAN
2. Solicitar as permissões em tempo de execução (veja seção acima)
3. Ter o targetSdkVersion adequado no config.xml

### Plugin não funciona após instalação

1. Verifique se o dispositivo é um Bluebird compatível
2. Confirme que a biblioteca `bluebird-sled.jar` está presente em `src/android/libs/`
3. Reconstrua o projeto completamente:
   ```bash
   cordova clean
   cordova platform remove android
   cordova platform add android
   cordova build android
   ```

## Compatibilidade

| Versão | Cordova | Cordova Android | Android API |
|--------|---------|-----------------|-------------|
| 1.2.0  | >=9.0.0 | >=9.0.0        | 21+ (5.0+)  |
| 1.1.0  | >=6.4.0 | >=6.0.0        | 16+ (4.1+)  |

## Suporte

Para problemas ou dúvidas:
- Abra uma issue no repositório GitHub
- Consulte o README.md para documentação da API
- Verifique o CHANGELOG.md para detalhes das mudanças
