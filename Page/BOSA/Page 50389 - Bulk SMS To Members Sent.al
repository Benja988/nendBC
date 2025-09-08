page 59389 "Bulk SMS To Members Sent"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "Bulk SMS To Members";

    layout
    {
        area(content)
        {
            group(General)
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
                    Editable = PageEditable;
                    MultiLine = true;
                }
                field("Created By"; "Created By")
                {
                }
            }
            part(Control6; "Bulk SMS To Members Lines")
            {
                Editable = PageEditable;
                SubPageLink = "Document No" = FIELD(No);
                SubPageView = WHERE("Member Phone No" = FILTER(<> ''), Select = CONST(true));
            }
        }
    }

    actions
    {
        area(creation)
        {
            group(ActionGroup9)
            {
                action("Send SMS")
                {
                    Image = SendToMultiple;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    Visible = SendSmsVisible;

                    trigger OnAction();
                    begin
                        if CONFIRM('Are you sure you want to send SMS notification to the selected members.?') = true then begin
                            BulkSMSLine.RESET;
                            BulkSMSLine.SETRANGE(BulkSMSLine."Document No", No);
                            BulkSMSLine.SETRANGE(BulkSMSLine.Select, true);
                            if BulkSMSLine.FINDSET then begin
                                repeat
                                //SendSms.CreateSMSEntry(BulkSMSLine."Member Phone No","SMS Message",'BULKSMS');
                                until BulkSMSLine.NEXT = 0;
                            end;
                            "SMS Sent" := true;
                            MODIFY;
                        end;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord();
    begin
        SMSText := Rec.GetSMSTemplate;
    end;

    trigger OnOpenPage();
    begin
        if "SMS Sent" = true then begin
            SendSmsVisible := false;
            PageEditable := false;
        end
        else begin
            SendSmsVisible := true;
            PageEditable := true;
        end;
    end;

    var
        BulkSMSLine: Record "Bulk SMS Line";
        SendSms: Codeunit "Global Management";
        SendSmsVisible: Boolean;
        PageEditable: Boolean;
        SMSText: Text;
}

