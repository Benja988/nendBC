table 50066 "Loan Disbursemnt Entry"
{
    Caption = 'Loan Disbursemnt Entry';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Loan No."; Code[20])
        {
        }
        field(2; "Line No."; Integer)
        {
        }
        field(3; "Bank No."; Code[20])
        {
            TableRelation = "Bank Account";

            trigger OnValidate()
            Var
                Bank: Record "Bank Account";
            begin
                If Bank.Get("Bank No.") then
                    "Bank Name" := Bank.Name;
            end;
        }
        field(4; "Bank Name"; Text[50])
        {
            Editable = false;
        }
        field(5; "Amount to Disburse"; Decimal)
        {
        }
        field(6; "External Document No."; Code[50])
        {
        }
        field(7; Posted; Boolean)
        {
        }
        field(8; "Posting Date"; Date)
        { }
    }
    keys
    {
        key(PK; "Loan No.", "Line No.")
        {
        }
    }
    trigger OnInsert()
    begin
        If Rec."Line No." = 0 then begin
            LoanDEntry.Reset();
            LoanDEntry.SETCURRENTKEY("Line No.");
            LoanDEntry.ASCENDING();
            If LoanDEntry.FindLast() then begin
                Rec."Line No." := LoanDEntry."Line No." + 1;
            end else
                Rec."Line No." := 1;
        end;
    end;

    var
        LoanDEntry: Record "Loan Disbursemnt Entry";
}
