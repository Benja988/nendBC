table 50073 "AccountRefinance.Table.al"
{
    Caption = 'AccountRefinance.Table.al';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No"; Integer)
        {
        }
        field(2; "Date"; Date)
        {
        }

        field(4; "Doc_No"; Code[20])
        {

        }
        field(5; "Description"; Text[200])
        {

        }
        field(6; "Bank"; Text[100])
        {

        }
        field(7; "Princ"; Decimal)
        {

        }
        field(8; "Int"; Decimal)
        {

        }
        field(9; "Loan_No"; Code[30])
        {

        }
        field(10; Posted; Boolean)
        {

        }
    }
    keys
    {
        key(PK; "No")
        {
            Clustered = true;
        }
    }
}
