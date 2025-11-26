module Counter where

import Prelude
import Data.Tuple.Nested ((/\))
import Effect (Effect)
import Effect.Timer (setInterval)
import React.Basic.Hooks (Component, component, useState, useEffectOnce, (/\))
import React.Basic.Hooks as React
import React.Basic (JSX, element)
import Ink as Ink

mkCounter :: Component {}
mkCounter = do
  component "Counter" \_ -> React.do
    count /\ setCount <- useState 0

    useEffectOnce do
      _ <- setInterval 1000 do
        setCount (_ + 1)
      pure mempty

    pure $ Ink.box
      [ Ink.text ("Counter: " <> show count)
      ]
