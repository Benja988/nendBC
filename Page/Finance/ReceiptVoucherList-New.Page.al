page 50624 "Receipt Voucher List-New"
{
    // version TL2.0
    Caption = 'New Receipt Vouchers';
    CardPageID = "Receipt Voucher";
    PageType = List;
    SourceTable = "Receipt Header";
    SourceTableView = WHERE(Status = FILTER(New),
                            Posted = filter(false));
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
                //   field("Prospective Name"; "Prospective Name")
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
                field("Created By"; "Created By")
                {
                    ApplicationArea = All;
                }
                field("Created Date"; "Created Date")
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

