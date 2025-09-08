page 50214 "Loan Product Charges"
{
    // version TL2.0

    Caption = 'Loan Product Charges';
    PageType = List;
    SourceTable = "Loan Product Charge";
    AutoSplitKey = true;
    RefreshOnActivate = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Calculation Mode"; "Calculation Mode")
                {
                    ApplicationArea = All;
                }
                field(Value; Value)
                {
                    ApplicationArea = All;
                }
                field("Account Type"; "Account Type")
                {
                    ApplicationArea = All;
                }
                field("Account No."; "Account No.")
                {
                    ApplicationArea = All;
                }
                field("Pinno Value"; "Pinno Value")
                {
                    ApplicationArea = All;
                }
                field("Pinno Account No"; "Pinno Account No")
                {
                    ApplicationArea = All;
                }
                field("Bal. Account No."; "Bal. Account No.")
                {
                    ApplicationArea = All;
                }


                field("Minimum Amount"; "Minimum Amount")
                {
                    ApplicationArea = All;
                }

                field("Maximum Amount"; "Maximum Amount")
                {
                    ApplicationArea = All;
                }



                field("Loan Amount"; "Loan Amount")
                {
                    ApplicationArea = All;
                }
                field("Value For Amount Above Loan Amount"; "Value For Amount Above Loan Amount")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

