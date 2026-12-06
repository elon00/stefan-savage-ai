-- Grounded in stefan-savage-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def stefan_savage_aiUnitCostWei : Nat := 1
def stefan_savage_aiMaxCap : Nat := 10000
def stefan_savage_aiDecimals : Nat := 9
inductive StefanSavageAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
