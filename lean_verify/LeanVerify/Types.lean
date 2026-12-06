-- Grounded in tum-quantum-entropy-ai (contracts/TUMQRNGProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_quantum_entropy_aiUnitCostWei : Nat := 100000
def tum_quantum_entropy_aiMaxCap : Nat := 10000
def tum_quantum_entropy_aiDecimals : Nat := 9
inductive TumQuantumEntropyAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
