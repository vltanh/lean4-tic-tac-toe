module

public meta import Lean.Elab.Term

/-! Base85 notation for the natural number literals in the generated replay tables. -/

public meta section

namespace CubicMisere.Replay

open Lean

private def alphabet : ByteArray :=
  "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz!#$%&()*+-;<=>?@^_`{|}~".toUTF8

private def decodeTable : ByteArray := Id.run do
  let mut result := ByteArray.mk (Array.replicate 128 85)
  for i in [:alphabet.size] do
    result := result.set! alphabet[i]!.toNat i.toUInt8
  return result

private def decode (encoded : String) : Except String Nat := do
  let bytes := encoded.toUTF8
  if bytes.size % 5 != 0 then
    throw "a Base85 literal requires complete five-character blocks"
  let mut value := 0
  let mut word := 0
  for i in [:bytes.size] do
    let digit := (decodeTable[bytes[i]!.toNat]?.getD 85).toNat
    if digit == 85 then
      throw "invalid character in Base85 literal"
    word := 85 * word + digit
    if i % 5 == 4 then
      if word >= 2 ^ 32 then
        throw "a Base85 block exceeds 32 bits"
      value := (value <<< 32) ||| word
      word := 0
  return value

/-- Elaborate a sequence of Base85 blocks to a natural number literal. -/
elab "packedNat% " encoded:str : term =>
  match decode encoded.getString with
  | .ok value => return mkNatLit value
  | .error message => throwErrorAt encoded "{message}"

end CubicMisere.Replay
