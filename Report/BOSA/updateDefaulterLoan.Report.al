report 51002 UpdateDefaulterLoan
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;


    dataset
    {
        dataitem("Loan Product Type"; "Loan Product Type")
        {
            trigger OnPreDataItem()
            begin
                if "Loan Product Type".Code = 'MOB' then repPerriod := "Loan Product Type"."Repayment Period";
                if "Loan Product Type".Find('+') then begin
                    "Loan Product Type".Init();
                    "Loan Product Type".Code := 'DEFAULTER';
                    "Loan Product Type".Description := 'Defaulter Loan';
                    "Loan Product Type"."Interest Rate" := 0;
                    "Loan Product Type"."Rounding Precision" := 1;
                    "Loan Product Type".status := "Loan Product Type".Status::Active;
                    "Loan Product Type"."Loan Posting Group" := 'DEFAULTER';
                    "Loan Product Type"."Loan Debt Collection Account" := 'L002-021';
                    "Loan Product Type"."Loan Prepayment Posting Group" := 'A003-008';
                    "Loan Product Type"."Loan Debt % Charge" := 12;
                    "Loan Product Type"."Repayment Method" := "Loan Product Type"."Repayment Method"::"Straight Line";
                    "Loan Product Type"."Repayment Period" := repPerriod;
                    "Loan Product Type"."Repayment Frequency" := "Loan Product Type"."Repayment Frequency"::Monthly;

                    "Loan Product Type".Insert();

                end;
            end;

        }

    }




    var
        myInt: Integer;
        repPerriod: DateFormula;
}