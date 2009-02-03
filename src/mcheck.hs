module Main ( main )

where

import System.Environment ( getArgs )

import Control.Applicative ( (<$>) )
import qualified Data.Set as Set

import HyLo.Model ( Model, (|=), worlds )

import HyLo.Signature.Simple ( NomSymbol, PropSymbol, RelSymbol )

import HyLo.InputFile ( parse )

main :: IO ()
main =
    do args <- getArgs
       case args of
         [mf, ff] -> do m  <- read  <$> readFile mf :: IO M
                        fs <- parse <$> readFile ff
                        --
                        let ws = Set.toList (worlds m)
                        --
                        print $ any (\w -> and [(m,w) |= f | f <- fs]) ws
         --
         _        -> putStrLn "Usage: mcheck <model> <formulas>"

type M = Model NomSymbol NomSymbol PropSymbol RelSymbol
