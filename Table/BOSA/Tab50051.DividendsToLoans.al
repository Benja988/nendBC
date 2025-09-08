table 50051 "Dividends To Loans"
{
    Caption = 'Dividends To Loans';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Loan No."; Code[20])
        {
            Caption = 'Loan No.';
        }
        field(3; "Member No."; Code[20])
        {
            Caption = 'Member No.';
        }
        field(4; "Member Name"; Text[300])
        {
            Caption = 'Member Name';
        }
        field(5; "Dividend Amount"; Decimal)
        {
            Caption = 'Dividend Amount';
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
