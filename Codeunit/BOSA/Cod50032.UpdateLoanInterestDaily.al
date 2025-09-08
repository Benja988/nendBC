codeunit 50032 "Update Loan Interest Daily"
{
    var
        Loan: Record "Loan Application";
        CustL: Record "Cust. Ledger Entry";
        i: Date;
        StartDate: Date;
        LoanApplicationSetup: Record "Loan Application Setup";
        GlobalManagement: Codeunit "Global Management";

    trigger OnRun()
    var
        Customer: Record Customer;
        BOSAManagement: Codeunit "BOSA Management";
        ReversalEntry: Record "Reversal Entry";
    begin
        //DataItemTableView = where(Posted = Filter(true), "Loan Restructured" = filter(false), "Pause Loan Interest" = filter(false), "Interest Rate" = filter(<> 0), "Loan Product Type" = filter(<> 'MOB'));
        LoanApplicationSetup.Get();
        LoanApplicationSetup.TestField("Loan Interest Template Name");
        LoanApplicationSetup.TestField("Loan Interest Batch Name");


        Loan.Reset();
        Loan.SetRange(Posted, true);
        Loan.SetRange("Loan Restructured", false);
        Loan.SetRange("Pause Loan Interest", false);
        loan.SetFilter("Interest Rate", '<>%1', 0);
        loan.SetFilter("Loan Product Type", '<>%1', 'MOB');
        If Loan.FindSet() then begin
            repeat
                i := 0D;
                StartDate := 0D;
                Loan.CalcFields("Outstanding Balance");
                if (Loan."Outstanding Balance" > 0) then begin
                    CustL.Reset();
                    CustL.SetRange("Customer No.", Loan."No.");
                    CustL.SetRange(Reversed, false);
                    CustL.SetRange("Transaction Type Code", 'INTDUE');
                    CustL.SetFilter("Posting Date", '%1..%2', 20250403D, 20250404D);
                    if CustL.FindSet() then begin
                        repeat
                            ReversalEntry.SetHideWarningDialogs();
                            ReversalEntry.SetHideDialog(true);
                            ReversalEntry.ReverseTransaction(CustL."Transaction No.");
                        until CustL.Next() = 0;
                    end;
                    CustL.Reset();
                    CustL.SetRange("Customer No.", Loan."No.");
                    CustL.SetRange(Reversed, false);
                    CustL.SetRange(Description, 'Interest Charged Paid from Prepayment-' + Loan."No.");
                    CustL.SetFilter("Posting Date", '%1..%2', 20250403D, 20250404D);
                    if CustL.FindSet() then begin
                        repeat
                            ReversalEntry.SetHideWarningDialogs();
                            ReversalEntry.SetHideDialog(true);
                            ReversalEntry.ReverseTransaction(CustL."Transaction No.");
                        until CustL.Next() = 0;
                    end;

                    CustL.Reset();
                    CustL.SetRange("Customer No.", Loan."No.");
                    CustL.SetRange(Reversed, false);
                    CustL.SetRange("Transaction Type Code", 'INTDUE');
                    CustL.SetFilter("Posting Date", '..%1', 20250402D);
                    if CustL.FindLast() then begin
                        StartDate := CustL."Posting Date";

                        for i := CalcDate('1D', StartDate) To Today do begin
                            if Loan."Date of Completion" >= i then begin
                                GlobalManagement.ClearJournal(LoanApplicationSetup."Loan Interest Template Name", LoanApplicationSetup."Loan Interest Batch Name");

                                If Customer.Get(Loan."No.") then begin
                                    BOSAManagement.CapitalizeInterestDaily(Customer, i, i);
                                end else begin
                                    BOSAManagement.CreateLoanAccount(Loan);
                                    if Customer.Get(Loan."No.") then
                                        BOSAManagement.CapitalizeInterestDaily(Customer, i, i);
                                end;

                                GlobalManagement.PostJournal(LoanApplicationSetup."Loan Interest Template Name", LoanApplicationSetup."Loan Interest Batch Name");
                            end;
                        end;
                    end;
                end;
            until Loan.Next() = 0;
        end;
    end;
}
