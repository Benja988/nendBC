page 50628 "Receipt Voucher List-Posted"
{
    // version TL2.0
    Caption = 'Posted Receipt Vouchers';
    CardPageID = "Receipt Voucher";
    PageType = List;
    SourceTable = "Receipt Header";
    SourceTableView = WHERE(Posted = filter(true)); //Status = FILTER(Approved),
    Editable = false;
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                }
                field("Member No."; "Member No.")
                {
                    ApplicationArea = All;
                }
                //  field("Prospective No."; "Prospective No.")
                // {
                //     ApplicationArea = All;
                // }
                field("Member Name"; "Member Name")
                {
                    ApplicationArea = All;
                }
                //  field("Member Name"; "Prospective Name")
                // {
                //     ApplicationArea = All;
                // }
                field("Payment Method"; "Payment Method")
                {
                    ApplicationArea = All;
                }
                field("Bank Account No."; "Bank Account No.")
                {
                    ApplicationArea = All;
                }
                field("Bank Account Name"; "Bank Account Name")
                {
                    ApplicationArea = All;
                }
                field("Total Line Amount"; "Total Line Amount")
                {
                    Caption = 'Receipt Amount';
                    ApplicationArea = All;
                }
                field("Created By"; "Created By")
                {
                    ApplicationArea = All;
                }
                field("Created Date"; "Created Date")
                {
                    ApplicationArea = All;
                }
                field("Posted By"; "Posted By")
                {
                    ApplicationArea = All;
                }
                field("Posted Date"; "Posted Date")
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

