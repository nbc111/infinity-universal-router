#!/bin/bash
set -e  # 命令执行失败时立即退出脚本

# ==================== 配置变量（根据实际情况修改）====================
PRIVATE_KEY="0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80"
RPC_URL="http://127.0.0.1:8545"
LOG_DIR="./logs"
# 步骤4合并日志文件
STEP4_MERGED_LOG="$LOG_DIR/contract_all_deploy.log"
# ==================================================================


# 初始化日志目录和合并日志文件
mkdir -p $LOG_DIR
# 清空历史合并日志（若需要保留历史可删除此句，改用>>追加）
> $STEP4_MERGED_LOG
echo "日志目录已准备：$LOG_DIR，步骤4合并日志：$STEP4_MERGED_LOG"



# 步骤1：设置环境变量
echo -e "\n=== 设置部署环境变量 ==="
export SCRIPT_CONFIG=local-periphery
export PRIVATE_KEY=$PRIVATE_KEY
echo "环境变量设置完成：SCRIPT_CONFIG=$SCRIPT_CONFIG"


# 步骤2：部署合约（新增步骤）
echo -e "\n=== 开始部署合约（日志合并至：$STEP4_MERGED_LOG） ==="

# 1 部署CLPositionDescriptorOffchain
echo -e "\n--- 01 部署CLPositionDescriptorOffchain ---"
echo "=== 01 部署CLPositionDescriptorOffchain（开始于：$(date)） ===" >> $STEP4_MERGED_LOG
nohup forge script script/01_DeployCLPositionDescriptorOffchain.s.sol:DeployCLPositionDescriptorOffChainScript \
  -vvv \
  --rpc-url $RPC_URL \
  --broadcast >> $STEP4_MERGED_LOG 2>&1
echo "01部署完成（日志已写入合并文件）"

# 2 部署CLPositionManager
echo -e "\n--- 02 部署CLPositionManager ---"
echo "=== 02 部署CLPositionManager（开始于：$(date)） ===" >> $STEP4_MERGED_LOG
forge script script/02_DeployCLPositionManager.s.sol:DeployCLPositionManagerScript \
  -vvv \
  --rpc-url $RPC_URL \
  --broadcast >> $STEP4_MERGED_LOG 2>&1
echo "02部署完成（日志已写入合并文件）"

# 3 部署BinPositionManager
echo -e "\n--- 03 部署BinPositionManager ---"
echo "=== 03 部署BinPositionManager（开始于：$(date)） ===" >> $STEP4_MERGED_LOG
forge script script/03_DeployBinPositionManager.s.sol:DeployBinPositionManagerScript \
  -vvv \
  --rpc-url $RPC_URL \
  --broadcast >> $STEP4_MERGED_LOG 2>&1
echo "03部署完成（日志已写入合并文件）"

# 4 部署CLQuoter
echo -e "\n--- 04 部署CLQuoter ---"
echo "=== 04 部署CLQuoter（开始于：$(date)） ===" >> $STEP4_MERGED_LOG
forge script script/04_DeployCLQuoter.s.sol:DeployCLQuoterScript \
  -vvv \
  --rpc-url $RPC_URL \
  --broadcast >> $STEP4_MERGED_LOG 2>&1
echo "04部署完成（日志已写入合并文件）"

# 5 部署BinQuoter
echo -e "\n--- 05 部署BinQuoter ---"
echo "=== 05 部署BinQuoter（开始于：$(date)） ===" >> $STEP4_MERGED_LOG
forge script script/05_DeployBinQuoter.s.sol:DeployBinQuoterScript \
  -vvv \
  --rpc-url $RPC_URL \
  --broadcast >> $STEP4_MERGED_LOG 2>&1
echo "05部署完成（日志已写入合并文件）"

# 6 部署CLMigrator
echo -e "\n--- 06 部署CLMigrator ---"
echo "=== 06 部署CLMigrator（开始于：$(date)） ===" >> $STEP4_MERGED_LOG
forge script script/06_DeployCLMigrator.s.sol:DeployCLMigratorScript \
  -vvv \
  --rpc-url $RPC_URL \
  --broadcast >> $STEP4_MERGED_LOG 2>&1
echo "06部署完成（日志已写入合并文件）"

# 7 部署BinMigrator
echo -e "\n--- 07 部署BinMigrator ---"
echo "=== 07 部署BinMigrator（开始于：$(date)） ===" >> $STEP4_MERGED_LOG
forge script script/07_DeployBinMigrator.s.sol:DeployBinMigratorScript \
  -vvv \
  --rpc-url $RPC_URL \
  --broadcast >> $STEP4_MERGED_LOG 2>&1
echo "07部署完成（日志已写入合并文件）"

# 8 部署MixedQuoter
echo -e "\n--- 08 部署MixedQuoter ---"
echo "=== 08 部署MixedQuoter（开始于：$(date)） ===" >> $STEP4_MERGED_LOG
forge script script/08_DeployMixedQuoter.s.sol:DeployMixedQuoterScript \
  -vvv \
  --rpc-url $RPC_URL \
  --broadcast >> $STEP4_MERGED_LOG 2>&1
echo "08部署完成（日志已写入合并文件）"

# 9 部署CLTickLens
echo -e "\n--- 09 部署CLTickLens ---"
echo "=== 09 部署CLTickLens（开始于：$(date)） ===" >> $STEP4_MERGED_LOG
forge script script/09_DeployCLTickLens.s.sol:DeployCLTickLensScript \
  -vvv \
  --rpc-url $RPC_URL \
  --broadcast >> $STEP4_MERGED_LOG 2>&1
echo "09部署完成（日志已写入合并文件）"

# 10 部署BinPositionManagerHelper
echo -e "\n--- 10 部署BinPositionManagerHelper ---"
echo "=== 10 部署BinPositionManagerHelper（开始于：$(date)） ===" >> $STEP4_MERGED_LOG
forge script script/10_DeployBinPositionManagerHelper.s.sol:DeployBinPositionManagerHelper \
  -vvv \
  --rpc-url $RPC_URL \
  --broadcast >> $STEP4_MERGED_LOG 2>&1
echo "10部署完成（日志已写入合并文件）"


# 完成提示
echo -e "\n=== 所有部署流程执行完毕 ==="
