codeunit 50029 DividendsPosting
{
    var
        DividendsPost: Record DividendsPost;
        GlobalManagement: Codeunit "Global Management";
        AccoutType: Enum "Gen. Journal Account Type";
        ApplyToDocType: Enum "Gen. Journal Document Type";
        LoanApp: Record "Loan Application";
        TransTypeCodes: Record "Transaction Type Code Setup";
        Cust: Record Customer;
        CustL: Record "Cust. Ledger Entry";
        DCustL: Record "Detailed Cust. Ledg. Entry";
        BankL: Record "Bank Account Ledger Entry";
        GLEntry: Record "G/L Entry";
        LoanProd: Record "Loan Product Type";
        LoanAppSetup: Record "Loan Application Setup";
        BosaM: Codeunit "BOSA Management";
        VendL: Record "Vendor Ledger Entry";
        DVendL: Record "Detailed Vendor Ledg. Entry";
        BulkReverse: Codeunit "Reverse Bulk Transaction";
        i: Date;
        WTaxAccount: Code[20];
        GrossDividendAccount: Code[20];
        SavingsAccount: Code[20];

    trigger OnRun()
    begin
        TransTypeCodes.Get();
        LoanAppSetup.Get();

        GrossDividendAccount := 'L002-009';
        WTaxAccount := 'L002-002';
        SavingsAccount := 'L001-001';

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

        i := WorkDate();

        DividendsPost.Reset();
        if DividendsPost.FindSet() then begin
            repeat
                case DividendsPost.Channel of
                    DividendsPost.Channel::Loans:
                        ProcessLoanDividends(DividendsPost);
                    DividendsPost.Channel::Savings:
                        ProcessSavingsDividends(DividendsPost);
                    DividendsPost.Channel::Cash:
                        ProcessCashDividends(DividendsPost);
                    DividendsPost.Channel::Shares:
                        ProcessSharesDividends(DividendsPost);
                end;
                DividendsPost.Delete();
            until DividendsPost.Next() = 0;
        end;
    end;

    local procedure ProcessLoanDividends(DividendsPostRec: Record DividendsPost)
    var
        LoanNo: Code[20];
        InterestDue: Decimal;
        PrincipalPayment: Decimal;
    begin
        LoanNo := DividendsPostRec.Loan_No;

        LoanApp.Reset();
        LoanApp.SetRange("No.", LoanNo);
        LoanApp.SetRange(Posted, true);
        if not LoanApp.FindFirst() then
            Error('Loan %1 not found or not posted', LoanNo);

        LoanApp.CalcFields("Outstanding Balance", "Outstanding Interest");
        LoanProd.Get(LoanApp."Loan Product Type");

        if not Cust.Get(LoanApp."No.") then
            Error('Customer not found for loan %1', LoanNo);

        GlobalManagement.ClearJournal('GENERAL', 'DEFAULT');

        if DividendsPostRec."W/Tax" > 0 then begin
            GlobalManagement.CreateJournal(
                'GENERAL', 'DEFAULT',
                DividendsPostRec."Doc No",
                DividendsPostRec."Doc No",
                i,
                AccoutType::"G/L Account",
                GrossDividendAccount,
                StrSubstNo('Dividend W/Tax for %1', DividendsPostRec."Member Name"),
                DividendsPostRec."W/Tax",
                '', '', '', '',
                AccoutType::"G/L Account",
                WTaxAccount,
                ApplyToDocType::" ", ''
            );
        end;

        if LoanApp."Outstanding Balance" <= 0 then begin
            GlobalManagement.CreateJournal(
                'GENERAL', 'DEFAULT',
                DividendsPostRec."Doc No",
                DividendsPostRec."Doc No",
                i,
                AccoutType::Customer,
                LoanNo,
                'Prepayment from Dividend',
                -DividendsPostRec."Net Earning",
                LoanProd."Loan Posting Group",
                TransTypeCodes."Loan Prepayment",
                '', '',
                AccoutType::"G/L Account",
                GrossDividendAccount,
                ApplyToDocType::" ", ''
            );
        end else begin
            InterestDue := LoanApp."Outstanding Interest";
            PrincipalPayment := 0;

            if InterestDue > 0 then begin
                if DividendsPostRec."Net Earning" > InterestDue then begin
                    PrincipalPayment := DividendsPostRec."Net Earning" - InterestDue;
                    GlobalManagement.CreateJournal(
                        'GENERAL', 'DEFAULT',
                        DividendsPostRec."Doc No",
                        DividendsPostRec."Doc No",
                        i,
                        AccoutType::Customer,
                        LoanNo,
                        StrSubstNo('Interest Payment via Dividends for %1', DividendsPostRec."Member Name"),
                        -InterestDue,
                        LoanProd."Interest Due Posting Group",
                        TransTypeCodes."Interest Paid",
                        '', '',
                        AccoutType::"G/L Account",
                        GrossDividendAccount,
                        ApplyToDocType::" ", ''
                    );
                end else begin
                    GlobalManagement.CreateJournal(
                        'GENERAL', 'DEFAULT',
                        DividendsPostRec."Doc No",
                        DividendsPostRec."Doc No",
                        i,
                        AccoutType::Customer,
                        LoanNo,
                        StrSubstNo('Interest Payment via Dividends for %1', DividendsPostRec."Member Name"),
                        -DividendsPostRec."Net Earning",
                        LoanProd."Interest Due Posting Group",
                        TransTypeCodes."Interest Paid",
                        '', '',
                        AccoutType::"G/L Account",
                        GrossDividendAccount,
                        ApplyToDocType::" ", ''
                    );
                end;
            end else begin
                PrincipalPayment := DividendsPostRec."Net Earning";
            end;

            if PrincipalPayment > 0 then begin
                GlobalManagement.CreateJournal(
                    'GENERAL', 'DEFAULT',
                    DividendsPostRec."Doc No",
                    DividendsPostRec."Doc No",
                    i,
                    AccoutType::Customer,
                    LoanNo,
                    StrSubstNo('Principal Payment via Dividends for %1', DividendsPostRec."Member Name"),
                    -PrincipalPayment,
                    LoanProd."Loan Posting Group",
                    TransTypeCodes."Principal Paid",
                    '', '',
                    AccoutType::"G/L Account",
                    GrossDividendAccount,
                    ApplyToDocType::" ", ''
                );
            end;
        end;

        if not PostJournal('GENERAL', 'DEFAULT') then
            Error('Failed to post dividend for loan %1', LoanNo);

        PostJournal(LoanAppSetup."Loan Interest Template Name", LoanAppSetup."Loan Interest Batch Name");
    end;

    local procedure GetInterestDueAmount(LoanNo: Code[20]): Decimal
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        CustLedgerEntry.Reset();
        CustLedgerEntry.SetRange("Customer No.", LoanNo);
        CustLedgerEntry.SetRange("Transaction Type Code", TransTypeCodes."Interest Due");
        CustLedgerEntry.SetRange(Open, true);
        if CustLedgerEntry.FindSet() then begin
            repeat
                CustLedgerEntry.CalcFields("Remaining Amount");
                exit(CustLedgerEntry."Remaining Amount");
            until CustLedgerEntry.Next() = 0;
        end;
        exit(0);
    end;

    local procedure ProcessSavingsDividends(DividendsPostRec: Record DividendsPost)
    var
        Member: Record Member;
        Vendor: Record Vendor;
        SavingsAccount: Code[20];
        SavingsPostingGroup: Code[20];
        VendorNo: Code[20];

    begin
        Message('Starting dividend processing for member %1', DividendsPostRec."Doc No");

        if DividendsPostRec."Net Earning" <= 0 then
            Error('No dividend amount to process for member %1', DividendsPostRec."Doc No");

        if not Member.Get(DividendsPostRec."Doc No") then
            Error('Member %1 not found', DividendsPostRec."Doc No");

        VendorNo := GetMemberVendAccount(Member."No.");
        if VendorNo = '' then
            Error('No Vendor account found for member %1', Member."No.");

        if not Vendor.Get(VendorNo) then
            Error('Vendor account %1 not found', VendorNo);

        SavingsAccount := GetSavingsGLAccount();
        SavingsPostingGroup := GetSavingsPostingGroup();

        GlobalManagement.ClearJournal('GENERAL', 'DEFAULT');

        if DividendsPostRec."W/Tax" > 0 then begin
            GlobalManagement.CreateJournal(
                'GENERAL', 'DEFAULT',
                VendorNo,
                VendorNo,
                WorkDate(),
                AccoutType::"G/L Account",
                GrossDividendAccount,
                StrSubstNo('Dividend W/Tax for %1', Member."Full Name"),
                DividendsPostRec."W/Tax",
                '', '', '', '',
                AccoutType::"G/L Account",
                WTaxAccount,
                ApplyToDocType::" ", ''
            );
        end;

        GlobalManagement.CreateJournal(
            'GENERAL', 'DEFAULT',
            VendorNo,
            VendorNo,
            WorkDate(),
            AccoutType::Vendor,
            VendorNo,
            StrSubstNo('Dividend Payment to Savings for %1', Member."Full Name"),
            -DividendsPostRec."Net Earning",
            SavingsPostingGroup,
            'DIVIDEND',
            '', '',
            AccoutType::"G/L Account",
            SavingsAccount,
            ApplyToDocType::" ", ''
        );

        if not PostJournal('GENERAL', 'DEFAULT') then
            Error('Failed to post dividend for member %1', Member."No.");

    end;

    local procedure GetSavingsGLAccount(): Code[20]
    var
        GLAccount: Record "G/L Account";
    begin
        exit('L001-001');
    end;

    local procedure GetSavingsPostingGroup(): Code[20]
    var
        PostingGroup: Record "Vendor Posting Group";
    begin
        exit('DEPOSITS');
    end;

    local procedure GetMemberVendAccount(MemberNo: Code[20]): Code[20]
    var
        Vendor: Record Vendor;
        Acctypes: Record "Account Type";
    begin
        Acctypes.Reset();
        Acctypes.SetRange(Type, Acctypes.Type::"Member Deposit");
        If Acctypes.FindFirst() then begin
            Vendor.SetRange("Account Type", Acctypes.Code);
            Vendor.SetRange("Member No.", MemberNo);
            if Vendor.FindFirst() then begin
                exit(Vendor."No.");
            end else
                exit('');
        end;
    end;

    local procedure ProcessCashDividends(DividendsPostRec: Record DividendsPost)
    var
        Member: Record Member;
        BankAccount: Record "Bank Account";
        GLAccount: Record "G/L Account";
        BankPostingGroup: Code[20];
    begin
        if not Member.Get(DividendsPostRec."Doc No") then
            Error('Member %1 not found', DividendsPostRec."Doc No");

        GLAccount.Get('A005-001');

        BankAccount.SetRange(BankAccount."No.", 'A005-001');
        if not BankAccount.FindFirst() then
            Error('No Bank Account found for G/L Account A005-001');

        BankPostingGroup := BankAccount."Bank Acc. Posting Group";

        GlobalManagement.ClearJournal('GENERAL', 'DEFAULT');

        if DividendsPostRec."W/Tax" > 0 then begin
            GlobalManagement.CreateJournal(
                'GENERAL', 'DEFAULT',
                DividendsPostRec."Doc No",
                DividendsPostRec."Doc No",
                WorkDate(),
                AccoutType::"G/L Account",
                GrossDividendAccount,
                StrSubstNo('Dividend W/Tax for %1', Member."Full Name"),
                DividendsPostRec."W/Tax",
                '', '', '', '',
                AccoutType::"G/L Account",
                WTaxAccount,
                ApplyToDocType::" ", ''
            );
        end;

        GlobalManagement.CreateJournal(
            'GENERAL', 'DEFAULT',
            DividendsPostRec."Doc No",
            DividendsPostRec."Doc No",
            WorkDate(),
            AccoutType::"Bank Account",
            'A005-001',
            StrSubstNo('Cash Dividend Payment for %1', Member."Full Name"),
            -DividendsPostRec."Net Earning",
            BankPostingGroup,
            '', '', '',
            AccoutType::"G/L Account",
            GrossDividendAccount,
            ApplyToDocType::" ", ''
        );

        if not PostJournal('GENERAL', 'DEFAULT') then
            Error('Failed to post cash dividend for member %1', Member."No.");
    end;

    local procedure ProcessSharesDividends(DividendsPostRec: Record DividendsPost)
    var
        Member: Record Member;
        Vendor: Record Vendor;
        ShareCapitalAccount: Code[20];
        ShareCapitalPostingGroup: Code[20];
        VendorNo: Code[20];
    begin
        if DividendsPostRec."Net Earning" <= 0 then
            Error('No dividend amount to process for member %1', DividendsPostRec."Doc No");

        if not Member.Get(DividendsPostRec."Doc No") then
            Error('Member %1 not found', DividendsPostRec."Doc No");

        VendorNo := GetMemberVendorAccount(Member."No.");
        if VendorNo = '' then
            Error('No vendor account found for member %1', Member."No.");

        if not Vendor.Get(VendorNo) then
            Error('Vendor account %1 not found', VendorNo);

        ShareCapitalAccount := GetShareCapitalGLAccount();
        ShareCapitalPostingGroup := GetShareCapitalPostingGroup();

        GlobalManagement.ClearJournal('GENERAL', 'DEFAULT');

        if DividendsPostRec."W/Tax" > 0 then begin
            GlobalManagement.CreateJournal(
                'GENERAL', 'DEFAULT',
                VendorNo,
                VendorNo,
                WorkDate(),
                AccoutType::"G/L Account",
                GrossDividendAccount,
                StrSubstNo('Dividend W/Tax for %1', Member."Full Name"),
                DividendsPostRec."W/Tax",
                '', '', '', '',
                AccoutType::"G/L Account",
                WTaxAccount,
                ApplyToDocType::" ", ''
            );
        end;

        GlobalManagement.CreateJournal(
            'GENERAL', 'DEFAULT',
            VendorNo,
            VendorNo,
            WorkDate(),
            AccoutType::Vendor,
            VendorNo,
            StrSubstNo('Dividend Payment to Shares for %1', Member."Full Name"),
           -DividendsPostRec."Net Earning",
            ShareCapitalPostingGroup,
            'DIVIDEND',
            '', '',
            AccoutType::"G/L Account",
            ShareCapitalAccount,
            ApplyToDocType::" ", ''
        );

        if not PostJournal('GENERAL', 'DEFAULT') then
            Error('Failed to post dividend for member %1', Member."No.");
    end;

    local procedure GetShareCapitalGLAccount(): Code[20]
    var
        GLAccount: Record "G/L Account";
    begin
        exit('S001-001');
    end;

    local procedure GetShareCapitalPostingGroup(): Code[20]
    var
        PostingGroup: Record "Vendor Posting Group";
    begin
        exit('SHARES');
    end;

    local procedure GetMemberVendorAccount(MemberNo: Code[20]): Code[20]
    var
        Vendor: Record Vendor;
        Acctypes: Record "Account Type";
    begin
        Acctypes.Reset();
        Acctypes.SetRange(Type, Acctypes.Type::"Share Capital");
        If Acctypes.FindFirst() then begin
            Vendor.SetRange("Account Type", Acctypes.Code);
            Vendor.SetRange("Member No.", MemberNo);
            if Vendor.FindFirst() then begin
                exit(Vendor."No.");
            end else
                exit('');
        end;
    end;


    local procedure PostJournal(JournalTemplateName: Code[20]; JournalBatchName: Code[20]): Boolean
    var
        GenJournalLine: Record "Gen. Journal Line";
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
    begin
        GenJournalLine.RESET;
        GenJournalLine.SETRANGE("Journal Template Name", JournalTemplateName);
        GenJournalLine.SETRANGE("Journal Batch Name", JournalBatchName);

        IF GenJournalLine.FINDSET THEN BEGIN
            COMMIT;
            exit(CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post Batch", GenJournalLine));
        END;

        exit(false);
    end;
}