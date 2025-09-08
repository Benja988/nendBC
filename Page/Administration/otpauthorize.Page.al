page 50195 "otpAuthorize"
{
    // version TL2.0

    PageType = StandardDialog;


    layout
    {
        area(Content)
        {
            field(InputOTP; InputOTP)
            {
                ApplicationArea = All;
            }
        }

    }

    procedure GetEnteredOTP(): Integer
    begin
        EXIT(InputOTP);
    end;


    var

        InputOTP: Integer;
}

