page 50388 "Bulk SMS To Members Sent List"
{
    CardPageID = "Bulk SMS To Members Sent";
    PageType = List;
    SourceTable = "Bulk SMS To Members";
    SourceTableView = WHERE("SMS Sent" = CONST(true));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; No)
                {
                }
                field("SMS Date"; "SMS Date")
                {
                }
                field(SMSText; SMSText)
                {
                    Caption = 'SMS Text';
                    Editable = false;
                }
                field("Created By"; "Created By")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord();
    begin
        SMSText := Rec.GetSMSTemplate;
    end;

    var
        SMSText: Text;
}

