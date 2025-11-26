module Main where

import Prelude

import Effect (Effect)
import Counter (mkCounter)
import Ink (render)

main :: Effect Unit
main = do
  counter <- mkCounter
  render $ counter {}
