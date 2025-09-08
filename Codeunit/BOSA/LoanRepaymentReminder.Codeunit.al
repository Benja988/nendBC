codeunit 50005 "Loan Repayment Reminder"
{
    trigger OnRun()
    begin
        SendLoanNotificationToLoanee();
        SendLoanNotificationToGuarantor();
    end;

    procedure SendLoanNotificationToLoanee()
    begin
        LoanApp.Reset();
        LoanApp.SetRange(Posted, true);
        if LoanApp.FindSet() then begin
            repeat
                LoanApp.CalcFields("Outstanding Balance");
                if LoanApp."Outstanding Balance" > 0 then begin
                    if LoanApp."Date of Completion" > Today then begin
                        if (LoanApp."Loan Product Type" <> 'MOB') AND (LoanApp."Loan Product Type" <> 'DEFAULTER') then
                            BosaM.SendLoanNotification(LoanApp)
                        else
                            if LoanApp."Loan Product Type" = 'MOB' then
                                BosaM.SendLoanNotificationMobile(LoanApp);

                    end;
                end;
            until LoanApp.Next = 0;
        end;

    end;

    procedure SendLoanNotificationToGuarantor()
    begin
        LoanApp.Reset();
        LoanApp.SetRange(Posted, true);
        if LoanApp.FindSet() then begin
            repeat
                LoanApp.CalcFields("Outstanding Balance");
                if LoanApp."Outstanding Balance" > 0 then begin
                    if LoanApp."Date of Completion" > Today then begin
                        if LoanApp."Loan Product Type" <> 'DEFAULTER' then begin
                            BosaM.SendGuarantorNotifaction(LoanApp);
                        end;
                    end;
                end;
            until LoanApp.Next = 0;
        end;
    end;

    var
        LoanApp: Record "Loan Application";
        BosaM: Codeunit "BOSA Management";
}
