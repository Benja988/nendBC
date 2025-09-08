report 51999 incorrectPenalties
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    RDLCLayout = 'Report\BOSA\incorrectPen.rdl';


    dataset
    {
        dataitem("Loan Application"; "Loan Application")
        {
            DataItemTableView = where("Loan Product Type" = filter('MOB'));

            column(No_; "No.")
            {

            }
            column(Outstanding_Balance; "Outstanding Balance")
            {

            }
            trigger OnAfterGetRecord()
            begin
                dtlCust.Reset();
                dtlCust.SetFilter(Reversed, '%1', false);
                dtlCust.SetFilter("Transaction Type Code", 'PENDUE');
                dtlCust.SetRange("Customer No.", "No.");
                if not dtlCust.Find('-') then CurrReport.Skip();
            end;
        }
    }




    var
        myInt: Integer;
        dtlCust: Record "Cust. Ledger Entry";
}