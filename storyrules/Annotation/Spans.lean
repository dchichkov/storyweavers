import Annotation.Pilots

namespace StoryRules.Annotation
open Lean Corpus

structure Span where
  start : Nat
  stop : Nat
  token : String
  sourceIndex : Option Nat
  deriving ToJson, Inhabited

private def charKind (ch : Char) : Nat :=
  if ch.isWhitespace then 0 else if ch.isAlphanum || ch == '’' || ch == '\'' then 1 else 2

/-- Source spans keep their exact tokenization. Only new text uses this lexer. -/
private def lexNew (text : String) (start : Nat) : Array Span := Id.run do
  let mut spans := #[]
  let mut word := ""
  let mut atPos := start
  let mut kind := 2
  for ch in text.toList do
    let k := charKind ch
    if !word.isEmpty && (kind != k || k == 2) then
      spans := spans.push ⟨atPos, atPos+word.length, word, none⟩
      atPos := atPos + word.length
      word := ""
    word := word.push ch
    kind := k
  if !word.isEmpty then spans := spans.push ⟨atPos,atPos+word.length,word,none⟩
  return spans

def outputSpans (p : Pilot) : Array Span := Id.run do
  if p.sourceRows.isEmpty then return lexNew p.text 0
  let mut spans := #[]
  let mut pos := 0
  let mut skip := 0
  let mut edits := p.edits.toList
  for r in p.sourceRows do
    if r.start < skip then continue
    if let e :: rest := edits then
      if r.start == e.sourceStart then
        spans := spans ++ lexNew e.after pos
        pos := e.outputEnd
        skip := e.sourceEnd
        edits := rest
        continue
    spans := spans.push ⟨pos,pos+r.token.length,r.token,some r.index⟩
    pos := pos + r.token.length
  return spans

end StoryRules.Annotation
