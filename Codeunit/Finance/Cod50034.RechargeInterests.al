codeunit 50034 "Recharge Interests"
{
    var
        Loan: Record "Loan Application";
        GlobalManagement: Codeunit "Global Management";
        TransTypesCodes: Record "Transaction Type Code Setup";
        LoanAppSetup: Record "Loan Application Setup";
        Cust: Record Customer;
        CustL: Record "Cust. Ledger Entry";
        DCustL: Record "Detailed Cust. Ledg. Entry";
        BankL: Record "Bank Account Ledger Entry";
        GLEntry: Record "G/L Entry";
        SourceCodeSetup: Record "Source Code Setup";
        AccountType: Enum "Gen. Journal Account Type";
        ApplyToDocType: Enum "Gen. Journal Document Type";
        LoanProd: Record "Loan Product Type";
        BosaM: Codeunit "BOSA Management";

    Procedure RechargeInterest(ReceiptHeader: Record "Receipt Header")
    var
        StartDate: Date;
        EndDate: Date;

    begin
        if not ReceiptHeader.BackDate or (ReceiptHeader."Loan No." = '') then
            exit;

        TransTypesCodes.Get();
        LoanAppSetup.Get();
        SourceCodeSetup.Get();
        Loan.Reset();
        Loan.SetRange("No.", ReceiptHeader."Loan No.");
        if not Loan.FindFirst() then
            exit;

        StartDate := Loan."Disbursal Date";
        EndDate := Today;

        ReverseInterestEntries(ReceiptHeader."Loan No.", StartDate, EndDate);

        RechargeInterestForDateRange(ReceiptHeader."Loan No.", StartDate, EndDate);


    end;


    local procedure ReverseInterestEntries(LoanNo: Code[30]; startDate: Date; EndDate: Date)
    begin
        CustL.Reset();
        CustL.SetRange("Customer No.", LoanNo);
        CustL.SetRange("Transaction Type Code", TransTypesCodes."Interest Due");
        CustL.SetRange("Posting Date", startDate, EndDate);
        CustL.SetRange(Reversed, false);

        if CustL.FindSet then begin
            repeat
                CustL.Reversed := true;
                CustL.Modify();

                DCustL.Reset();
                DCustL.SetRange("Cust. Ledger Entry No.", CustL."Entry No.");
                if DCustL.FindSet() then begin
                    DCustL.DeleteAll();
                end;

                GLEntry.Reset();
                GLEntry.SetRange("Transaction No.", CustL."Transaction No.");
                if GLEntry.FindSet() then begin
                    GLEntry.DeleteAll();
                end;

                BankL.Reset();
                BankL.SetRange("Transaction No.", CustL."Transaction No.");
                if BankL.FindSet() then begin
                    GLEntry.DeleteAll();
                end;

            until CustL.Next = 0;
        end;
        HandleReversedEntries();

    end;

    local procedure HandleReversedEntries()
    begin
        CustL.Reset;
        CustL.SetRange(Reversed, true);
        if CustL.FindSet then begin
            repeat
                DCustL.Reset;
                DCustL.SetRange("Cust. Ledger Entry No.", CustL."Entry No.");
                if DCustL.FindSet() then begin
                    DCustL.DeleteAll();
                end;

                GLEntry.Reset;
                GLEntry.SetRange("Transaction No.", CustL."Transaction No.");
                if GLEntry.FindSet() then begin
                    GLEntry.DeleteAll();
                end;

                BankL.Reset;
                BankL.SetRange("Transaction No.", CustL."Transaction No.");
                if BankL.FindSet() then begin
                    BankL.DeleteAll();
                end;
                CustL.Delete();
            until CustL.Next = 0;
        end;
    end;

    local procedure RechargeInterestForDateRange(LoanNo: Code[30]; StartDate: Date; EndDate: Date)
    var
        CurrentDate: Date;
        LastMonthEndDate: Date;
    begin
        // Start from the disbursal date and find all month-end dates up to today
        CurrentDate := StartDate;

        while CurrentDate <= EndDate do begin
            LastMonthEndDate := CalcDate('CM', CurrentDate);

            // If current date is the last day of the month, process interest
            if (CurrentDate = LastMonthEndDate) then begin
                ProcessMonthEndInterest(LoanNo, CurrentDate);
            end;

            CurrentDate := CalcDate('<+1D>', CurrentDate);
        end;
    end;

    local procedure ProcessMonthEndInterest(LoanNo: Code[30]; ProcessDate: Date)
    begin
        Loan.Reset();
        Loan.SetRange("No.", LoanNo);
        Loan.SetRange(Posted, true);
        Loan.SetFilter("Date Filter", '..%1', ProcessDate);
        if Loan.FindFirst() then begin
            Loan.CalcFields("Outstanding Balance");
            If Loan."Outstanding Balance" > 0 then begin
                if Loan."Disbursal Date" <= ProcessDate then begin
                    // Use Customer No. from Loan Application or try the Loan No. directly
                    IF Cust.Get(Loan."No.") or Cust.Get(LoanNo) then begin
                        GlobalManagement.ClearJournal(
                            LoanAppSetup."Loan Interest Template Name",
                            LoanAppSetup."Loan Interest Batch Name"
                        );

                        // Check if an interest entry already exists for this date
                        CustL.Reset();
                        CustL.SetRange("Customer No.", Cust."No.");
                        CustL.SetRange(Reversed, false);
                        CustL.SetRange("Transaction Type Code", TransTypesCodes."Interest Due");
                        CustL.SetRange("Posting Date", ProcessDate);

                        if not CustL.FindFirst() then begin
                            // Use the existing capitalization function
                            BosaM.CapitalizeInterest(Cust, ProcessDate, ProcessDate);
                        end;

                        // Post the journal
                        PostJournal(
                            LoanAppSetup."Loan Interest Template Name",
                            LoanAppSetup."Loan Interest Batch Name"
                        );
                    END;
                end;
            end;
        end;
    end;

    procedure PostJournal(JournalTemplateName: Code[20]; JournalBatchName: Code[20])
    var
        GenJournalLine: Record "Gen. Journal Line";
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
    begin
        GenJournalLine.RESET;
        GenJournalLine.SETRANGE("Journal Template Name", JournalTemplateName);
        GenJournalLine.SETRANGE("Journal Batch Name", JournalBatchName);
        IF GenJournalLine.FINDSET THEN BEGIN
            COMMIT;
            GenJnlPostBatch.RUN(GenJournalLine);
        END;
    end;

    // Pre-posting check function that can be called before posting
    procedure CheckRechargeInterestBeforePosting(var ReceiptHeader: Record "Receipt Header"): Boolean
    begin
        if ReceiptHeader.BackDate and (ReceiptHeader."Loan No." <> '') then begin
            if not Confirm('This is a backdated receipt for loan %1. Do you want to recharge interest? This will recalculate all interest entries up to today.',
                           false, ReceiptHeader."Loan No.") then
                exit(false);
        end;
        exit(true);
    end;


}

