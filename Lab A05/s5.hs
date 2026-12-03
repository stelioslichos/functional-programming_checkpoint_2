-- s5 optional phone number

data PhoneNumber  = NoPhone
                  | Phone String
        deriving (Show, Eq)

getPhone :: PhoneNumber -> String
getPhone NoPhone = "Not provided"
getPhone (Phone p) = p