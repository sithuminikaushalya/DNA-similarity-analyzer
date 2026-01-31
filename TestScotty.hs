{-# LANGUAGE OverloadedStrings #-}
module Main where

import Web.Scotty (scotty, get, post, html)
import Web.Scotty.Trans (param)
import Data.Text.Lazy (Text)
import qualified Data.Text.Lazy as T

main :: IO ()
main = scotty 3000 $ do
    get "/" $ html "Hello World"

