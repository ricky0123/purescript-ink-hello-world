module Ink where

import Prelude
import Effect (Effect)
import React.Basic (JSX, ReactComponent, element)

foreign import renderImpl :: JSX -> Effect Unit

foreign import textComponent :: ReactComponent { children :: Array JSX }

foreign import boxComponent :: ReactComponent { children :: Array JSX }

foreign import textRaw :: String -> JSX

render :: JSX -> Effect Unit
render = renderImpl

text :: String -> JSX
text str = element textComponent { children: [ textRaw str ] }

box :: Array JSX -> JSX
box children = element boxComponent { children }
