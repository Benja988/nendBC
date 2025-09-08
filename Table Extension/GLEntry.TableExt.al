tableextension 50020 GLEntryExt extends "G/L Entry"
{
    fields
    {
        // Add changes to table fields here
        field(50000; "Transaction Type Code"; Code[20])
        {
            TableRelation = "Transaction Type";
        }
        field(50001; "Principal Transaction"; Boolean)
        {
            Editable = false;
        }
        field(50002; "Member No."; Code[20])
        {
            TableRelation = Member;
        }
        field(50003; "Member Name"; Text[200])
        {
        }
        field(50004; "Loan No. Ref"; Code[20])
        {
            TableRelation = "Loan Application";
        }
        field(50005; "CustL Entry No."; Integer)
        {
        }
        field(50006; "CustL Transaaction Type"; Code[20])
        {
            TableRelation = "Transaction Type";
        }
        field(50007; "Loan Product"; Text[200])
        {
        }
    }

    var
        myInt: Integer;
}