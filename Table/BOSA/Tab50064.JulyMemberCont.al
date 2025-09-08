table 50064 "July Member Cont"
{
    Caption = 'July Member Cont';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Member No."; Code[10])
        {
            Caption = 'Member No.';
        }
        field(3; "Member Name"; Text[300])
        {
            Caption = 'Member Name';
        }
        field(4; "Bank Acc"; Code[30])
        {
            Caption = 'Bank Acc';
        }
        field(5; "Doc No."; Code[30])
        {
            Caption = 'Doc No.';
        }
        field(6; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(7; "Ref No."; Code[50])
        {
            Caption = 'Ref No.';
        }
        field(8; "Receipt Amount"; Decimal)
        {
            Caption = 'Receipt Amount';
        }
        field(9; Principal; Decimal)
        {
            Caption = 'Principal';
        }
        field(10; Interest; Decimal)
        {
            Caption = 'Interest';
        }
        field(11; "Loan No."; Code[20])
        {
            Caption = 'Loan No.';
        }
        field(12; Reactivation; Decimal)
        {
            Caption = 'Reactivation';
        }
        field(13; Registration; Decimal)
        {
            Caption = 'Registration';
        }
        field(14; Shares; Decimal)
        {
            Caption = 'Shares';
        }
        field(15; Deposits; Decimal)
        {
            Caption = 'Deposits';
        }
        field(16; Posted; Boolean)
        {
            Caption = 'Posted';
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
