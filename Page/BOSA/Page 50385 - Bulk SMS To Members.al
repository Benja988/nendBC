page 59385 "Bulk SMS To Members"
{
    Editable = true;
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
                    MultiLine = true;
                    trigger OnValidate();
                    begin
                        TestField("SMS Date");
                        SetSMSTemplate(SMSText);
                    end;
                }
                field("Created By"; "Created By")
                {
                }
            }
            part(Control6; "Bulk SMS To Members Lines")
            {
                Editable = PageEditable;
                SubPageLink = "Document No" = FIELD(No);
                SubPageView = WHERE("Member Phone No" = FILTER(<> ''));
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
                    var
                        TotalLinesCount: Integer;
                        TotalUnselectedCount: Integer;
                    begin
                        TestField("SMS Date");
                        IF NOT Rec."SMS Message".HASVALUE THEN
                            Error('Sms text must have a value');

                        TotalLinesCount := 0;
                        TotalUnselectedCount := 0;

                        BulkSMSLine.RESET;
                        BulkSMSLine.SETRANGE(BulkSMSLine."Document No", No);
                        if BulkSMSLine.FINDSET then begin
                            TotalLinesCount := BulkSMSLine.Count;
                        end;

                        BulkSMSLine.RESET;
                        BulkSMSLine.SETRANGE(BulkSMSLine."Document No", No);
                        BulkSMSLine.SETRANGE(BulkSMSLine.Select, false);
                        if BulkSMSLine.FINDSET then begin
                            TotalUnselectedCount := BulkSMSLine.Count;
                        end;

                        IF TotalLinesCount = TotalUnselectedCount then
                            Error('You must select atleast a single member to send SMS');


                        if CONFIRM('Are you sure you want to send SMS notification to the selected members.?') = true then begin
                            BulkSMSLine.RESET;
                            BulkSMSLine.SETRANGE(BulkSMSLine."Document No", No);
                            BulkSMSLine.SETRANGE(BulkSMSLine.Select, true);
                            BulkSMSLine.SETRANGE(BulkSMSLine."Sent To Phone No", false);
                            if BulkSMSLine.FINDSET then begin
                                repeat
                                    SMSEntry2.Reset();
                                    if SMSEntry2.FINDLAST then
                                        EntryNo := SMSEntry2."Entry No."
                                    else
                                        EntryNo := 0;

                                    SMSEntry.INIT;
                                    SMSEntry."Entry No." := EntryNo + 1;
                                    SMSEntry."Phone No." := BulkSMSLine."Member Phone No";
                                    SMSEntry."SMS Text" := Rec."SMS Message";
                                    SMSEntry."Created Date" := Rec."SMS Date";
                                    SMSEntry."Created Time" := TIME;
                                    SMSEntry."Source Code" := 'BULKSMS';
                                    SMSEntry.INSERT;

                                    BulkSMSLine2.RESET;
                                    BulkSMSLine2.SETRANGE(BulkSMSLine2."Member Phone No", BulkSMSLine."Member Phone No");
                                    BulkSMSLine2.SETRANGE(BulkSMSLine2."Document No", BulkSMSLine."Document No");
                                    if BulkSMSLine2.FINDSET then begin
                                        repeat
                                            BulkSMSLine2."Sent To Phone No" := true;
                                            BulkSMSLine2.MODIFY;
                                        until BulkSMSLine2.NEXT = 0;
                                    end;
                                until BulkSMSLine.NEXT = 0;
                            end;
                            Rec."SMS Sent" := true;
                            Rec.MODIFY;

                            BulkSMSLine.RESET;
                            BulkSMSLine.SETRANGE(BulkSMSLine."Document No", No);
                            BulkSMSLine.SETRANGE(BulkSMSLine.Select, false);
                            if BulkSMSLine.FINDSET then begin
                                BulkSMSLine.DELETEALL;
                            end;
                        end;
                    end;
                }
                action("Select All")
                {
                    Image = SelectEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    Visible = SendSmsVisible;

                    trigger OnAction();
                    begin
                        BulkSMSLine.RESET;
                        BulkSMSLine.SETRANGE(BulkSMSLine."Document No", No);
                        if BulkSMSLine.FINDSET then begin
                            repeat
                                BulkSMSLine.Select := true;
                                BulkSMSLine.MODIFY;
                            until BulkSMSLine.NEXT = 0;
                        end;
                    end;
                }
                action("UnSelect All")
                {
                    Image = SelectLineToApply;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    Visible = SendSmsVisible;

                    trigger OnAction();
                    begin
                        BulkSMSLine.RESET;
                        BulkSMSLine.SETRANGE(BulkSMSLine."Document No", No);
                        if BulkSMSLine.FINDSET then begin
                            repeat
                                BulkSMSLine.Select := false;
                                BulkSMSLine.MODIFY;
                            until BulkSMSLine.NEXT = 0;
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
        SendSmsVisible: Boolean;
        PageEditable: Boolean;
        BulkSMSLine2: Record "Bulk SMS Line";
        SMSText: Text;
        SMSEntry: Record "SMS Entry";
        SMSEntry2: Record "SMS Entry";
        EntryNo: Integer;
        BigSMS: BigText;
        Ostream: OutStream;
}

