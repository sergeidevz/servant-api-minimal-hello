{-# LANGUAGE DataKinds #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TypeOperators #-}

module Main (main) where

import Data.Text (Text)
import Network.Wai
import Network.Wai.Handler.Warp
import Servant

type HelloApi = "hello" :> Get '[PlainText] Text

helloServer :: Server HelloApi
helloServer = hello
 where
  hello = pure "Hello, stranger!"

helloApi :: Proxy HelloApi
helloApi = Proxy

helloApp :: Application
helloApp = serve helloApi helloServer

port :: Int
port = 9000

main :: IO ()
main = do
  putStrLn $ "Running on port: " <> show port
  run port helloApp
