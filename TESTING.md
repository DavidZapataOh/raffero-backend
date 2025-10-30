# Guía de Testing en Remix

Esta guía te ayudará a generar los datos necesarios para probar las funciones `deposit` y `claimPrize` en Remix.

## Prerequisitos

1. Instalar dependencias:
```bash
npm install snarkjs
```

## 1. Generar Commitment para `deposit`

Para la función `deposit`, necesitas calcular el commitment usando tus valores privados.

### Ejecutar:

```bash
node generate-test-data.js commitment <privateKey> <nullifier> <raffleId>
```

### Ejemplo:

```bash
node generate-test-data.js commitment 123456 789012 1
```

Esto te dará el commitment que debes usar en la función `deposit` de Remix.

## 2. Generar Prueba para `claimPrize`

Para la función `claimPrize`, necesitas generar una prueba zk-SNARK completa.

### Paso 1: Crear archivo de entrada

Primero, crea un archivo `input.json` con tus datos. Puedes usar el comando:

```bash
node generate-test-data.js example
```

Esto creará un archivo `input-example.json` con valores de ejemplo. **IMPORTANTE:** Reemplaza todos los valores con datos reales de tu Merkle tree.

### Formato del input.json:

```json
{
  "root": "merkle_root_hash",
  "raffleId": "raffle_id",
  "winnerIndexBits": ["0", "1", "0", ...],  // 20 bits para 20 niveles
  "privateKey": "your_private_key",
  "nullifier": "nullifier_value",
  "pathElements": ["elem0", "elem1", ...],  // 20 elementos (sibling nodes)
  "pathIndices": ["0", "1", "0", ...],      // 20 elementos (direction bits)
  "recipient": "0x1234567890123456789012345678901234567890"
}
```

### Paso 2: Generar la prueba

```bash
node generate-test-data.js proof input.json
```

Este comando:
1. Genera el witness
2. Genera la prueba zk-SNARK
3. Formatea los datos para Remix

### Paso 3: Copiar datos a Remix

El script mostrará los valores formateados. Copia cada sección:

- `_pA`: uint256[2]
- `_pB`: uint256[2][2]
- `_pC`: uint256[2]
- `_pubSignals`: uint256[24]
- `recipient`: address

## Estructura de las Señales Públicas (_pubSignals)

El circuito tiene 24 señales públicas en este orden:
1. `root` - Merkle tree root
2-21. `winnerIndexBits[0]` hasta `winnerIndexBits[19]` - Bits del índice del ganador
22. `raffleId` - ID de la rifa

Las señales 23-24 son outputs:
23. `nullifierHash` - Hash del nullifier
24. `recipientBinding` - Binding con el destinatario

## Notas Importantes

1. **winnerIndexBits**: Debe ser un array de 20 bits (strings "0" o "1") que representan el índice del ganador en binario.

2. **pathElements**: Array de 20 elementos, cada uno es un hash del sibling node en el Merkle path.

3. **pathIndices**: Array de 20 elementos, cada uno es "0" o "1" indicando si el nodo está a la izquierda (0) o derecha (1).

4. **recipient**: Debe ser una dirección Ethereum válida (0x...).

## Ejemplo Completo

```bash
# 1. Generar commitment para deposit
node generate-test-data.js commitment 123456789 987654321 1

# 2. Crear ejemplo de input
node generate-test-data.js example

# 3. Editar input-example.json con tus datos reales

# 4. Generar prueba
node generate-test-data.js proof input-example.json

# 5. Copiar los valores mostrados a Remix
```

## Solución de Problemas

### Error: "snarkjs not found"
Instala snarkjs:
```bash
npm install snarkjs
```

### Error: "Witness generation failed"
Verifica que:
- El archivo `raffle_js/raffle.wasm` existe
- El archivo `input.json` tiene el formato correcto
- Todos los valores están en formato string

### Error: "Proof generation failed"
Verifica que:
- El archivo `raffle_0001.zkey` existe
- El witness se generó correctamente
- Los datos de entrada son válidos

