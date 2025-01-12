# Which tx in block 257,343 spends the coinbase output of block 256,128?
BLOCK_1_HASH=$(bitcoin-cli getblockhash 256128)
BLOCK_2_HASH=$(bitcoin-cli getblockhash 257343)
BLOCK_1=$(bitcoin-cli getblock $BLOCK_1_HASH)
BLOCK_2=$(bitcoin-cli getblock $BLOCK_2_HASH)
TRANSACTIONS_1=$(echo $BLOCK_1 | jq .tx[])
TRANSACTIONS_2=$(echo $BLOCK_2 | jq .tx[])
BLOCK_1_INDEX=0
for tx in $TRANSACTIONS_1; do
  TX_STR=$(echo $tx | cut -c2-65)
  RAW_TRANSACTION=$(bitcoin-cli getrawtransaction $TX_STR true)
  # echo "checking early transaction ${RAW_TRANSACTION}"
  FOUND=0
  j=0
  VIN=$(echo $RAW_TRANSACTION | jq .vin[$j])
  while [ "$VIN" != "null" ];
  do
    # echo "vinnn $j $VIN"
    COINBASE=$(echo $VIN | jq .coinbase)
    if [ $COINBASE != null ];
    then
      # echo "found the coinbase input!"
      FOUND=1
      break
    fi
    j=$((j + 1))
    VIN=$(echo $RAW_TRANSACTION | jq .vin[$j])
  done
  if [ $FOUND = 1 ];
  then
    # echo "found the coinbase transaction $RAW_TRANSACTION"
    BLOCK_2_INDEX=0
    for tx2 in $TRANSACTIONS_2; do
      TX_STR2=$(echo $tx2 | cut -c2-65)
      RAW_TRANSACTION2=$(bitcoin-cli getrawtransaction $TX_STR2 true)
      # echo "checking later transaction $RAW_TRANSACTION2"
      FOUND2=0
      k=0
      VIN2=$(echo $RAW_TRANSACTION2 | jq .vin[$k])
      while [ "$VIN2" != "null" ];
      do
        # echo "vinnn2 $k $VIN2"
        CANDIDATE_TX_INPUT=$(echo $VIN2 | jq .txid)
        if [ $CANDIDATE_TX_INPUT = $tx ];
        then
          echo $tx2
          FOUND2=1
          break
        fi
        k=$((k + 1))
        VIN2=$(echo $RAW_TRANSACTION2 | jq .vin[$k])
      done
      if [ $FOUND2 = 1 ];
      then
        break
      fi
      # RAW_TRANSACTION=$(bitcoin-cli getrawtransaction $TX_STR true)
      # OUTPUTS=$(echo $RAW_TRANSACTION | jq .vin)
      # echo "$index $RAW_TRANSACTION"
      # break
      BLOCK_2_INDEX=$((BLOCK_2_INDEX + 1))
    done
  fi
  if [ $FOUND = 1 ];
  then
    break
  fi
  BLOCK_1_INDEX=$((BLOCK_1_INDEX + 1))
done

