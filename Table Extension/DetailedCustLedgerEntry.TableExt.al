tableextension 50017 DetailedCustLedgerEntryExt extends "Detailed Cust. Ledg. Entry"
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

        field(50002; "GL Transaction Found"; Boolean)
        {
            Editable = false;
        }
    }

    var
        myInt: Integer;
}