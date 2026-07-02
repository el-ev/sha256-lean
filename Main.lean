import Sha256.Sha256

open Sha256

def main : IO Unit := do
  let input := "The quick brown fox jumps over the lazy dog"
  let hash := Sha256.new.update input.toByteArray
  IO.println s!"Input: {input}"
  IO.println s!"SHA-256 Hash: {hash.finalize.getHashString}"
