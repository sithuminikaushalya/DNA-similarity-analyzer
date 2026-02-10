import Web.Scotty
main = do
    putStrLn "Scotty exports:"
    putStrLn . show $ [ (name, typeSignature) | (name, typeSignature) <- exports (undefined :: ScottyM) ]
  where
    exports :: ScottyM -> [(String, String)]
    exports = error "This won't work, just checking imports"

