table 50207 otpBuffer
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; userIdentity; code[30])
        {
            DataClassification = ToBeClassified;

        }
        field(5; OTP; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(10; smsSent; Boolean)
        {
            DataClassification = ToBeClassified;

        }
        field(15; entryNo; Integer)
        {
            DataClassification = ToBeClassified;

        }
    }

    keys
    {
        key(Key1; userIdentity, entryNo)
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