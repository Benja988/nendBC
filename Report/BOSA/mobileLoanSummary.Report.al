report 50023 "Mobile Loan Summary Report"
{
    DefaultLayout = RDLC;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = 'Report/BOSA/MobileLoanSummary.rdl';
    dataset
    {
        dataitem("Loan Application"; "Loan Application")
        {
            //PrintOnlyIfDetail = true;
            DataItemTableView = where(Posted = filter(true), Reversed = Filter(False), "Loan Product Type" = FILTER('MOB'));
            RequestFilterFields = "Member No.";

            column(No; "No.")
            {
            }
            column(varNOfLoans; varNOfLoans)
            {

            }
            column(Approved_Amount; "Approved Amount")
            {

            }
            column(Total_Interest; "Total Interest")
            {

            }
            column(PinnoAmount; PinnoAmount)
            {

            }
            column(period; period)
            {

            }
            column(Picture; CompanyInfo.Picture)
            {
            }
            column(Name; CompanyInfo.Name)
            {
            }









            trigger OnPreDataItem()
            begin




                if (fromDate <> 0D) AND (toDate <> 0D) then
                    SetFilter("Disbursal Date", '%1..%2', fromDate, toDate);


                period := FORMAT(fromDate) + '..' + Format(toDate);




            end;

            trigger OnAfterGetRecord()
            begin





                LoanApplicationSetup.Get();
                PinnoAmount := Round("Total Interest" * LoanApplicationSetup."Pinno Comm On Mobile Loan Int Account %" / 100);
            end;



        }

    }


    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {
                    field(fromDate; fromDate)
                    {

                    }
                    field(toDate; toDate)
                    {

                    }
                }
            }
        }
        actions
        {
            area(processing)
            {

            }
        }

    }
    labels
    {
        ReportTitle = 'Mobile Loan Summary';
    }
    trigger OnPreReport()
    begin
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(Picture);
    end;







    var
        CompanyInfo: Record "Company Information";
        objDtlCstLdgEnt: Record "Detailed Cust. Ledg. Entry";
        varNOfLoans: Integer;
        dateFilter: Date;
        vardate: Date;
        fromDate: Date;
        toDate: Date;
        objLoanApplication: record "Loan Application";
        PinnoAmount: Decimal;
        LoanApplicationSetup: Record "Loan Application Setup";
        period: Text;




}
