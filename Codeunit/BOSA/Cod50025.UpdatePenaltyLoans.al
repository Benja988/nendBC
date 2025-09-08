codeunit 50025 "Update Penalty Loans"
{
    var
        Text000: Label 'Processing Penalty..\';
        Text001: Label 'Member No.   #1#############################\';
        Text002: Label 'Member Name  #2#############################\';
        Text003: Label 'Loan No.     #3#############################\\';
        Text004: Label 'Description  #4#############################\';
        Text005: Label 'Progress          @5@@@@@@@@@@@@@@@@@@@@@@@\';
        Text007: Label 'Posting failed';
        Text008: Label 'Kindly indicate interest run date';
        ProgressWindow: Dialog;
        i: Integer;
        TotalLoanAccount: Integer;
        BOSAManagement: Codeunit "BOSA Management";
        GlobalManagement: Codeunit "Global Management";
        LoanApplicationSetup: Record "Loan Application Setup";
        LoanApplication: Record "Loan Application";
        DateFormula: DateFormula;
        RunDate: Date;
        PostingDate: Date;
        TotalMonthlyRepayment: Decimal;
        Customer: Record Customer;
        Cust: Record Customer;
        LoanRepSch: Record "Loan Repayment Schedule";
        lastPayDate: Date;
        "Loan Application": Record "Loan Application";

    trigger OnRun()
    begin
        BOSAManagement.ReverseWrongPEnalties();
        //PostingDate := Today;
        For PostingDate := 20240701D To Today Do begin
            RunDate := Calcdate('-14D', PostingDate);

            LoanApplicationSetup.Get();
            LoanApplicationSetup.TestField("Penalty Template Name");
            LoanApplicationSetup.TestField("Penalty Batch Name");

            GlobalManagement.ClearJournal(LoanApplicationSetup."Penalty Template Name", LoanApplicationSetup."Penalty Batch Name");
            //--------------------------------------------Charge Loans Penalty--------------------------------------------------------------------
            "Loan Application".Reset();
            "Loan Application".SetRange(Posted, true);
            "Loan Application".SetRange("Loan Restructured", false);
            "Loan Application".SetRange("Pause Loan Penalty", false);
            "Loan Application".SetRange("Loan Product Type", 'NL');
            "Loan Application".SetFilter("Date Filter", '..%1', PostingDate);
            if "Loan Application".FindSet() then begin
                repeat
                    "Loan Application".CalcFields("Outstanding Balance");
                    if "Loan Application"."Outstanding Balance" > 0 then begin
                        if "Loan Application"."Date of Completion" >= PostingDate then begin
                            If Customer.Get("Loan Application"."No.") then begin
                                if Customer.Status = Customer.Status::Blocked then begin
                                end else begin
                                    LoanRepSch.Reset();
                                    LoanRepSch.Reset();
                                    LoanRepSch.SetRange("Loan No.", "Loan Application"."No.");
                                    LoanRepSch.SetRange("Repayment Date", RunDate);
                                    if LoanRepSch.FindLast() then begin
                                        BOSAManagement.CapitalizePenalty11(Customer, RunDate, PostingDate);
                                    end;
                                end;
                            end;
                        end;
                    end;
                until "Loan Application".next = 0;
            end;
            //--------------------------------------------END Charge Loans Penalty----------------------------------------------------------------
            GlobalManagement.PostJournal(LoanApplicationSetup."Penalty Template Name", LoanApplicationSetup."Penalty Batch Name");
        end;
    end;

}
