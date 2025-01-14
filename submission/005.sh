# Create a 1-of-4 P2SH multisig address from the public keys in the four inputs of this tx:
#   `37d966a263350fe747f1c606b159987545844a493dd38d84b070027a895c4517`
TRANSACTION=$(bitcoin-cli getrawtransaction 37d966a263350fe747f1c606b159987545844a493dd38d84b070027a895c4517 true)
ADDRESS_0=$(echo $TRANSACTION | jq .vin[0].txinwitness[1] | cut -c2-67)
ADDRESS_1=$(echo $TRANSACTION | jq .vin[1].txinwitness[1] | cut -c2-67)
ADDRESS_2=$(echo $TRANSACTION | jq .vin[2].txinwitness[1] | cut -c2-67)
ADDRESS_3=$(echo $TRANSACTION | jq .vin[3].txinwitness[1] | cut -c2-67)
MULTISIG_REDEEM_SCRIPT="5121${ADDRESS_0}21${ADDRESS_1}21${ADDRESS_2}21${ADDRESS_3}54ae"
DECODED=$(bitcoin-cli decodescript $MULTISIG_REDEEM_SCRIPT)
echo $DECODED | jq .p2sh | cut -c2-35
