# How many satoshis did this transaction pay for fee?:
#  `c346d9277128f5d67740f8847f11aff5cef440b6d102fcd5ddcdb40d9a12df42`
RAW_TRANSACTION=$(bitcoin-cli getrawtransaction c346d9277128f5d67740f8847f11aff5cef440b6d102fcd5ddcdb40d9a12df42 true)
i=0
OUT=0
VOUT=$(echo $RAW_TRANSACTION | jq .vout[$i])
while [ "$VOUT" != "null" ];
do
  i=$(($i + 1))
  value=$(echo $VOUT | jq .value)
  OUT=$(echo "$OUT + $value" | bc)
  VOUT=$(echo $RAW_TRANSACTION | jq .vout[$i])
done
j=0
IN=0
VIN=$(echo $RAW_TRANSACTION | jq .vin[$j])
while [ "$VIN" != "null" ];
do
  IN_TRANSACTION_ID=$(echo $VIN | jq .txid | cut -c2-65)
  IN_TRANSACTION_INDEX=$(echo $VIN | jq .vout)
  IN_RAW_TRANSACTION=$(bitcoin-cli getrawtransaction $IN_TRANSACTION_ID true)
  OUTPUT=$(echo $IN_RAW_TRANSACTION | jq .vout[$IN_TRANSACTION_INDEX])
  value=$(echo $OUTPUT | jq .value)
  IN=$(echo "$IN + $value" | bc)
  j=$(($j + 1))
  VIN=$(echo $RAW_TRANSACTION | jq .vin[$j])
done
BTC=$(echo "$IN - $OUT" | bc)
echo "$BTC * 10^8" | bc | cut -c1-4
