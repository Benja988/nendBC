page 50179 "Loan Repayments Upload"
{
    ApplicationArea = All;
    Caption = 'Loan Repayments Upload';
    PageType = List;
    SourceTable = "Loan Repayments Upload";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No. field.';
                }
                field("Loan No."; Rec."Loan No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Loan No. field.';
                }
                field("Doc No."; Rec."Doc No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Doc No. field.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field("Bank Ac No."; Rec."Bank Ac No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Bank Ac No. field.';
                }
                field("Ext Doc No."; Rec."Ext Doc No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ext Doc No. field.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Amount field.';
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posted field.';
                }
                field("TransType Code"; Rec."TransType Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the TransType Code field.';
                }
            }
        }
    }
}
