pageextension 50003 BankAccountLedgerEntriesExt extends "Bank Account Ledger Entries"
{
    layout
    {
        addafter("Document No.")
        {
            field("External Document No."; "External Document No.")
            { }
        }
        addafter(Amount)
        {
            field("Running Balance"; "Running Balance")
            {
                Caption = 'Running Balance';
            }
        }
        addafter(Open)
        {
            field("Statement Status"; "Statement Status")
            {

            }
        }
    }
    trigger OnOpenPage()
    begin
        FnUpdateRemainingBal(GETFILTER("Bank Account No."));
    end;

    procedure FnUpdateRemainingBal(BLAccount: Code[50])
    var
        ObjBank: Record "Bank Account";
        ObjBL: Record "Bank Account Ledger Entry";
    begin
        ObjBank.RESET;
        ObjBank.SETCURRENTKEY("No.");
        IF ObjBank.FIND('-') THEN BEGIN
            REPEAT
                RunningBalance := 0;
                ObjBL.RESET;
                ObjBL.SETCURRENTKEY("Posting Date", "Entry No.");
                ObjBL.ASCENDING();
                ObjBL.SETRANGE(ObjBL."Bank Account No.", ObjBank."No.");
                IF ObjBL.FINDSET(TRUE) THEN BEGIN
                    REPEAT
                        RunningBalance := ObjBL.Amount + RunningBalance;
                        ObjBL."Running Balance" := RunningBalance;
                        ObjBL.MODIFY;
                    UNTIL ObjBL.NEXT = 0;
                END;
            UNTIL ObjBank.NEXT = 0;
        END;
    end;

    var
        BankL: Record "Bank Account Ledger Entry";
        RunningBalance: Decimal;
}