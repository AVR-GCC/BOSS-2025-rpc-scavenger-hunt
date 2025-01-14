# How many new outputs were created by block 123,456?
hash=$(bitcoin-cli getblockhash 123456)
block=$(bitcoin-cli getblock $hash)
TRANSACTIONS=$(echo $block | jq .tx[])
ACC=0
for tx in $TRANSACTIONS; do
  TX_STR=$(echo $tx | cut -c2-65)
  RAW_TRANSACTION=$(bitcoin-cli getrawtransaction $TX_STR true)
  i=0
  VOUT=$(echo $RAW_TRANSACTION | jq .vout[$i])
  while [ "$VOUT" != "null" ];
  do
    i=$(($i + 1))
    ACC=$(($ACC + 1))
    VOUT=$(echo $RAW_TRANSACTION | jq .vout[$i])
  done
done
echo $ACC
