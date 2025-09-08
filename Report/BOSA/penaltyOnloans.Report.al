report 50998 penalltyOnloans
{
    // version TL2.0

    ProcessingOnly = true;
    UsageCategory = Tasks;
    ApplicationArea = All;
    Caption = 'Penalty On Loans';

    dataset
    {
        dataitem("Loan Application"; "Loan Application")
        {
            DataItemTableView = where(Posted = Filter(true), "Loan Restructured" = filter(false), "Pause Loan Penalty" = filter(false), "Loan Product Type" = filter('NL'));

            trigger OnPreDataItem()
            var
                Cust: Record Customer;
            begin
                if PostingDate = 0D then
                    PostingDate := Today;
                RunDate := Calcdate('-14D', PostingDate);

                LoanApplicationSetup.Get();
                LoanApplicationSetup.TestField("Penalty Template Name");
                LoanApplicationSetup.TestField("Penalty Batch Name");

                GlobalManagement.ClearJournal(LoanApplicationSetup."Penalty Template Name", LoanApplicationSetup."Penalty Batch Name");


            end;


            trigger OnAfterGetRecord()
            var
                Customer: Record Customer;
                Cust: Record Customer;
                LoanRepSch: Record "Loan Repayment Schedule";
                lastPayDate: Date;
            begin

                //   for PostingDate := 20240902D To Today do begin
                //   RunDate := Calcdate('-14D', PostingDate);


                //  "Loan Application".SetFilter("Date Filter", '..%1', postingDate);



                Cust.Reset();
                Cust.SetRange("No.", "Loan Application"."No.");
                Cust.SetRange(Status, Cust.Status::Blocked);
                If Cust.FindFirst() then
                    CurrReport.Skip();


                "Loan Application".CalcFields("Outstanding Balance");
                if "Loan Application"."Outstanding Balance" > 0 then begin
                    if "Loan Application"."Date of Completion" < PostingDate then CurrReport.Skip();

                    If Customer.Get("Loan Application"."No.") then begin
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

            //  end;



            trigger OnPostDataItem()
            var
                myInt: Integer;
            begin
                IF GlobalManagement.PostJournal(LoanApplicationSetup."Penalty Template Name", LoanApplicationSetup."Penalty Batch Name") THEN BEGIN
                    EXIT;
                END ELSE BEGIN
                    IF GETLASTERRORTEXT <> '' THEN
                        ERROR(GETLASTERRORTEXT);
                END;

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
        TotalMonthlyRepayment: Decimal;


}

