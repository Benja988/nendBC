
report 59123 "Custom State of Fin. Position"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    RDLCLayout = 'Report\Finance\CustomStatementofFinancialPosition.rdl';
    Caption = 'Statement of Financial Position Custom';
    dataset
    {
        dataitem("G/L Account"; "G/L Account")
        {
            DataItemTableView = where("Income/Balance" = filter("Balance Sheet"));
            column(No_; "No.")
            { }
            column(Name; PadStr('', "G/L Account".Indentation * 2) + "G/L Account".Name)
            { }
            column(Net_Change; "Net Change")
            { }
            column(AsAt; AsAt)
            { }
            column(Bold_control; BoldControl)
            { }

            trigger OnPreDataItem()
            var

            begin
                Dfilter := '..' + Format(AsAt);
                SetFilter("Date Filter", Dfilter);
            end;

            trigger OnAfterGetRecord()
            begin
                "G/L Account".CalcFields("Net Change");
                BoldControl := false;
                if ("G/L Account"."Net Change" = 0) and ("G/L Account"."Account Type" = "G/L Account"."Account Type"::Posting) then
                    CurrReport.Skip();
                if ("G/L Account"."Account Type" <> "G/L Account"."Account Type"::Posting) then
                    BoldControl := True;
            end;

        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(General)
                {
                    field(AsAt; AsAt)
                    {
                        ApplicationArea = All;
                        Caption = 'As At Date';

                    }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(ActionName)
                {
                    ApplicationArea = All;

                }
            }
        }
    }

    var
        myInt: Integer;
        AsAt: Date;
        Dfilter: Text[100];
        SasraSetup: Record SasraReportsMappingSetup;
        Amount: array[150] of Decimal;
        GLAccount: Record "G/L Account";
        GlEntry: Record "G/L Entry";
        BoldControl: Boolean;
}