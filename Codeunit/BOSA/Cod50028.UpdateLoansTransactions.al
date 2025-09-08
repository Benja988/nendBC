codeunit 50028 "Update Loans Transactions"
{
    var
        CustL: Record "Cust. Ledger Entry";
        GLentry: Record "G/L Entry";
        LoanApplication: Record "Loan Application";

    trigger OnRun()
    begin
        CustL.Reset();
        If CustL.FindSet() then begin
            repeat
                CustL.CalcFields(Amount);
                GLentry.Reset();
                GLentry.SetRange("Posting Date", CustL."Posting Date");
                GLentry.SetRange("Document No.", CustL."Document No.");
                GLentry.SetRange(Amount, CustL.Amount);
                GLentry.SetRange("Transaction No.", CustL."Transaction No.");
                GLentry.SetRange(Description, CustL.Description);
                GLentry.SetRange("Source No.", CustL."Customer No.");
                if GLentry.FindSet() then begin
                    repeat
                        GLentry."CustL Transaaction Type" := CustL."Transaction Type Code";
                        GLentry."CustL Entry No." := CustL."Entry No.";
                        If LoanApplication.Get(CustL."Customer No.") then
                            GLentry."Loan Product" := LoanApplication.Description;
                        GLentry.Modify();
                    until GLentry.Next() = 0;
                end;
            until CustL.Next() = 0;
        end;
    end;
}
