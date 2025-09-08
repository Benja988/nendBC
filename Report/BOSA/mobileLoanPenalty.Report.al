report 51000 penalltyOnMobileLoans
{
    // version TL2.0

    ProcessingOnly = true;
    UsageCategory = Tasks;
    ApplicationArea = All;
    Caption = 'Penalty On Mobile Loans';

    dataset
    {
        dataitem("Loan Application"; "Loan Application")
        {
            DataItemTableView = where(Posted = Filter(true), "Loan Restructured" = filter(false), "Pause Loan Penalty" = filter(false), "Loan Product Type" = filter('MOB'));

            trigger OnPreDataItem()
            var
                Cust: Record Customer;
            begin
                if PostingDate = 0D then
                    PostingDate := Today;
                RunDate := Calcdate('<-CM>', PostingDate);

                LoanApplicationSetup.Get();
                LoanApplicationSetup.TestField("Penalty Template Name");
                LoanApplicationSetup.TestField("Penalty Batch Name");
            end;


            trigger OnAfterGetRecord()
            var
                Customer: Record Customer;
                Cust: Record Customer;
                LoanRepSch: Record "Loan Repayment Schedule";
                disbursalDate: Date;
            begin

                Cust.Reset();
                Cust.SetRange("No.", "Loan Application"."No.");
                Cust.SetRange(Status, Cust.Status::Blocked);
                If Cust.FindFirst() then
                    CurrReport.Skip();
                GlobalManagement.ClearJournal(LoanApplicationSetup."Penalty Template Name", LoanApplicationSetup."Penalty Batch Name");

                "Loan Application".CalcFields("Outstanding Balance");
                if "Loan Application"."Outstanding Balance" > 0 then begin

                    if "Loan Application"."Date of Completion" < RunDate then CurrReport.Skip();
                    If Customer.Get("Loan Application"."No.") then begin
                        LoanRepSch.Reset();
                        LoanRepSch.SetRange("Loan No.", "Loan Application"."No.");
                        //   LoanRepSch.SetRange("Repayment Date", PostingDate);
                        LoanRepSch.SetFilter("Repayment Date", '<=%1', PostingDate);

                        if LoanRepSch.FindLast() then begin
                            //  lastPayDate := LoanRepSch."Repayment Date";
                            disbursalDate := "Loan Application"."Disbursal Date";
                            Message('%1| %2', "No.", disbursalDate);

                            BOSAManagement.CapitalizePenaltyMob(Customer, RunDate, PostingDate, disbursalDate);

                        end;
                    end;
                end;
                GlobalManagement.PostJournal(LoanApplicationSetup."Penalty Template Name", LoanApplicationSetup."Penalty Batch Name");
            end;

            trigger OnPostDataItem()
            var
                myInt: Integer;
            begin



            end;
        }

    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                field(PostingDate; PostingDate)
                {
                    ApplicationArea = All;
                    Caption = 'Posting Date';
                }
            }
        }

        actions
        {
        }
    }

    trigger OnPostReport()
    var
        myInt: Integer;
    begin
        //IF GUIALLOWED THEN BEGIN
        //IF GlobalManagement.PostJournal(LoanApplicationSetup."Loan Interest Template Name", LoanApplicationSetup."Loan Interest Batch Name") THEN BEGIN
        //UpdateNexDueDate(LoanApplication);
        //END ELSE
        //ERROR(GETLASTERRORTEXT);
        //end;
    end;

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


}

