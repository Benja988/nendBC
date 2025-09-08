codeunit 50081 "Recover Loans From Prepayments"
{
    var
        Vendor: Record "Vendor";
        i: Integer;
        GlobalSetup: Record "Global Setup";
        Member: Record "Member";
        LoanProductType: Record "Loan Product Type";
        GLEntry: Record "G/L Entry";
        AccountTypeEnum: Enum "Gen. Journal Account Type";
        BalAccountTypeEnum: Enum "Gen. Journal Account Type";
        AppliesToDocTypeEnum: Enum "Gen. Journal Document Type";
        TransactionTypeCodeSetup: Record "Transaction Type Code Setup";
        JournalTemplateName: Code[20];
        JournalBatchName: Code[20];
        GlobalManagement: Codeunit "Global Management";
        PenaltyRecovered: Boolean;
        PrincipalRecovered: Boolean;
        Interestrecovered: Boolean;
        Recovered: Boolean;
        K: Date;

    trigger OnRun()
    var
    begin
        ProcessPrepayments(20241201D, Today);
    end;

    procedure ProcessPrepayments(startDate: Date; endDate: Date)
    var
        TransactionTypeCodeSetup: Record "Transaction Type Code Setup";
        LoanApplicationSetup: Record "Loan Application Setup";
        SourceCodeSetup: Record "Source Code Setup";
        LoanApprec: Record "Loan Application";
        LoanRepaymentSch: Record "Loan Repayment Schedule";
        LPrePaymentAmount: Decimal;
        Customer: Record Customer;
        Cust: Record Customer;
        PrepaymentRecoveryRec: Record "Loan Prepayment Recovery";

    begin
        PrepaymentRecoveryRec.Reset();
        if PrepaymentRecoveryRec.FindSet() then begin
            PrepaymentRecoveryRec.DeleteAll();
        end;

        For K := 20240101D to Today do begin
            Cust.Reset();
            If Cust.FindSet() then begin
                repeat
                    Cust.CalcFields(Balance);
                    if Cust.Balance > 0 then begin
                        DeleteRecoveryDone(Cust, K);
                    end;
                until Cust.Next() = 0;
            end;
        end;

        For K := 20240101D to Today do begin
            LoanRepaymentSch.Reset();
            LoanRepaymentSch.SetRange("Repayment Date", K);
            if LoanRepaymentSch.FindSet() then begin
                repeat
                    LoanApprec.Reset();
                    LoanApprec.SetRange("No.", LoanRepaymentSch."Loan No.");
                    LoanApprec.SetRange(Posted, true);
                    if LoanApprec.FindSet() then begin
                        clear(LPrePaymentAmount);
                        LoanApprec.CalcFields("Outstanding Balance");
                        GlobalManagement.CalculateLoanPrepayment(LoanApprec."No.", 0D, LoanRepaymentSch."Repayment Date", LPrePaymentAmount);
                        LPrePaymentAmount := -(LPrePaymentAmount);
                        if (LoanApprec."Outstanding Balance" > 0) and (LPrePaymentAmount > 0) then begin
                            if Customer.get(LoanApprec."No.") then begin
                                if Customer.Status <> Customer.Status::Blocked then begin
                                    Recovered := false;
                                    CheckRecoveryDone(Customer, LoanRepaymentSch."Repayment Date");
                                    if Recovered = false then begin
                                        PrepaymentRecoveryRec.Reset();
                                        PrepaymentRecoveryRec.SetRange("Loan No", Customer."No.");
                                        PrepaymentRecoveryRec.SetRange("Posting Date", LoanRepaymentSch."Repayment Date");
                                        if PrepaymentRecoveryRec.FindFirst() then begin
                                            if PrepaymentRecoveryRec.Posted = false then
                                                PrepaymentRecoveryRec.Delete();
                                            PopulateRecoveryRec(Customer, LPrePaymentAmount, LoanRepaymentSch."Repayment Date");
                                        end else
                                            PopulateRecoveryRec(Customer, LPrePaymentAmount, LoanRepaymentSch."Repayment Date");
                                    end;
                                end;
                            end;
                        end;
                    end;
                until LoanRepaymentSch.Next() = 0;
            end;

            PrepaymentRecoveryRec.Reset();
            PrepaymentRecoveryRec.SetRange("Posted", false);
            PrepaymentRecoveryRec.SetRange("Posting Date", K);
            if PrepaymentRecoveryRec.FindSet() then begin
                repeat
                    ProcessRecovery(PrepaymentRecoveryRec, PrepaymentRecoveryRec."Prepayment Amount", PrepaymentRecoveryRec."Posting Date");
                until PrepaymentRecoveryRec.Next() = 0;
            end;
        end;
    end;

    procedure DeleteRecoveryDone(var CustomerRec: Record Customer; checkDate: Date)
    var
        Text000: Label 'Interest Charged-';
        Text0001: Label 'Interest Recovered from Prepayment-';
        Text0002: Label 'Interest Charged Paid from Prepayment-';
        Text0003: Label 'Principal Recovered from Prepayment-';
        Text0004: Label 'Principal Paid from Prepayment-';
        Text0005: Label 'Penalty Recovered from Prepayment-';
        Text0006: Label 'Penalty Paid from Prepayment-';
        //Interest Recovered from Prepayment-BCL00043
        CustomerPostingGroup: Record "Customer Posting Group";
        InterestDue: Decimal;
        PenaltyDue: Decimal;
        LoanRep: Record "Loan Repayment Schedule";
        ExpectedPrincPaid: Decimal;
        PrincipalPaid: Decimal;
        Arrears: array[10] of Decimal;
        TransactionTypeCodeSetup: Record "Transaction Type Code Setup";
        LoanApplicationSetup: Record "Loan Application Setup";
        SourceCodeSetup: Record "Source Code Setup";
        LoanApprec: Record Customer;
        CustLedgEntry: Record "Cust. Ledger Entry";
        DetCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        GLEntry: Record "G/L Entry";
        PostingDesc: Text;
    begin
        with CustomerRec do begin
            TransactionTypeCodeSetup.Get();
            LoanApplicationSetup.Get();
            CustLedgEntry.Reset();
            CustLedgEntry.SetRange("Customer No.", "No.");
            CustLedgEntry.SetRange(Reversed, false);
            CustLedgEntry.SetRange("Posting Date", checkDate);
            CustLedgEntry.SetRange("Journal Batch Name", LoanApplicationSetup."Loan Interest Batch Name");
            if CustLedgEntry.FindSet() then begin
                repeat
                    if (CustLedgEntry.Description = Text0006 + "No.") and (CustLedgEntry."Transaction Type Code" = TransactionTypeCodeSetup."Penalty Paid") then begin
                        DetCustLedgEntry.Reset();
                        DetCustLedgEntry.SetRange("Cust. Ledger Entry No.", CustLedgEntry."Entry No.");
                        if DetCustLedgEntry.FindSet() then begin
                            DetCustLedgEntry.DeleteAll();
                        end;
                        GLEntry.Reset();
                        GLEntry.SetRange("Transaction No.", CustLedgEntry."Transaction No.");
                        If GLEntry.FindSet() then begin
                            GLEntry.DeleteAll();
                        end;
                        CustLedgEntry.Delete();
                    end;
                    if (CustLedgEntry.Description = Text0005 + "No.") and (CustLedgEntry."Transaction Type Code" = TransactionTypeCodeSetup."Loan Prepayment") then begin
                        DetCustLedgEntry.Reset();
                        DetCustLedgEntry.SetRange("Cust. Ledger Entry No.", CustLedgEntry."Entry No.");
                        if DetCustLedgEntry.FindSet() then begin
                            DetCustLedgEntry.DeleteAll();
                        end;
                        GLEntry.Reset();
                        GLEntry.SetRange("Transaction No.", CustLedgEntry."Transaction No.");
                        If GLEntry.FindSet() then begin
                            GLEntry.DeleteAll();
                        end;
                        CustLedgEntry.Delete();
                    end;
                    if (CustLedgEntry.Description = Text0002 + "No.") and (CustLedgEntry."Transaction Type Code" = TransactionTypeCodeSetup."Interest Paid") then begin
                        DetCustLedgEntry.Reset();
                        DetCustLedgEntry.SetRange("Cust. Ledger Entry No.", CustLedgEntry."Entry No.");
                        if DetCustLedgEntry.FindSet() then begin
                            DetCustLedgEntry.DeleteAll();
                        end;
                        GLEntry.Reset();
                        GLEntry.SetRange("Transaction No.", CustLedgEntry."Transaction No.");
                        If GLEntry.FindSet() then begin
                            GLEntry.DeleteAll();
                        end;
                        CustLedgEntry.Delete();
                    end;
                    if (CustLedgEntry.Description = Text0001 + "No.") and (CustLedgEntry."Transaction Type Code" = TransactionTypeCodeSetup."Loan Prepayment") then begin
                        DetCustLedgEntry.Reset();
                        DetCustLedgEntry.SetRange("Cust. Ledger Entry No.", CustLedgEntry."Entry No.");
                        if DetCustLedgEntry.FindSet() then begin
                            DetCustLedgEntry.DeleteAll();
                        end;
                        GLEntry.Reset();
                        GLEntry.SetRange("Transaction No.", CustLedgEntry."Transaction No.");
                        If GLEntry.FindSet() then begin
                            GLEntry.DeleteAll();
                        end;
                        CustLedgEntry.Delete();
                    end;
                    if (CustLedgEntry.Description = Text0004 + "No.") and (CustLedgEntry."Transaction Type Code" = TransactionTypeCodeSetup."Principal Paid") then begin
                        DetCustLedgEntry.Reset();
                        DetCustLedgEntry.SetRange("Cust. Ledger Entry No.", CustLedgEntry."Entry No.");
                        if DetCustLedgEntry.FindSet() then begin
                            DetCustLedgEntry.DeleteAll();
                        end;
                        GLEntry.Reset();
                        GLEntry.SetRange("Transaction No.", CustLedgEntry."Transaction No.");
                        If GLEntry.FindSet() then begin
                            GLEntry.DeleteAll();
                        end;
                        CustLedgEntry.Delete();
                    end;
                    if (CustLedgEntry.Description = Text0003 + "No.") and (CustLedgEntry."Transaction Type Code" = TransactionTypeCodeSetup."Loan Prepayment") then begin
                        DetCustLedgEntry.Reset();
                        DetCustLedgEntry.SetRange("Cust. Ledger Entry No.", CustLedgEntry."Entry No.");
                        if DetCustLedgEntry.FindSet() then begin
                            DetCustLedgEntry.DeleteAll();
                        end;
                        GLEntry.Reset();
                        GLEntry.SetRange("Transaction No.", CustLedgEntry."Transaction No.");
                        If GLEntry.FindSet() then begin
                            GLEntry.DeleteAll();
                        end;
                        CustLedgEntry.Delete();
                    end;
                until CustLedgEntry.Next() = 0;
            end;
        end;
    end;


    procedure CheckRecoveryDone(var CustomerRec: Record Customer; checkDate: Date)
    var
        Text000: Label 'Interest Charged-';
        Text0001: Label 'Interest Recovered from Prepayment-';
        Text0002: Label 'Interest Charged Paid from Prepayment-';
        Text0003: Label 'Principal Recovered from Prepayment-';
        Text0004: Label 'Principal Paid from Prepayment-';
        Text0005: Label 'Penalty Recovered from Prepayment-';
        Text0006: Label 'Penalty Paid from Prepayment-';
        CustomerPostingGroup: Record "Customer Posting Group";
        InterestDue: Decimal;
        PenaltyDue: Decimal;
        LoanRep: Record "Loan Repayment Schedule";
        ExpectedPrincPaid: Decimal;
        PrincipalPaid: Decimal;
        Arrears: array[10] of Decimal;
        TransactionTypeCodeSetup: Record "Transaction Type Code Setup";
        LoanApplicationSetup: Record "Loan Application Setup";
        SourceCodeSetup: Record "Source Code Setup";
        LoanApprec: Record Customer;
        CustLedgEntry: Record "Cust. Ledger Entry";
        DetCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        PostingDesc: Text;
    begin
        with CustomerRec do begin
            Interestrecovered := false;
            PrincipalRecovered := false;
            PenaltyRecovered := false;
            Recovered := false;

            TransactionTypeCodeSetup.Get();
            LoanApplicationSetup.Get();
            CustLedgEntry.Reset();
            CustLedgEntry.SetRange("Customer No.", "No.");
            CustLedgEntry.SetRange(Reversed, false);
            CustLedgEntry.SetRange("Posting Date", checkDate);
            CustLedgEntry.SetRange("Journal Batch Name", LoanApplicationSetup."Loan Interest Batch Name");
            if CustLedgEntry.FindSet() then begin
                repeat
                    if (CustLedgEntry.Description = Text0006 + "No.") and (CustLedgEntry."Transaction Type Code" = TransactionTypeCodeSetup."Penalty Paid") then begin
                        PenaltyRecovered := true;
                    end;
                    if (CustLedgEntry.Description = Text0002 + "No.") and (CustLedgEntry."Transaction Type Code" = TransactionTypeCodeSetup."Interest Paid") then begin
                        Interestrecovered := true;
                    end;
                    if (CustLedgEntry.Description = Text0004 + "No.") and (CustLedgEntry."Transaction Type Code" = TransactionTypeCodeSetup."Principal Paid") then begin
                        PrincipalRecovered := true;
                    end;
                until CustLedgEntry.Next() = 0;

                if (PenaltyRecovered = true) and (Interestrecovered = true) and (PrincipalRecovered = true) then
                    Recovered := true
                else
                    Recovered := false;
            end;
        end;
    end;

    procedure PopulateRecoveryRec(var Customer: Record Customer; PrepaymentAmount: Decimal; CheckDate: Date)
    var
        Text000: Label 'Interest Charged-';
        Text0001: Label 'Interest Recovered from Prepayment-';
        Text0002: Label 'Interest Charged Paid from Prepayment-';
        Text0003: Label 'Principal Recovered from Prepayment-';
        Text0004: Label 'Principal Paid from Prepayment-';
        Text0005: Label 'Penalty Recovered from Prepayment-';
        Text0006: Label 'Penalty Paid from Prepayment-';
        CustomerPostingGroup: Record "Customer Posting Group";
        InterestDue: Decimal;
        PenaltyDue: Decimal;
        DateFilter: Text[100];
        DCustL: Record "Detailed Cust. Ledg. Entry";
        OutBal: Decimal;
        LPrePaymentAmount: Decimal;
        IntRecov: Decimal;
        PrincBal: Decimal;
        PrincRecov: Decimal;
        PenaltyRecov: Decimal;
        PrincRepay: Decimal;
        LoanRep: Record "Loan Repayment Schedule";
        ExpectedPrincPaid: Decimal;
        PrincipalPaid: Decimal;
        Arrears: array[10] of Decimal;
        TransactionTypeCodeSetup: Record "Transaction Type Code Setup";
        LoanApplicationSetup: Record "Loan Application Setup";
        SourceCodeSetup: Record "Source Code Setup";
        LoanPrepaymentRec: Record "Loan Prepayment Recovery";
        EntryNo: Integer;
        AmountToRecover: Decimal;
    begin
        with Customer do begin
            LoanApplicationSetup.GET;
            SourceCodeSetup.GET;
            GlobalSetup.Get();
            TransactionTypeCodeSetup.Get();
            OutBal := 0;
            LPrePaymentAmount := 0;
            IntRecov := 0;
            PenaltyRecov := 0;
            PenaltyDue := 0;
            PrincBal := 0;
            PrincRecov := 0;
            ExpectedPrincPaid := 0;
            PrincipalPaid := 0;
            AmountToRecover := 0;

            DCustL.Reset();
            DCustL.SetRange("Customer No.", Customer."No.");
            DCustL.SetFilter("Posting Date", '<=%1', CalcDate('7D', CheckDate));
            if DCustL.FindSet() then begin
                repeat
                    OutBal += DCustL.Amount;
                    If (DCustL."Transaction Type Code" = TransactionTypeCodeSetup."Principal Paid") or (DCustL."Transaction Type Code" = TransactionTypeCodeSetup."New Loan") then
                        PrincBal += DCustL.Amount;
                until DCustL.Next = 0;
            end;
            LPrePaymentAmount := PrepaymentAmount;
            GlobalManagement.CalculateLoanArrearsAndOverpayment(Customer."No.", 0D, CalcDate('7D', CheckDate), Arrears[1], Arrears[2], Arrears[3], Arrears[4], Arrears[5], Arrears[6]);
            PrincRecov := Arrears[1];
            IntRecov := Arrears[2];
            PenaltyRecov := Arrears[4];
            SourceCodeSetup.TestField(Loan);
            TransactionTypeCodeSetup.TestField("Interest Due");
            TransactionTypeCodeSetup.TestField("Interest Paid");
            LoanApplicationSetup.TestField("Loan Interest Template Name");
            LoanApplicationSetup.TestField("Loan Interest Batch Name");
            If IntRecov >= LPrePaymentAmount then begin
                IntRecov := LPrePaymentAmount;
                LPrePaymentAmount := 0;
            end else begin
                IntRecov := IntRecov;
                LPrePaymentAmount -= IntRecov;
            end;

            If PenaltyRecov >= LPrePaymentAmount then begin
                PenaltyRecov := LPrePaymentAmount;
                LPrePaymentAmount := 0;
            end else begin
                PenaltyRecov := PenaltyRecov;
                LPrePaymentAmount -= PenaltyRecov;
            end;

            If PrincRecov >= LPrePaymentAmount then begin
                PrincRecov := LPrePaymentAmount;
                LPrePaymentAmount := 0;
            end else begin
                PrincRecov := PrincRecov;
                LPrePaymentAmount -= PrincRecov;
            end;

            AmountToRecover := IntRecov + PrincRecov + PenaltyRecov;
            if AmountToRecover > 0 then begin
                LoanPrepaymentRec.Reset();
                if LoanPrepaymentRec.FindLast() then
                    EntryNo := LoanPrepaymentRec."Entry No" + 1
                else
                    EntryNo := 1;
                LoanPrepaymentRec.Init();
                LoanPrepaymentRec."Entry No" := EntryNo;
                LoanPrepaymentRec."Loan No" := "No.";
                LoanPrepaymentRec."Loan Product" := Name;
                LoanPrepaymentRec."Member No" := "Member No.";
                LoanPrepaymentRec."Member Name" := "Member Name";
                LoanPrepaymentRec."Prepayment Amount" := PrepaymentAmount;
                LoanPrepaymentRec."Amount Recovered" := PrincRecov + IntRecov + PenaltyRecov;
                LoanPrepaymentRec."Date Recovered" := Today;
                LoanPrepaymentRec."Recovered By" := UserId;
                LoanPrepaymentRec."Principal Recovered" := PrincRecov;
                LoanPrepaymentRec."Interest Recovered" := IntRecov;
                LoanPrepaymentRec."Penalty Recovered" := PenaltyRecov;
                LoanPrepaymentRec."Posting Date" := CheckDate;
                LoanPrepaymentRec.Insert();
            end;
        end;
    end;

    procedure ProcessRecovery(var PrepaymentRecovery: Record "Loan Prepayment Recovery"; PrepaymentAmount: Decimal; CheckDate: Date)
    var
        Text000: Label 'Interest Charged-';
        Text0001: Label 'Interest Recovered from Prepayment-';
        Text0002: Label 'Interest Charged Paid from Prepayment-';
        Text0003: Label 'Principal Recovered from Prepayment-';
        Text0004: Label 'Principal Paid from Prepayment-';
        Text0005: Label 'Penalty Recovered from Prepayment-';
        Text0006: Label 'Penalty Paid from Prepayment-';
        CustomerPostingGroup: Record "Customer Posting Group";
        InterestDue: Decimal;
        PenaltyDue: Decimal;
        DateFilter: Text[100];
        DCustL: Record "Detailed Cust. Ledg. Entry";
        OutBal: Decimal;
        LPrePaymentAmount: Decimal;
        IntRecov: Decimal;
        PrincBal: Decimal;
        PrincRecov: Decimal;
        PenaltyRecov: Decimal;
        PrincRepay: Decimal;
        LoanRep: Record "Loan Repayment Schedule";
        ExpectedPrincPaid: Decimal;
        PrincipalPaid: Decimal;
        Arrears: array[10] of Decimal;
        TransactionTypeCodeSetup: Record "Transaction Type Code Setup";
        LoanApplicationSetup: Record "Loan Application Setup";
        SourceCodeSetup: Record "Source Code Setup";
        LoanPrepaymentRec: Record "Loan Prepayment Recovery";
        EntryNo: Integer;
        Customer: Record Customer;
        LoanApp: Record "Loan Application";
    begin
        with PrepaymentRecovery do begin
            LoanApplicationSetup.GET;
            LoanApp.Get("Loan No");
            LoanProductType.Get(LoanApp."Loan Product Type");
            SourceCodeSetup.GET;
            GlobalSetup.Get();
            TransactionTypeCodeSetup.Get();
            OutBal := 0;
            LPrePaymentAmount := 0;
            IntRecov := 0;
            PenaltyRecov := 0;
            PenaltyDue := 0;
            PrincBal := 0;
            PrincRecov := 0;
            ExpectedPrincPaid := 0;
            PrincipalPaid := 0;

            Customer.get("Loan No");
            if "Interest Recovered" > 0 then begin
                IntRecov := "Interest Recovered";
            end;
            if "Penalty Recovered" > 0 then begin
                PenaltyRecov := "Penalty Recovered";
            end;
            if "Principal Recovered" > 0 then begin
                PrincRecov := "Principal Recovered";
            end;

            //Recover Penalty
            If PenaltyRecov > 0 then begin
                GlobalManagement.CreateLoanIntJournal(LoanApplicationSetup."Loan Interest Template Name", LoanApplicationSetup."Loan Interest Batch Name", 'REC' + FORMAT(CheckDate), Customer."No.", CheckDate, AccountTypeEnum::Customer, Customer."No.", Text0005 + Customer."No.", PenaltyRecov, LoanProductType."Loan Prepayment Posting Group",
                TransactionTypeCodeSetup."Loan Prepayment", SourceCodeSetup.Loan, Customer."Global Dimension 1 Code", BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '', Customer."Member No.");
                GlobalManagement.CreateLoanIntJournal(LoanApplicationSetup."Loan Interest Template Name", LoanApplicationSetup."Loan Interest Batch Name", 'REC' + FORMAT(CheckDate), Customer."No.", CheckDate, AccountTypeEnum::Customer, Customer."No.", Text0006 + Customer."No.", -PenaltyRecov, LoanProductType."Penalty Due Posting Group",
                TransactionTypeCodeSetup."Penalty Paid", SourceCodeSetup.Loan, Customer."Global Dimension 1 Code", BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '', Customer."Member No.");
                Posted := true;
            end;
            //Recover Interest
            If IntRecov > 0 then begin
                GlobalManagement.CreateLoanIntJournal(LoanApplicationSetup."Loan Interest Template Name", LoanApplicationSetup."Loan Interest Batch Name", 'REC' + FORMAT(CheckDate), Customer."No.", CheckDate, AccountTypeEnum::Customer, Customer."No.", Text0001 + Customer."No.", IntRecov, LoanProductType."Loan Prepayment Posting Group",
                TransactionTypeCodeSetup."Loan Prepayment", SourceCodeSetup.Loan, Customer."Global Dimension 1 Code", BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '', Customer."Member No.");
                GlobalManagement.CreateLoanIntJournal(LoanApplicationSetup."Loan Interest Template Name", LoanApplicationSetup."Loan Interest Batch Name", 'REC' + FORMAT(CheckDate), Customer."No.", CheckDate, AccountTypeEnum::Customer, Customer."No.", Text0002 + Customer."No.", -IntRecov, LoanProductType."Interest Due Posting Group",
                TransactionTypeCodeSetup."Interest Paid", SourceCodeSetup.Loan, Customer."Global Dimension 1 Code", BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '', Customer."Member No.");
                Posted := true;
            end;
            //Recover Principal
            If PrincRecov > 0 Then begin
                GlobalManagement.CreateLoanIntJournal(LoanApplicationSetup."Loan Interest Template Name", LoanApplicationSetup."Loan Interest Batch Name", 'REC' + FORMAT(CheckDate), Customer."No.", CheckDate, AccountTypeEnum::Customer, Customer."No.", Text0003 + Customer."No.", PrincRecov, LoanProductType."Loan Prepayment Posting Group",
                TransactionTypeCodeSetup."Loan Prepayment", SourceCodeSetup.Loan, Customer."Global Dimension 1 Code", BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '', Customer."Member No.");
                GlobalManagement.CreateLoanIntJournal(LoanApplicationSetup."Loan Interest Template Name", LoanApplicationSetup."Loan Interest Batch Name", 'REC' + FORMAT(CheckDate), Customer."No.", CheckDate, AccountTypeEnum::Customer, Customer."No.", Text0004 + Customer."No.", -PrincRecov, LoanProductType."Loan Posting Group",
                TransactionTypeCodeSetup."Principal Paid", SourceCodeSetup.Loan, Customer."Global Dimension 1 Code", BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '', Customer."Member No.");
                Posted := true;
            end;

            If GlobalManagement.PostJournal(LoanApplicationSetup."Loan Interest Template Name", LoanApplicationSetup."Loan Interest Batch Name") then
                Modify(true);
        end;
    end;

}
