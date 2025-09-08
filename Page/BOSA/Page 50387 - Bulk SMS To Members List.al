page 50387 "Bulk SMS To Members List"
{
    CardPageID = "Bulk SMS To Members";
    PageType = List;
    SourceTable = "Bulk SMS To Members";
    SourceTableView = WHERE("SMS Sent" = CONST(false));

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

        SMSText := GetSMSTemplate();
    end;

    var
        SMSText: Text;
}

