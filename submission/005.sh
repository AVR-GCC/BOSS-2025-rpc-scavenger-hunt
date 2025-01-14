# Create a 1-of-4 P2SH multisig address from the public keys in the four inputs of this tx:
#   `37d966a263350fe747f1c606b159987545844a493dd38d84b070027a895c4517`
TRANSACTION=$(bitcoin-cli getrawtransaction 37d966a263350fe747f1c606b159987545844a493dd38d84b070027a895c4517 true)
VOUT_0=$(echo $TRANSACTION | jq .vin[0].vout)
VOUT_1=$(echo $TRANSACTION | jq .vin[1].vout)
VOUT_2=$(echo $TRANSACTION | jq .vin[2].vout)
VOUT_3=$(echo $TRANSACTION | jq .vin[3].vout)
TX_ID_0=$(echo $TRANSACTION | jq .vin[0].txid | cut -c2-65)
TX_ID_1=$(echo $TRANSACTION | jq .vin[1].txid | cut -c2-65)
TX_ID_2=$(echo $TRANSACTION | jq .vin[2].txid | cut -c2-65)
TX_ID_3=$(echo $TRANSACTION | jq .vin[3].txid | cut -c2-65)
TRANSACTION_0=$(bitcoin-cli getrawtransaction $TX_ID_0 true)
TRANSACTION_1=$(bitcoin-cli getrawtransaction $TX_ID_1 true)
TRANSACTION_2=$(bitcoin-cli getrawtransaction $TX_ID_2 true)
TRANSACTION_3=$(bitcoin-cli getrawtransaction $TX_ID_3 true)
ADDRESS_0=$(echo $TRANSACTION_0 | jq .vout[$VOUT_0].scriptPubKey.hex | cut -c2-45)
ADDRESS_1=$(echo $TRANSACTION_1 | jq .vout[$VOUT_1].scriptPubKey.hex | cut -c2-45)
ADDRESS_2=$(echo $TRANSACTION_2 | jq .vout[$VOUT_2].scriptPubKey.hex | cut -c2-45)
ADDRESS_3=$(echo $TRANSACTION_3 | jq .vout[$VOUT_3].scriptPubKey.hex | cut -c2-45)
MULTISIG_REDEEM_SCRIPT="51$ADDRESS_0$ADDRESS_1$ADDRESS_2${ADDRESS_3}54ae"
DECODED=$(bitcoin-cli decodescript $MULTISIG_REDEEM_SCRIPT)
echo $DECODED | jq .p2sh | cut -c2-35
