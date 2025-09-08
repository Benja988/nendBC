table 59608 "Bulk SMS To Members"
{

    fields
    {
        field(1; No; Code[10])
        {
            Editable = false;
        }
        field(2; "SMS Date"; Date)
        {
        }
        field(3; "SMS Message"; Blob)
        {
        }
        field(22; "Created By"; Code[90])
        {
            Editable = false;
            TableRelation = "User Setup";
        }
        field(23; "SMS Sent"; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; No)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert();
    begin
        if No = '' then
            GlobalSetup.GET;
        No := NoSeriesManagement.GetNextNo(GlobalSetup."Bulk SMS Nos", 0D, true);
        InsertMemb(No);
        // "SMS Date" := TODAY;
        "Created By" := USERID;
    end;

    var
        NoSeriesManagement: Codeunit NoSeriesManagement;
        GlobalSetup: Record "Global Setup";

    local procedure InsertMemb(DocNo: Code[10]);
    var
        Vehicles: Record "Vehicle Register";
        Memb: Record Member;
        BulKSMSLine: Record "Bulk SMS Line";
        LineNo: Integer;
    begin
        LineNo := 1000;

        Memb.RESET;
        Memb.SETFILTER("Phone No.", '<>%1', '');
        Memb.SetFilter(Status, '%1', Memb.Status::Active);
        if Memb.FINDSET then begin
            repeat

                if StrLen(Memb."Phone No.") = 12 then begin
                    BulKSMSLine.INIT;
                    BulKSMSLine."Document No" := DocNo;
                    BulKSMSLine."Line No" := LineNo;
                    BulKSMSLine."Member No" := Memb."No.";
                    BulKSMSLine."Member Name" := Memb."Full Name";
                    BulKSMSLine."Member Phone No" := Memb."Phone No.";
                    BulKSMSLine.INSERT;
                    LineNo += 1000;
                end;
            until Memb.NEXT = 0;
        end
    end;

    procedure SetSMSTemplate(NewSMSTemplate: Text);
    var
        OStream: OutStream;
        Memb: Record Member;
    begin
        CLEAR("SMS Message");
        IF NewSMSTemplate = '' THEN
            EXIT;
        "SMS Message".CREATEOUTSTREAM(OStream);
        OStream.WRITE(NewSMSTemplate);
        MODIFY;
    end;

    procedure GetSMSTemplate(): Text;
    var
        IStream: InStream;
        SMSText: Text;
    begin
        CALCFIELDS("SMS Message");
        IF NOT "SMS Message".HASVALUE THEN
            EXIT;
        "SMS Message".CREATEINSTREAM(IStream);
        IStream.READ(SMSText);
        EXIT(SMSText);
    end;
}

