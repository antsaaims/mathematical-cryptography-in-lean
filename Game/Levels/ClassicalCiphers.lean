import Game.Levels.ClassicalCiphers.L01_CaesarEncrypt
import Game.Levels.ClassicalCiphers.L02_CaesarDecrypt
import Game.Levels.ClassicalCiphers.L03_RoundTrip
import Game.Levels.ClassicalCiphers.L04_ShiftComposition
import Game.Levels.ClassicalCiphers.L05_Substitution
import Game.Levels.ClassicalCiphers.L06_Vigenere
import Game.Levels.ClassicalCiphers.L07_Capstone

World "ClassicalCiphers"
Title "Classical Ciphers World"

Introduction "
Welcome to the **Classical Ciphers World**!

## From Letters to Numbers

Before we can reason about modern cryptography, we need a language for
'letters' that Lean already understands: arithmetic modulo 26, written
`ZMod 26`. Classical ciphers like the **Caesar cipher** and **Vigenère
cipher** are, underneath the historical dressing, nothing more than addition
and subtraction in this modular world.

### This World

You will:
1. Check concrete encryptions and decryptions of single letters (Action).
2. Prove the general encrypt-decrypt law holds for every message and key (Process).
3. Treat a 'shift' as an algebraic object you can combine and commute, then
   generalize from a single shift to any permutation of the alphabet
   (Substitution) and to a whole sequence of shifts keyed by position
   (Vigenère) (Object).
4. Prove that Caesar decryption undoes encryption for every key, which makes
   the cipher a bijection: a capstone Schema tying actions, processes, and
   objects together (Schema).

This mirrors Dubinsky's **APOS** framework: by the end of this world you will
have moved from mechanically shifting individual letters to understanding
'a cipher' as a single coherent mathematical object.

### Prerequisites

Complete the Tutorial World first — you'll need `ring` and basic proof
structure.
"
