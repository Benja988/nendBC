codeunit 50017 "Charge Penalty Mobile Loans"
{
    var
        Cust: Record Customer;
        LoanRepSch: Record "Loan Repayment Schedule";
        disbursalDate: Date;
        "Loan Application": Record "Loan Application";
        LoanApplicationSetup: Record "Loan Application Setup";
        GlobalManagement: Codeunit "Global Management";
        RunDate: Date;
        BOSAManagement: Codeunit "BOSA Management";
        LoanApplication: Record "Loan Application";
        LoanProductType: Record "Loan Product Type";
        Text000: Label 'Penalty Charged-';
        CustomerPostingGroup: Record "Customer Posting Group";
        PenaltyDue: Decimal;
        Outbal: Decimal;
        DCustL: Record "Detailed Cust. Ledg. Entry";
        DFilter: Text[100];
        AmoutInArrears: array[4] of Decimal;
        Overpayment: array[2] of Decimal;
        TotalArrears: Decimal;
        LoanRepaymentSchedule: Record "Loan Repayment Schedule";
        TotalMonthlyRepayment: Decimal;
        AmountPaid: Decimal;
        MonthDateFilter: Text;
        Prepayment: Decimal;
        dateDiff: Integer;
        penAmt: Decimal;
        PenCharged: Decimal;
        defaulterLoanNo: Code[35];
        intBal: Decimal;
        princBal: Decimal;
        penBal: Decimal;
        SourceCodeSetup: Record "Source Code Setup";
        TransactionTypeCodeSetup: Record "Transaction Type Code Setup";
        AccountTypeEnum: Enum "Gen. Journal Account Type";
        BalAccountTypeEnum: Enum "Gen. Journal Account Type";
        AppliesToDocTypeEnum: Enum "Gen. Journal Document Type";
        JournalTemplateName: Code[20];
        JournalBatchName: Code[20];
        Member: Record Member;
        CustL: Record "Cust. Ledger Entry";
        GenJournalLine: Record "Gen. Journal Line";
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        postingDate: Date;
        LoanApp: Record "Loan Application";

    trigger OnRun()
    begin
        //  for postingDate := 20240101D To Today do begin
        postingDate := Today;
        LoanApplicationSetup.Get();
        GlobalManagement.ClearJournal(LoanApplicationSetup."Penalty Template Name", LoanApplicationSetup."Penalty Batch Name");

        "Loan Application".Reset();
        "Loan Application".SetRange(Posted, true);
        //"Loan Application".SetFilter("Date Filter", '..%1', postingDate);
        if "Loan Application".FindSet() then begin
            repeat
                "Loan Application".CalcFields("Outstanding Balance");
                LoanProductType.Get("Loan Application"."Loan Product Type");
                If LoanProductType."E-Loan" = true then begin
                    "Loan Application".CalcFields("Outstanding Balance");
                    if "Loan Application"."Outstanding Balance" > 0 then begin
                        Cust.Get("Loan Application"."No.");
                        if "Loan Application"."Date of Completion" >= postingDate then begin
                            LoanRepSch.Reset();
                            LoanRepSch.SetRange("Loan No.", "Loan Application"."No.");
                            LoanRepSch.SetRange("Repayment Date", postingDate);
                            if LoanRepSch.FindFirst() then begin
                                LoanApp.Reset();
                                LoanApp.SetRange("No.", "Loan Application"."No.");
                                LoanApp.SetFilter("Date Filter", '..%1', postingDate);
                                If LoanApp.FindFirst() then begin
                                    LoanApp.CalcFields("Outstanding Balance");
                                    CapitalizePenaltyMob(Cust, "Loan Application"."Disbursal Date", postingDate, LoanApp);
                                end;
                            end;
                        end else begin
                            if CalcDate('1M', "Loan Application"."Date of Completion") = postingDate then begin
                                CreateMobileDefaultLoan(Cust, postingDate);
                            end;
                        end;
                    end;
                end;
            until "Loan Application".Next = 0;
        end;

        GenJournalLine.RESET;
        GenJournalLine.SETRANGE("Journal Template Name", LoanApplicationSetup."Penalty Template Name");
        GenJournalLine.SETRANGE("Journal Batch Name", LoanApplicationSetup."Penalty Batch Name");
        IF GenJournalLine.FINDSET THEN BEGIN
            GenJnlPostBatch.RUN(GenJournalLine);
        end;
    end;
    // end;

    procedure CapitalizePenaltyMob(Customer: Record Customer; RunDate: Date; PostingDate: Date; Loan: Record "Loan Application")
    var
        Outbal: Decimal;
    begin
        with Customer do begin

            LoanApplicationSetup.GET;
            SourceCodeSetup.GET;
            LoanProductType.Get(Customer."Customer Posting Group");
            TransactionTypeCodeSetup.Get();
            SourceCodeSetup.TestField(Loan);
            TransactionTypeCodeSetup.TestField("Penalty Due");
            TransactionTypeCodeSetup.TestField("Penalty Paid");
            LoanApplicationSetup.TestField("Penalty Template Name");
            LoanApplicationSetup.TestField("Penalty Batch Name");
            DFilter := '..' + Format(PostingDate);
            Outbal := 0;
            Loan.CalcFields("Outstanding Balance");
            Outbal := Loan."Outstanding Balance";
            MonthDateFilter := Format(RunDate) + '..' + Format(PostingDate);

            CustL.Reset();
            CustL.SetRange("Customer No.", Customer."No.");
            CustL.SetFilter("Posting Date", MonthDateFilter);
            CustL.SetRange("Transaction Type Code", TransactionTypeCodeSetup."Principal Paid", TransactionTypeCodeSetup."Loan Prepayment");
            CustL.SetRange(Reversed, false);
            if CustL.FindSet() then begin
                repeat
                    CustL.CalcFields("Credit Amount");
                    AmountPaid += CustL."Credit Amount";
                until CustL.Next = 0;
            end;

            if AmountPaid = 0 then begin
                PenaltyDue := 0;
                PenaltyDue := Round(((5 / 100) * Outbal), 1, '=');
            end;

            if AmountPaid > 0 then begin
                PenaltyDue := 0;
                if AmountPaid < Loan."Approved Amount" then begin
                    PenaltyDue := Round(((5 / 100) * Outbal), 1, '=');
                end
            end;

            CustL.Reset();
            CustL.SetRange("Customer No.", Customer."No.");
            CustL.SetRange("Posting Date", PostingDate);
            CustL.SetRange(Reversed, false);
            CustL.SetRange("Transaction Type Code", 'PENDUE');
            if not CustL.FindSet() then begin
                PenaltyDue := PenaltyDue;
            end else begin
                PenaltyDue := 0;
            end;

            If PenaltyDue > 0 Then Begin
                GlobalManagement.CreateJournal(LoanApplicationSetup."Penalty Template Name", LoanApplicationSetup."Penalty Batch Name", 'PEN-' + Format(PostingDate), "No.", PostingDate, AccountTypeEnum::Customer, "No.", Text000 + "No.", PenaltyDue, LoanProductType."Penalty Paid Posting Group",
                TransactionTypeCodeSetup."Penalty Due", SourceCodeSetup.Loan, "Global Dimension 1 Code", BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '');
                GlobalManagement.CreateJournal(LoanApplicationSetup."Penalty Template Name", LoanApplicationSetup."Penalty Batch Name", 'PEN-' + Format(PostingDate), "No.", PostingDate, AccountTypeEnum::"G/L Account", LoanProductType."Penalty Paid Posting Group", Text000 + "No.", -PenaltyDue, '',
                '', SourceCodeSetup.Loan, "Global Dimension 1 Code", BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '');
            end;
        end;
    end;

    procedure CreateMobileDefaultLoan(Var Customer: Record Customer; postingDate: Date)
    begin
        with Customer Do Begin
            Customer.SetFilter("Date Filter", '..%1', PostingDate);
            LoanApplicationSetup.GET;

            IF Member.GET(BOSAManagement.fnGetmemberNo("No.")) THEN BEGIN
                penBal := 0;
                intBal := 0;
                princBal := 0;
                Outbal := 0;

                CalcFields("Net Change");
                Outbal := "Net Change";
                DFilter := '..' + Format(PostingDate);

                DCustL.Reset();
                DCustL.SetRange("Customer No.", Customer."No.");
                DCustL.SetFilter("Posting Date", DFilter);
                if DCustL.FindSet() then begin
                    repeat
                        if (DCustL."Transaction Type Code" = 'PENDUE') or (DCustL."Transaction Type Code" = 'PENPAID') then
                            penBal += DCustL.Amount;
                        if (DCustL."Transaction Type Code" = 'INTPAID') or (DCustL."Transaction Type Code" = 'INTDUE') then
                            intBal += DCustL.Amount;
                        if (DCustL."Transaction Type Code" = 'NEWLOAN') or (DCustL."Transaction Type Code" = 'PPAID') then
                            princBal += DCustL.Amount;
                    until DCustL.Next() = 0;
                end;

                defaulterLoanNo := BOSAManagement.createDefaulterloanAccount(Outbal, Member."Phone No.");
                IF LoanApplication.GET(defaulterLoanNo) THEN BEGIN
                    // clear interest
                    GlobalManagement.CreateJournal(LoanApplicationSetup."Penalty Template Name", LoanApplicationSetup."Penalty Batch Name", 'REC-' + Format(Today), "No.", postingDate, AccountTypeEnum::Customer, "No.", 'loan Recovered Mob ' + "No.", -intBal, LoanProductType."Interest Due Posting Group",
                    'INTPAID', SourceCodeSetup.Loan, "Global Dimension 1 Code", BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '');
                    //recover penalty
                    GlobalManagement.CreateJournal(LoanApplicationSetup."Penalty Template Name", LoanApplicationSetup."Penalty Batch Name", 'REC-' + Format(Today), "No.", postingDate, AccountTypeEnum::Customer, "No.", 'Penalty Recovered ' + "No.", -penBal, LoanProductType."Penalty Due Posting Group",
                    'PENPAID', SourceCodeSetup.Loan, "Global Dimension 1 Code", BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '');
                    //recover principal
                    GlobalManagement.CreateJournal(LoanApplicationSetup."Penalty Template Name", LoanApplicationSetup."Penalty Batch Name", 'REC-' + Format(Today), "No.", postingDate, AccountTypeEnum::Customer, "No.", 'Principal Recovered ' + "No.", -princBal, LoanProductType."Loan Posting Group",
                    'PPAID', SourceCodeSetup.Loan, "Global Dimension 1 Code", BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '');
                    //newLoan
                    GlobalManagement.CreateJournal(LoanApplicationSetup."Penalty Template Name", LoanApplicationSetup."Penalty Batch Name", 'REC-' + Format(Today), "No.", postingDate, AccountTypeEnum::Customer, defaulterLoanNo, 'Defaulter Recovery ' + "No.", Outbal, '',
                    'NEWLOAN', SourceCodeSetup.Loan, LoanApplication."Global Dimension 1 Code", BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '');
                end;
            end
        end;
    end;
}
