page 50192 "Loan Disbursement Entry"
{
    ApplicationArea = All;
    Caption = 'Loan Disbursement Entry';
    PageType = ListPart;
    SourceTable = "Loan Disbursemnt Entry";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Bank No."; Rec."Bank No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Bank No. field.';
                }
                field("Bank Name"; Rec."Bank Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Bank Name field.';
                }
                field("External Document No."; "External Document No.")
                {
                    ApplicationArea = All;
                }
                field("Amount to Disburse"; Rec."Amount to Disburse")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Amount to Disburse field.';
                    trigger OnValidate()
                    var
                        Loan: Record "Loan Application";
                    begin
                        /*Loan.Reset();
                        Loan.SetRange("No.", Rec."Loan No.");
                        If Loan.FindFirst() then begin
                            Loan.CalcFields("Total Bank Amount", "Total Refinanced Amount", "Total Posted Bank Amount");
                            if Loan."Total Posted Bank Amount" > 0 then
                                Loan.Variance := Loan."Approved Amount" - Loan."Total Refinanced Amount" - Loan."Total Charges" - Loan."Total Bank Amount" - Loan."Total Posted Bank Amount"
                            else
                                Loan.Variance := Loan."Approved Amount" - Loan."Total Refinanced Amount" - Loan."Total Charges" - Loan."Total Bank Amount";
                            Loan.Modify();
                        end;*/
                        CurrPage.Update();
                    end;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    trigger OnDeleteRecord(): Boolean
    var
        Loan: Record "Loan Application";
    begin
        /*Loan.Reset();
        Loan.SetRange("No.", Rec."Loan No.");
        If Loan.FindFirst() then begin
            Loan.CalcFields("Total Bank Amount", "Total Refinanced Amount", "Total Posted Bank Amount");
            if Loan."Total Posted Bank Amount" > 0 then
                Loan.Variance := Loan."Approved Amount" - Loan."Total Refinanced Amount" - Loan."Total Charges" - Loan."Total Bank Amount" - Loan."Total Posted Bank Amount"
            else
                Loan.Variance := Loan."Approved Amount" - Loan."Total Refinanced Amount" - Loan."Total Charges" - Loan."Total Bank Amount";
            Loan.Modify();
        end;*/
        // CurrPage.Update();
    end;

    trigger OnModifyRecord(): Boolean
    var
        Loan: Record "Loan Application";
    begin
        /*Loan.Reset();
        Loan.SetRange("No.", Rec."Loan No.");
        If Loan.FindFirst() then begin
            Loan.CalcFields("Total Bank Amount", "Total Refinanced Amount", "Total Posted Bank Amount");
            if Loan."Total Posted Bank Amount" > 0 then
                Loan.Variance := Loan."Approved Amount" - Loan."Total Refinanced Amount" - Loan."Total Charges" - Loan."Total Bank Amount" - Loan."Total Posted Bank Amount"
            else
                Loan.Variance := Loan."Approved Amount" - Loan."Total Refinanced Amount" - Loan."Total Charges" - Loan."Total Bank Amount";
            Loan.Modify();
        end;*/
        // CurrPage.Update();
    end;
}
