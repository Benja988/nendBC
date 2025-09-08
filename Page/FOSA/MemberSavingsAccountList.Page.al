page 50033 "Member S/Dep. Account List"
{
    // version TL2.0

    Caption = 'Member Saving/Deposit Accounts';
    CardPageID = "Member S/Dep. Account Card";
    PageType = List;
    SourceTable = Vendor;
    SourceTableView = WHERE("Vendor Type" = FILTER(Fosa));
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Account Type"; "Account Type")
                {
                    ApplicationArea = All;
                }
                field("No."; "No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Name; Name)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Member No."; "Member No.")
                {
                    ApplicationArea = All;
                }
                field("Member Name"; "Member Name")
                {
                    ApplicationArea = All;
                }
                field("Phone No."; "Phone No.")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Vendor Posting Group"; "Vendor Posting Group")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Balance (LCY)"; "Balance (LCY)")
                {
                    Visible = false;
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Balance; Balance)
                {
                    ApplicationArea = All;
                }
                field("Net Change"; "Net Change")
                {
                    ApplicationArea = All;
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            group(Reports)
            {

                action(Statement)
                {
                    Image = SocialListening;
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        Vendor.FILTERGROUP(10);
                        Vendor.SETRANGE("Member No.", Rec."Member No.");
                        Vendor.SetRange("No.", Rec."No.");
                        Vendor.FILTERGROUP(0);
                        Report.RUN(50082, true, false, Vendor);
                    end;
                }



            }

        }
        area(navigation)
        {

            action(SharesUpdate)
            {
                Caption = 'Deposits Capital Update';
                Visible = false;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    Vendor: Record Vendor;
                    VendL: Record "Vendor Ledger Entry";
                    DVendL: Record "Detailed Vendor Ledg. Entry";
                    GLEntry: Record "G/L Entry";
                begin
                    Vendor.Reset();
                    Vendor.SetRange("Account Type", '02');
                    If Vendor.FindSet() then begin
                        repeat
                            VendL.Reset();
                            VendL.SetRange("Vendor No.", Vendor."No.");
                            If VendL.FindFirst() then begin
                                DVendL.Reset();
                                DVendL.SetRange("Vendor Ledger Entry No.", VendL."Entry No.");
                                if DVendL.FindFirst() then begin
                                    DVendL.Delete();
                                end;
                                GLEntry.Reset();
                                GLEntry.SetRange("Transaction No.", VendL."Transaction No.");
                                if GLEntry.FindSet() then begin
                                    GLEntry.DeleteAll();
                                end;
                                VendL.Delete();
                            end;
                        until Vendor.Next = 0;
                    end;
                    Message('Update Complete');
                end;
            }
        }
    }
    var
        Vendor: Record "Vendor";
        Customer: Record "Customer";

}

