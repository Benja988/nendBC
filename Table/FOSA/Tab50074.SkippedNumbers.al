table 50074 "Skipped Member Numbers"
{

    fields
    {
        field(1; "Member No."; Code[10])
        {
            Caption = 'Member No.';
            TableRelation = Member."No.";

            NotBlank = true;
        }
        field(2; "Available"; Boolean)
        {
            Caption = 'Available';
            InitValue = true;
        }
        // field(3; "Date Added"; Date)
        // {
        //     Caption = 'Date Added';
        // }
        // field(4; "Added By"; Code[50])
        // {
        //     Caption = 'Added By';
        //  }
    }

    keys
    {
        key(PK; "Member No.")
        {
            Clustered = true;
        }
        key(Available; Available)
        {
        }
    }
}
