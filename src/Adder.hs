{-# LANGUAGE DataKinds #-}

module Adder where

import Clash.Prelude

topEntity
    :: Signal System (Unsigned 8)
    -> Signal System (Unsigned 8)
    -> Signal System (Unsigned 8)
topEntity a b = a + b