# Only one tx in block 444,431 signals opt-in RBF. What is its txid?
hash=$(bitcoin-cli getblockhash 444431)
block=$(bitcoin-cli getblock $hash)
txs=$(echo $block | jq .tx[])
echo "WRONG"
# FOUND=0
# for tx in $txs; do
#   TX_STR=$(echo $tx | cut -c2-65)
#   RAW_TRANSACTION=$(bitcoin-cli getrawtransaction $TX_STR true)
#   # echo $RAW_TRANSACTION
#   i=0
#   VIN=$(echo $RAW_TRANSACTION | jq .vin[$i])
#   while [ "$VIN" != "null" ];
#   do
#     sequence=$(echo $VIN | jq .sequence)
#     if [ $sequence = 4294967293 ];
#     then
#       FOUND=$(($FOUND + 1))
#       echo $TX_STR
#       break
#     fi
#     i=$(($i + 1))
#     VIN=$(echo $RAW_TRANSACTION | jq .vin[$i])
#   done
#   if [ $FOUND = 1 ];
#   then
#     break
#   fi
# done
