{-# LANGUAGE OverloadedStrings #-}

module WebUI (runWebUI) where

import Web.Scotty (scotty, get, post, html, body)
import Utils (prepareSequence)
import Processing (analyzePair)
import Report (prettyPrintResult)
import Data.Text.Lazy (Text, unpack, splitOn, empty, singleton, pack)
import qualified Data.Text.Lazy as T
import Data.String (fromString)
import Control.Monad (when)
import qualified Data.ByteString.Lazy as BSL
import qualified Data.Text.Lazy.Encoding as TE
import Data.Char (chr)

runWebUI :: IO ()
runWebUI = scotty 3000 $ do

  get "/" $ html page

  post "/analyze" $ do
    bodyBytes <- body
    let bodyText = TE.decodeUtf8 bodyBytes
    let (s1, s2) = parseFormData bodyText
    when (s1 == empty || s2 == empty) $ 
      html "<p>Error: Both sequences are required.</p><a href='/'>Back</a>"
    let result = analyzePair
                  (prepareSequence (unpack s1))
                  (prepareSequence (unpack s2))
    html $ resultPage (prettyPrintResult result)

parseFormData :: Text -> (Text, Text)
parseFormData body = 
  let pairs = splitOn "&" body
      s1 = extractValue "seq1" pairs
      s2 = extractValue "seq2" pairs
  in (s1, s2)
  where
    extractValue key ps = 
      let matches = [ v | p <- ps
                        , let parts = splitOn "=" p
                        , not (null parts) && head parts == key
                        , let rest = tail parts
                        , not (null rest)
                        , let v = head rest
                        ]
      in if null matches then "" else decodePercent (head matches)

decodePercent :: Text -> Text
decodePercent t = 
  let decoded = T.concatMap decodeChar t
  in decoded
  where
    decodeChar '+' = " "
    decodeChar '%' = case T.unpack (T.take 2 (T.drop 1 t)) of
                      "25" -> singleton (chr 37)  -- '%' character
                      _ -> singleton '%'
    decodeChar c = singleton c

page :: Text
page = 
  "<h2>Real-Time DNA Similarity Analyzer</h2>\
  \<form method='post' action='/analyze'>\
  \DNA Sequence 1:<br>\
  \<textarea name='seq1' rows='6' cols='60'></textarea><br><br>\
  \DNA Sequence 2:<br>\
  \<textarea name='seq2' rows='6' cols='60'></textarea><br><br>\
  \<button type='submit'>Analyze</button>\
  \</form>"

resultPage :: String -> Text
resultPage r =
  "<pre>" <> fromString r <> "</pre><a href='/'>Back</a>"

