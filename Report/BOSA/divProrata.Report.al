report 50888 DivAllocations
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'Report/BOSA/Divprorata2.rdl';

    dataset
    {
        dataitem(DivBuffer; DivBuffer)
        {
            RequestFilterFields = Month, "Member No";
            column(Month; Month)
            {

            }
            column(Balance; Balance)
            {

            }
            column(Interest_Rate; "Interest Rate")
            {
            }
            Column(Dividend; Dividend)
            {

            }
            column(Member_No; "Member No")
            {

            }
            column(interestOnShares; interestOnShares)
            {

            }
            column(Picture; CompanyInfo.Picture)
            {
            }
            column(Name; CompanyInfo.Name)
            {
            }
            trigger OnAfterGetRecord()
            begin
                interestOnShares := 0;
                interestOnShares := DivBuffer."Share Capital";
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
        ReportTitle = 'Dividend Report';
    }


    var
        myInt: Integer;
        CompanyInfo: Record "Company Information";
        interestOnShares: Decimal;

}