table 50032 "Loan Repayments Upload"
{
    Caption = 'Loan Repayments Upload';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(2; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(3; "Doc No."; Code[150])
        {
            Caption = 'Doc No.';
        }
        field(4; "Loan No."; Code[50])
        {
            Caption = 'Loan No.';
        }
        field(5; Description; Text[300])
        {
            Caption = 'Description';
        }
        field(6; Amount; Decimal)
        {
            Caption = 'Amount';
        }
        field(7; "Bank Ac No."; Code[30])
        {
            Caption = 'Bank Ac No.';
        }
        field(8; "Ext Doc No."; Code[300])
        {
            Caption = 'Ext Doc No.';
        }
        field(9; "TransType Code"; Code[20])
        {
            Caption = 'TransType Code';
        }
        field(10; Posted; Boolean)
        {

        }
    }
    keys
    {
        key(PK; "Line No.")
        {
            Clustered = true;
        }
    }
}
