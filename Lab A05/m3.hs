module Main where
-- m3 multi-factor user account verification

data VerificationMethod = EmailCheck { email :: String }
                        | SmsCheck { phoneNumber :: String, pin :: String }
                        | AppCheck { appName :: String, token :: String }
                deriving (Show, Eq)

data VerificationStatus = Unverified 
                        | Pending
                        | Verified
                deriving (Show, Eq)

data UserAccount = UserAccount
    { uId    :: Int
    , method :: VerificationMethod
    , status :: VerificationStatus
    , name   :: String
    } deriving (Show, Eq)
  
methodInfo :: VerificationMethod -> String
methodInfo (EmailCheck eMail)      = "email " ++ eMail
methodInfo (SmsCheck pnumber ppin) = "SMS PIN " ++ ppin ++ " from " ++ pnumber
methodInfo (AppCheck appname t)   = "token " ++ t ++ " from App " ++ appname

verifyAccount :: UserAccount -> Either String String
verifyAccount (UserAccount uid meth _ uname)
                                | null uname = Left "Error: Username cannot be empty"
                                | otherwise  = Right ("Verifying user " ++ show uid ++ " via " ++ methodInfo meth)

main :: IO ()
main = do
    print $ methodInfo (EmailCheck "test@example.com")
    print $ methodInfo (SmsCheck "555-1234" "9876")

    let uInvalid = UserAccount 
          { uId = 2,
            method = AppCheck { appName = "app_auth_99", token = "ABCD" },
            status = Unverified,
            name = ""
          }

    let u1 = UserAccount 
          { uId = 1,
            method = SmsCheck { phoneNumber = "07512345678", pin = "1234" },
            status = Pending,
            name = "alice_dev"
          }
    
    let u2 = UserAccount 
          { uId = 2,
            method = AppCheck { appName = "app_auth_99", token = "ABCD" },
            status = Unverified,
            name = "bob_coder"
          }

    print $ verifyAccount uInvalid
    print $ verifyAccount u1
    print $ verifyAccount u2