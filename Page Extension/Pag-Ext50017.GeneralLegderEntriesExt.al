pageextension 50017 "General Legder Entries Ext" extends "General Ledger Entries"
{
    layout
    {
        addafter(Amount)
        {
            field("Transaction Type Code"; "Transaction Type Code")
            {
                ApplicationArea = All;
            }
            field("Principal Transaction"; "Principal Transaction")
            {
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
            field("Loan No. Ref"; "Loan No. Ref")
            {
                ApplicationArea = All;
            }
            field("CustL Entry No."; "CustL Entry No.")
            {
                ApplicationArea = All;
            }
            field("CustL Transaaction Type"; "CustL Transaaction Type")
            {
                ApplicationArea = All;
            }
            field("Loan Product"; "Loan Product")
            {
                ApplicationArea = All;
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        Cust: Record Customer;
        Vend: Record Vendor;
    begin
        if (Rec."Source Type" = Rec."Source Type"::Customer) or (Rec."Source Type" = Rec."Source Type"::Vendor) then begin
            if Rec."Member No." = '' then begin
                if (Rec."Source Type" = Rec."Source Type"::Customer) then begin
                    If Cust.Get("Source No.") then begin
                        Rec."Loan No. Ref" := Cust."No.";
                        Rec."Member No." := Cust."Member No.";
                        Rec."Member Name" := Cust."Member Name";
                    end;
                end;
                if (Rec."Source Type" = Rec."Source Type"::Vendor) then begin
                    If Vend.Get("Source No.") then begin
                        Rec."Member No." := Vend."Member No.";
                        Rec."Member Name" := Vend."Member Name";
                    end;
                end;
                Rec.Modify();
            end;
        end;
    end;
}
