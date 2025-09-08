page 50185 "July Rep"
{
    ApplicationArea = All;
    Caption = 'July Rep';
    PageType = List;
    SourceTable = "July Member Cont";
    UsageCategory = Lists;
    
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Bank Acc"; Rec."Bank Acc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Bank Acc field.';
                }
                field(Deposits; Rec.Deposits)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Deposits field.';
                }
                field("Doc No."; Rec."Doc No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Doc No. field.';
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Entry No. field.';
                }
                field(Interest; Rec.Interest)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Interest field.';
                }
                field("Loan No."; Rec."Loan No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Loan No. field.';
                }
                field("Member Name"; Rec."Member Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Member Name field.';
                }
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Member No. field.';
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posted field.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field(Principal; Rec.Principal)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Principal field.';
                }
                field(Reactivation; Rec.Reactivation)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Reactivation field.';
                }
                field("Receipt Amount"; Rec."Receipt Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Receipt Amount field.';
                }
                field("Ref No."; Rec."Ref No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ref No. field.';
                }
                field(Registration; Rec.Registration)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Registration field.';
                }
                field(Shares; Rec.Shares)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shares field.';
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SystemCreatedAt field.';
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SystemCreatedBy field.';
                }
                field(SystemId; Rec.SystemId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SystemId field.';
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SystemModifiedAt field.';
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SystemModifiedBy field.';
                }
            }
        }
    }
}
