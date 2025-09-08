codeunit 50155 loginStart
{
    trigger OnRun()
    begin

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::LogInManagement, 'OnAfterLoginStart', '', false, false)]
    local procedure OnAfterLogin()
    begin


        OTP2 := 0;
        RANDOMIZE();
        Randomn := FORMAT(RANDOM(8)) + FORMAT(RANDOM(7)) + FORMAT(RANDOM(4)) + FORMAT(RANDOM(7)) + FORMAT(RANDOM(6));
        //Randomn := FORMAT(8) + FORMAT(7) + FORMAT(4) + FORMAT(7) + FORMAT(5);
        EVALUATE(OTP2, Randomn);
        objUserSetup.RESET;
        objUserSetup.SETRANGE("User ID", USERID);
        objUserSetup.SETRANGE("Excempt OTP", FALSE);
        IF objUserSetup.FINDFIRST THEN BEGIN
            MESSAGE(Text0002, USERID);

            //confirm if otp sms sent
            objOtpBuffer.RESET;
            objOtpBuffer.SETRANGE(OTP, OTP2);
            IF NOT objOtpBuffer.FIND('-') THEN BEGIN
                objOtpBuffer.RESET;
                objOtpBuffer.SETCURRENTKEY(entryNo);
                IF objOtpBuffer.FIND('+') THEN BEGIN
                    iEntryNo := objOtpBuffer.entryNo;
                    iEntryNo := iEntryNo + 1;
                END ELSE BEGIN
                    iEntryNo := 1;
                END;

                objOtpBuffer.INIT;
                objOtpBuffer.entryNo := iEntryNo;
                objOtpBuffer.userIdentity := USERID;
                objOtpBuffer.OTP := OTP2;
                objOtpBuffer.smsSent := TRUE;
                objOtpBuffer.INSERT;

                SMSText.ADDTEXT(STRSUBSTNO(Txt0001, OTP2));
                fnCreateSMSEntry(objUserSetup."Phone No", SMSText, 'OTP');
            END;

            COMMIT;

            otpAuthorize.LOOKUPMODE(TRUE);

            IF otpAuthorize.RUNMODAL = ACTION::Yes THEN
                EVALUATE(OTP2, Randomn);

            IF otpAuthorize.GetEnteredOTP() = OTP2 THEN BEGIN
                Success := TRUE;
                MESSAGE('Welcome to Nendeni!!');
            END ELSE BEGIN
                MESSAGE('Wrong Otp');
            END;

            IF NOT Success = TRUE THEN
                ERROR('You have entered wrong otp');
        END;
        //end otp authorization
    end;

    local procedure fnCreateSMSEntry(phoneNo: Code[14]; SMSText: BigText; SourceCode: Code[20])
    var
        objSmsEntry1: Record "SMS Entry";
        objSmsEntry2: Record "SMS Entry";
        Ostream: OutStream;
        EntryNo: Integer;

    begin
        objSmsEntry2.RESET;
        objSmsEntry2.SETCURRENTKEY("Entry No.");
        IF objSmsEntry2.FINDLAST THEN
            EntryNo := objSmsEntry2."Entry No."
        ELSE
            EntryNo := 0;

        objSmsEntry1.INIT;
        objSmsEntry1."Entry No." := EntryNo + 1;
        ;
        objSmsEntry1."Phone No." := PhoneNo;
        objSmsEntry1."SMS Text".CREATEOUTSTREAM(Ostream);
        SMSText.WRITE(Ostream);
        objSmsEntry1."Created Date" := TODAY;
        objSmsEntry1."Created Time" := TIME;
        objSmsEntry1."Source Code" := SourceCode;
        objSmsEntry1.INSERT;
    end;

    var
        myInt: Integer;
        objUserSetup: Record "User Setup";
        objOtpBuffer: Record otpBuffer;
        otpAuthorize: Page otpAuthorize;
        OTP2: Integer;
        Randomn: Text;
        iEntryNo: Integer;
        SMSText: BigText;
        Success: Boolean;
        Txt0001: Label 'Your One Time Password for ERP login is : %1';
        Text0002: Label 'Dear %1, your One Time password has been sent to you via sms';
}