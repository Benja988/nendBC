table 50188 DivBuffer
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Month; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(5; Balance; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(10; "Interest Rate"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(15; "Dividend"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(30; "Share Capital"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(25; "Member No"; Code[15])
        {
            DataClassification = ToBeClassified;

        }
        field(20; "Entry No"; Integer)
        {
            DataClassification = ToBeClassified;


        }
    }

    keys
    {
        key(Key1; "Entry No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}