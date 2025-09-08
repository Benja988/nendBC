table 50890 SavingsDestribution
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; MemberNo; Code[25])
        {
            DataClassification = ToBeClassified;

        }
        field(5; MemberName; text[250])
        {
            DataClassification = ToBeClassified;

        }
        field(10; NetEarning; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(15; LoanRef; Code[35])
        {
            DataClassification = ToBeClassified;

        }
    }

    keys
    {
        key(Key1; MemberNo)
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