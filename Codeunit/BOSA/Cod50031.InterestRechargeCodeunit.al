codeunit 50031 InterestRechargeCodeunit
{
    var
        AccountRefinance: Record "AccountRefinance.Table.al";
        Loan: Record "Loan Application";
        i: Date;
        GlobalManagement: Codeunit "Global Management";
        AccoutType: Enum "Gen. Journal Account Type";
        ApplyToDocType: Enum "Gen. Journal Document Type";
        LoanProd: Record "Loan Product Type";
        TransTypeCodes: Record "Transaction Type Code Setup";
        LoanRepShc: Record "Loan Repayment Schedule";
        BosaM: Codeunit "BOSA Management";
        LoanAppSetup: Record "Loan Application Setup";
        Cust: Record Customer;
        CustL: Record "Cust. Ledger Entry";
        DCustL: Record "Detailed Cust. Ledg. Entry";
        BankL: Record "Bank Account Ledger Entry";
        GLEntry: Record "G/L Entry";
        LoanRefinancingEntry: Record "Loan Refinancing Entry";
        SourceCodeSetup: Record "Source Code Setup";
        LoanApp: Record "Loan Application";
        TotalRefinanced: Decimal;
        HostName: Code[20];
        HostIP: Code[20];
        HostMac: Code[20];
        VendL: Record "Vendor Ledger Entry";
        DVendL: Record "Detailed Vendor Ledg. Entry";
        BulkReverse: Codeunit "Reverse Bulk Transaction";

    trigger OnRun()
    var
        DisbursalDay: Integer;
        RunDay: Integer;
    begin
        TransTypeCodes.Get();
        LoanAppSetup.Get();
        SourceCodeSetup.Get();
        BulkReverse.Run();

        CustL.RESET;
        CustL.SetRange(Reversed, true);
        If CustL.FINDSET THEN BEGIN
            REPEAT
                DCustL.RESET;
                DCustL.SETRANGE("Cust. Ledger Entry No.", CustL."Entry No.");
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
                    BankL.DeleteAll();
                end;
                VendL.RESET;
                VendL.SETRANGE("Transaction No.", CustL."Transaction No.");
                If VendL.FindSet() then begin
                    VendL.DeleteAll();
                end;
                DVendL.Reset();
                DVendL.SetRange("Transaction No.", CustL."Transaction No.");
                if DVendL.FindSet() then begin
                    DVendL.DeleteAll();
                end;
                CustL.Delete();
            UNTIL CustL.NEXT = 0;
        end;

        for i := 20240101D To Today do begin
            AccountRefinance.Reset();
            if AccountRefinance.FindSet() then begin
                repeat
                    Loan.Reset();
                    Loan.SetRange("No.", AccountRefinance.Loan_No);
                    Loan.SetRange(Posted, true);
                    Loan.SetFilter("Date Filter", '..%1', i);
                    if Loan.FindFirst() then begin
                        Loan.CalcFields("Outstanding Balance");
                        If Loan."Outstanding Balance" > 0 then begin
                            if Loan."Disbursal Date" <= i then begin
                                DisbursalDay := Date2DMY(Loan."Disbursal Date", 1);
                                RunDay := Date2DMY(i, 1);
                                IF (DisbursalDay = RunDay) AND Cust.Get(Loan."No.") then begin
                                    GlobalManagement.ClearJournal(LoanAppSetup."Loan Interest Template Name", LoanAppSetup."Loan Interest Batch Name");
                                    CustL.Reset();
                                    CustL.SetRange("Customer No.", Cust."No.");
                                    CustL.SetRange(Reversed, false);
                                    CustL.SetRange("Transaction Type Code", TransTypeCodes."Interest Due");
                                    CustL.SetRange("Posting Date", i);
                                    if not CustL.FindFirst() then begin
                                        BosaM.CapitalizeInterest(Cust,i,i);
                                       // BosaM.CapitalizeInterestDaily(Cust, i, i);
                                    end;
                                    PostJournal(LoanAppSetup."Loan Interest Template Name", LoanAppSetup."Loan Interest Batch Name");
                                END;
                            end;
                        end;
                    end;
                until AccountRefinance.Next = 0;
            end;

            AccountRefinance.Reset();
            AccountRefinance.SetRange(Date, i);
            AccountRefinance.SetRange(Posted, false);
            if AccountRefinance.FindSet() then begin
                repeat
                    Loan.Reset();
                    Loan.SetRange("No.", AccountRefinance.Loan_No);
                    Loan.SetFilter("Date Filter", '..%1', i);
                    Loan.SetRange(Posted, true);
                    if Loan.FindFirst() then begin
                        Loan.CalcFields("Outstanding Balance");
                        If Loan."Outstanding Balance" > 0 then begin
                            LoanProd.Get(Loan."Loan Product Type");
                            IF Cust.Get(Loan."No.") then begin
                                GlobalManagement.ClearJournal('GENERAL', 'DEFAULT');
                                if AccountRefinance.Int > 0 then begin
                                    GlobalManagement.CreateJournal('GENERAL', 'DEFAULT', AccountRefinance.Doc_No, AccountRefinance.Doc_No, AccountRefinance.Date, AccoutType::Customer,
                                    AccountRefinance.Loan_No, AccountRefinance.Description + '-' + 'Interest Paid', -AccountRefinance.Int, LoanProd."Interest Due Posting Group",
                                    TransTypeCodes."Interest Paid", '', '', AccoutType::"G/L Account", '', ApplyToDocType::" ", '');
                                end;
                                if AccountRefinance.Princ > 0 then begin
                                    GlobalManagement.CreateJournal('GENERAL', 'DEFAULT', AccountRefinance.Doc_No, AccountRefinance.Doc_No, AccountRefinance.Date, AccoutType::Customer,
                                    AccountRefinance.Loan_No, AccountRefinance.Description + '-' + 'Principal Paid', -AccountRefinance.Princ, '',
                                    TransTypeCodes."Principal Paid", '', '', AccoutType::"G/L Account", '', ApplyToDocType::" ", '');
                                end;

                                GlobalManagement.CreateJournal('GENERAL', 'DEFAULT', AccountRefinance.Doc_No, AccountRefinance.Doc_No, AccountRefinance.Date, AccoutType::"Bank Account",
                               'A005-001', AccountRefinance.Description, AccountRefinance.Int + AccountRefinance.Princ, LoanProd."Interest Due Posting Group", '', '', '', AccoutType::"G/L Account", '', ApplyToDocType::" ", '');
                                If GlobalManagement.PostJournal('GENERAL', 'DEFAULT') then begin
                                    AccountRefinance.Posted := true;
                                    AccountRefinance.Modify();
                                end;
                            end;
                        end;
                    end;
                until AccountRefinance.Next = 0;
            end;
        end;
    end;

    procedure PostJournal(JournalTemplateName: Code[20];
                JournalBatchName: Code[20])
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
}