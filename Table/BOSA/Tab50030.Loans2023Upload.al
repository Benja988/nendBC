table 50030 Loans2023Upload
{
    Caption = 'Loans2023Upload';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Loan No."; Code[50])
        {
            Caption = 'Loan No.';
        }
        field(2; "Member No."; Code[50])
        {
            Caption = 'Member No.';
        }
        field(3; "Member Name"; Text[300])
        {
            Caption = 'Member Name';
        }
        field(4; "Loan Product Type"; Code[20])
        {
            Caption = 'Loan Product Type';
        }
        field(5; "Application Date"; Date)
        {
            Caption = 'Application Date';
        }
        field(6; "Disbursal Date"; Date)
        {
            Caption = 'Disbursal Date';
        }
        field(7; "Repayment Period"; DateFormula)
        {
            Caption = 'Repayment Period';
        }
        field(8; "Approved Amount"; Decimal)
        {
            Caption = 'Approved Amount';
        }
        field(9; "Processing Fee"; Decimal)
        {
            Caption = 'Processing Fee';
        }
        field(10; "Insurance Fee"; Decimal)
        {
            Caption = 'Insurance Fee';
        }
        field(11; "Crb Fee"; Decimal)
        {
            Caption = 'Crb Fee';
        }
        field(12; "RLoan No. 1"; Code[50])
        {
            Caption = 'RLoan No. 1';
        }
        field(13; "RLoan Amount 1"; Decimal)
        {
            Caption = 'RLoan Amount 1';
        }
        field(14; "RLoan No. 2"; Code[50])
        {
            Caption = 'RLoan No. 2';
        }
        field(15; "RLoan Amount 2"; Decimal)
        {
            Caption = 'RLoan Amount 2';
        }
        field(16; "RLoan No. 3"; Code[50])
        {
            Caption = 'RLoan No. 3';
        }
        field(17; "RLoan Amount 3"; Decimal)
        {
            Caption = 'RLoan Amount 3';
        }
        field(18; Posted; Boolean)
        {

        }
    }
    keys
    {
        key(PK; "Loan No.")
        {
            Clustered = true;
        }
    }
}
