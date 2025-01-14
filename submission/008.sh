# Which public key signed input 0 in this tx:
#   `e5969add849689854ac7f28e45628b89f7454b83e9699e551ce14b6f90c86163`
# the transaction is segwit and P2WSH, so the last of the three txinwitness is the script which confirms the spend
# the last operation is OP_CHECKSIG so the top of the stack will be the public key required
# there are two public keys in the script, one in the else segment (to be spent after 144 blocks)
# and the other in the "if" statement, which is the first to appear,
# and since the second element of txinwitness is 01 (not 00), this is the final answer and the return value of this function
TRANSACTION=$(bitcoin-cli getrawtransaction e5969add849689854ac7f28e45628b89f7454b83e9699e551ce14b6f90c86163 true)
INPUT=$(echo $TRANSACTION | jq .vin[0])
WITNESS_1_RAW=$(echo $INPUT | jq .txinwitness[0])
WITNESS_2_RAW=$(echo $INPUT | jq .txinwitness[1])
WITNESS_3_RAW=$(echo $INPUT | jq .txinwitness[2])

CUT_LEN_1=$((${#WITNESS_1_RAW} - 1))
SIGNATURE=$(echo $WITNESS_1_RAW | cut -c2-$CUT_LEN_1)
CUT_LEN_2=$((${#WITNESS_2_RAW} - 1))
BRANCH=$(echo $WITNESS_2_RAW | cut -c2-$CUT_LEN_2)
CUT_LEN_3=$((${#WITNESS_3_RAW} - 1))
HEX_SCRIPT=$(echo $WITNESS_3_RAW | cut -c2-$CUT_LEN_3)
DECODED_SCRIPT_SECTION=$(bitcoin-cli decodescript $HEX_SCRIPT)
ASM=$(echo $DECODED_SCRIPT_SECTION | jq .asm)
for word in $ASM;
do
  LENGTH=${#word}
  if [ $LENGTH = 66 ];
  then
    echo $word
    break
  fi
done
