page 50108 "Mobile Banking Setup"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Mobile Banking Setup";

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Mobile Banking Appl. Nos."; "Mobile Banking Appl. Nos.")
                {
                    ApplicationArea = All;
                }
                field("Mobile Banking Activation Nos."; "Mobile Banking Activation Nos.")
                {
                    ApplicationArea = All;
                }
                field("Loan Repay SMS Template"; "Loan Repay SMS Template")
                {
                    MultiLine = true;
                    ApplicationArea = All;
                }
                field("Member Accounts SMS Template"; "Member Accounts SMS Template")
                {
                    MultiLine = true;
                    ApplicationArea = All;
                }
                field("Guarantors SMS Template"; "Guarantors SMS Template")
                {
                    MultiLine = true;
                    ApplicationArea = All;
                }
            }
            group(Posting)
            {
                field("Mobile Banking Template Name"; "Mobile Banking Template Name")
                {
                    ApplicationArea = All;
                }
                field("Mobile Banking Batch Name"; "Mobile Banking Batch Name")
                {
                    ApplicationArea = All;
                }
                field("Paybill Bank"; "Paybill Bank")
                {
                    ApplicationArea = All;
                }
                field("Mobile Loan Float Account"; "Mobile Loan Float Account")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            /* action(ActionName)
            {
                ApplicationArea = All;

                trigger OnAction()
                begin

                end;
            } */
        }
    }

    var
        myInt: Integer;
}