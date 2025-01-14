# Only one single output remains unspent from block 123,321. What address was it sent to?
# answer 1FPDNNmgwEnKuF7GQzSqUcVQdzSRhz4pgX
BLOCK_HASH=$(bitcoin-cli getblockhash 123321)
BLOCK=$(bitcoin-cli getblock $BLOCK_HASH)
TRANSACTION_IDS=$(echo $BLOCK | jq .tx[])
FINAL_RESULT="no"
# echo "TRANSACTION_IDS $TRANSACTION_IDS"
for tx in $TRANSACTION_IDS; do
  TX_STR=$(echo $tx | cut -c2-65)
  # echo "TX_STR $TX_STR"
  TRANSACTION=$(bitcoin-cli getrawtransaction $TX_STR true)
  OUTPUT_COUNT=0
  CURRENT_OUTPUT=$(echo $TRANSACTION | jq .vout[$OUTPUT_COUNT])
  # echo "CURRENT_OUTPUT $CURRENT_OUTPUT"
  while [ "$CURRENT_OUTPUT" != "null" ];
  do
    TX_OUT=$(bitcoin-cli gettxout $TX_STR $OUTPUT_COUNT)
    # echo "TX_OUT $TX_OUT"
    if [ "$TX_OUT" != "" ];
    then
      FINAL_RESULT=$(echo $TX_OUT | jq .scriptPubKey.address)
      echo $FINAL_RESULT | cut -c2-35
      break
    fi
    OUTPUT_COUNT=$(( OUTPUT_COUNT + 1 ))
    CURRENT_OUTPUT=$(echo $TRANSACTION | jq .vout[$OUTPUT_COUNT])
  done
  # echo "doing if $FINAL_RESULT"
  if [ "$FINAL_RESULT" != "no" ];
  then
    break
  fi
done
