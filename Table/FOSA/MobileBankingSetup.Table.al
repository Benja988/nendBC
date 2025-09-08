table 50174 "Mobile Banking Setup"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Primary Key"; Code[20])
        {
            DataClassification = ToBeClassified;

        }

        field(2; "Mobile Banking Activation Nos."; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(3; "Mobile Banking Appl. Nos."; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(6; "Mobile Banking Template Name"; Code[20])
        {
            TableRelation = "Gen. Journal Template";
        }
        field(7; "Mobile Banking Batch Name"; Code[20])
        {
            TableRelation = "Gen. Journal Batch".Name WHERE("Journal Template Name" = FIELD("Mobile Banking Template Name"));
        }
        field(8; "Paybill Bank"; Code[20])
        {
            TableRelation = "Bank Account";
        }
        field(9; "Loan Repay SMS Template"; Text[2048])
        {
        }
        field(10; "Member Accounts SMS Template"; Text[2048])
        {
        }
        field(11; "Guarantors SMS Template"; Text[2048])
        {
        }
        field(12; "Mobile Loan Float Account"; Code[20])
        {
            TableRelation = "Bank Account";
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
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