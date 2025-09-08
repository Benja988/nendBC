page 50625 "Receipt Voucher"
{
    // version TL2.0

    SourceTable = "Receipt Header";
    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Account Type"; "Account Type")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Member Type"; "Member Type")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        "Member No." := '';
                        "Member Name" := '';
                        "Prospective No." := '';
                        "Prospective Name" := '';
                        "Payee Name" := '';
                        CurrPage.UPDATE(TRUE);
                    end;
                }
                group(bank)
                {
                    Caption = '';
                    Visible = "Account Type" = "Account Type"::"Bank Account";
                    field("Bank Account No."; "Bank Account No.")
                    {
                        ApplicationArea = All;
                    }
                    field("Bank Account Name"; "Bank Account Name")
                    {
                        ApplicationArea = All;
                    }
                }
                group(GlAcc)
                {
                    Caption = '';
                    Visible = "Account Type" = "Account Type"::"G/L Account";
                    field("GL Account No"; "GL Account No")
                    {
                        ApplicationArea = All;
                    }
                    field("GL Account Name"; "GL Account Name")
                    {
                        ApplicationArea = All;
                    }
                }
                field("Transaction Type"; "Transaction Type")
                {
                    ApplicationArea = All;
                }

                group(SingleMember)
                {
                    Caption = '';
                    Visible = "Transaction Type" = 0;
                    field("Member No."; "Member No.")
                    {
                        ApplicationArea = All;
                        TableRelation = IF ("Member Type" = CONST(Member)) Member
                        ELSE IF ("Member Type" = CONST(ProspectiveMember)) ProspectiveMember."No." WHERE(Status = CONST(Active));
                        trigger OnValidate()
                        begin
                            CurrPage.Update(true);
                        end;


                        // }
                        // field("Prospective No."; "Prospective No.")
                        // {
                        //     ApplicationArea = All;
                    }
                    field("Member Name"; "Member Name")
                    {
                        ApplicationArea = All;
                    }
                    // field("Prospective Name"; "Prospective Name")
                    // {
                    //     ApplicationArea = All;
                    // }
                }
                field("Payee Name"; "Payee Name")
                {
                    ApplicationArea = All;
                    Caption = 'Received From';
                }

                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Payment Method"; "Payment Method")
                {
                    ApplicationArea = All;
                }


                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                }
                field("External Document No."; "External Document No.")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field(Amount; Amount)
                {
                    ApplicationArea = All;
                    Caption = 'Amount to Receive';

                    trigger OnValidate()
                    var
                        RecHeader: Record "Receipt Header";
                        RecLine: Record "Receipt Line";
                        TLineAmount: Decimal;
                    begin
                        Clear(Variance);
                        CurrPage.Update();


                        RecLine.Reset();
                        RecLine.SetRange("Document No.", Rec."No.");
                        if RecLine.FindSet() then begin
                            RecLine.CalcSums(RecLine."Line Amount");
                            TLineAmount := RecLine."Line Amount";
                        end;

                        Rec.Variance := Rec.Amount - TLineAmount;
                        Rec.Modify();

                        CurrPage.Update();
                    end;
                }
                field("Loan No."; "Loan No.")
                {
                    ApplicationArea = All;
                }

                field("Total Line Amount"; "Total Line Amount")
                {
                    ApplicationArea = All;
                }
                field(Variance; Variance)
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Created By"; "Created By")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Additional;
                }
                field("Created Date"; "Created Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Additional;
                }
                field("Created Time"; "Created Time")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Additional;
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Posted; Posted)
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field(Reversed; Reversed)
                {
                    ApplicationArea = All;
                    Importance = Additional;

                }
                field(BackDate; BackDate)
                {
                    ApplicationArea = All;
                }
            }
            part("Receipt Voucher Subform"; "Receipt Voucher Subform")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
                UpdatePropagation = Both;
            }

        }
    }

    actions
    {
        area(Reporting)
        {
            action(Print)
            {
                Image = Print;
                Visible = Posted = true;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ApplicationArea = Basic, Suite;
                trigger OnAction();
                begin
                    Rec.SETRANGE("No.", "No.");
                    REPORT.RUN(50440, TRUE, TRUE, Rec);
                end;
            }
        }
        area(processing)
        {
            action(SendApprovalRequest)
            {
                ApplicationArea = Suite;
                Caption = 'Send A&pproval Request';
                Image = SendApprovalRequest;
                Enabled = NOT NewApprovalEntriesExist AND CanRequestApprovalForFlow;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                ToolTip = 'Send an approval request.';
                Visible = IsVisibleSendApprovalRequest;
                trigger OnAction()
                var
                    ApprovalEntry: Record "Approval Entry";
                    ApprovalsMgmt: Codeunit "Approvals Mgmt Ext";
                begin
                    ValidateFields();

                    IsEnabled := ApprovalsMgmt.IsReceiptVoucherApprovalWorkflowEnabled(Rec);
                    //Message('Workflow Enabled: %1', IsEnabled);
                    //Message('Action triggered. Status: %1, Approval Possible: %2', Status, ApprovalsMgmt.CheckReceiptVoucherApprovalPossible(Rec));
                    /*IF ApprovalsMgmt.CheckReceiptVoucherApprovalPossible(Rec) THEN begin
                        ApprovalsMgmt.OnSendReceiptVoucherForApproval(Rec);
                        Message('Done');
                        CurrPage.CLOSE;
                    end;*/
                    // IF ApprovalsMgmt.CheckReceiptVoucherApprovalPossible(Rec) THEN begin
                    // Message('True');
                    ApprovalsMgmt.OnSendReceiptVoucherForApproval(Rec);
                    CurrPage.CLOSE;
                    //end;
                end;
            }
            action(CancelApprovalRequest)
            {
                ApplicationArea = Suite;
                Caption = 'Cancel Approval Re&quest';
                Image = CancelApprovalRequest;
                Enabled = CanCancelApprovalForRecord OR CanCancelApprovalForFlow;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                ToolTip = 'Cancel the approval request.';
                Visible = IsVisibleCancelApprovalRequest;

                trigger OnAction()
                var
                    ApprovalEntry: Record "Approval Entry";
                    ApprovalsMgmt: Codeunit "Approvals Mgmt Ext";
                begin
                    ApprovalsMgmt.OnCancelReceiptVoucherApprovalRequest(Rec);
                end;
            }
            action(Post)
            {
                Image = PostApplication;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                Visible = IsVisiblePost;
                ApplicationArea = Basic, Suite;
                trigger OnAction();
                begin
                    if Confirm(PostReceiptVoucherConfirmMsg, true, "No.") then begin
                        CashManagement.PostReceiptVoucher(Rec);
                        CurrPage.Close();
                    end else
                        exit;
                end;
            }
            action(Approve1)
            {
                ApplicationArea = Suite;
                Caption = 'Approve';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Scope = Repeater;
                ToolTip = 'Approve the requested changes.';
                Visible = IsVisibleApproveAction;

                trigger OnAction()
                var
                    ApprovalEntry: Record "Approval Entry";
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    ApprovalEntry.Reset();
                    ApprovalEntry.SETRANGE("Document No.", Rec."No.");
                    ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
                    IF ApprovalEntry.FINDFIRST THEN begin
                        ApprovalsMgmt.ApproveApprovalRequests(ApprovalEntry);
                        Message('Cannot Approve Receipt No: %1');
                        CurrPage.CLOSE;
                    end;
                end;

            }
            action(Reject)
            {
                ApplicationArea = Suite;
                Caption = 'Reject';
                Image = Reject;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Scope = Repeater;
                ToolTip = 'Reject the approval request.';
                Visible = IsVisibleRejectAction;

                trigger OnAction()
                var
                    ApprovalEntry: Record "Approval Entry";
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin

                    ApprovalEntry.Reset();
                    ApprovalEntry.SETRANGE("Document No.", Rec."No.");
                    ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
                    IF ApprovalEntry.FINDFIRST THEN begin
                        ApprovalsMgmt.RejectApprovalRequests(ApprovalEntry);
                        CurrPage.CLOSE;
                    end
                end;
            }
            action(Reverse)
            {
                Image = ReverseRegister;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                Visible = Posted = true;
                ApplicationArea = Basic, Suite;
                trigger OnAction();
                var
                    UserSetup: Record "User Setup";
                begin
                    UserSetup.Get(UserId);
                    If UserSetup."Allow Reverse Receipts" = true then begin
                        if Confirm(ReverseReceiptVoucherConfirmMsg, true, "No.") then begin
                            CashManagement.ReverseReceiptVoucher(Rec);
                            CurrPage.Close();
                        end else
                            exit;
                    end else begin
                        Error('You dont have permission to reverse this receipt. Contact Admin!!');
                    end;
                end;
            }
            group(Approval)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    ApplicationArea = All;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    ToolTip = 'Approve the requested changes.';
                    Visible = false;

                    trigger OnAction();
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(RECORDID);
                    end;
                }
                /*   action(Reject)
                   {
                       ApplicationArea = All;
                       Caption = 'Reject';
                       Image = Reject;
                       Promoted = true;
                       PromotedCategory = Category4;
                       PromotedIsBig = true;
                       ToolTip = 'Reject the approval request.';
                       Visible = NewApprovalEntriesExistForCurrUser;

                       trigger OnAction();
                       begin
                           ApprovalsMgmt.RejectRecordApprovalRequest(RECORDID);
                       end;
                   }
                   action(Delegate)
                   {
                       ApplicationArea = All;
                       Caption = 'Delegate';
                       Image = Delegate;
                       Promoted = true;
                       PromotedCategory = Category4;
                       ToolTip = 'Delegate the approval to a substitute approver.';
                       Visible = NewApprovalEntriesExistForCurrUser;

                       trigger OnAction();
                       begin
                           ApprovalsMgmt.DelegateRecordApprovalRequest(RECORDID);
                       end;
                   }  
                   */
                action(Comment)
                {
                    ApplicationArea = All;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category4;
                    ToolTip = 'View or add comments for the record.';
                    Visible = NewApprovalEntriesExistForCurrUser;

                    trigger OnAction();
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord();
    begin
        PageVisibility();
        //NewApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasNewApprovalEntriesForCurrentUser(RECORDID);
        //  NewApprovalEntriesExist := ApprovalsMgmt.HasNewApprovalEntries(RECORDID);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(RECORDID);
        WorkflowWebhookMgt.GetCanRequestAndCanCancel(RECORDID, CanRequestApprovalForFlow, CanCancelApprovalForFlow);
        IF Status <> Status::New THEN BEGIN
            CanRequestApprovalForFlow := FALSE;
        END;
        IF Status = Status::New THEN BEGIN
            ModifyFields := TRUE;
        END;
    end;

    trigger OnModifyRecord(): Boolean;
    begin
        IF Status <> Status::New THEN BEGIN
            IF CanRequestApprovalForFlow = TRUE THEN BEGIN
                CanRequestApprovalForFlow := FALSE;
            END;
            CurrPage.EDITABLE(FALSE);
        END;
    end;

    trigger OnNewRecord(BelowxRec: Boolean);
    begin
        "Account Type" := "Account Type"::"Bank Account";
        if "Account Type" = "Account Type"::"Bank Account" then begin
            IsBankVisible := true;
            IsGlVisible := false;
        end;
    end;

    trigger OnOpenPage();
    begin
        PageVisibility();
        // PageEditable();
        CanRequestApprovalForFlow := TRUE;
        CanCancelApprovalForFlow := TRUE;
        IF Status <> Status::New THEN BEGIN
            CanRequestApprovalForFlow := FALSE;
            CurrPage.EDITABLE(FALSE);
        END;
        if Status = Status::"Pending Approval" then begin
            IsVisibleApproveAction := true;
            IsVisibleRejectAction := true;
            IsVisibleDelegateAction := true;
        end;
        IF Posted = FALSE THEN BEGIN
            IsVisiblePost := FALSE;
            IsVisibleCancelApprovalRequest := TRUE;
            IsVisibleSendApprovalRequest := TRUE;
            IsVisiblePrint := false;
            CurrPage.EDITABLE(TRUE);
        END ELSE BEGIN
            CurrPage.EDITABLE(FALSE);
        END;
    end;

    local procedure ValidateFields()
    var
        ReceiptLine: Record "Receipt Line";
    begin
        TestField("Account Type");
        TestField("Posting Date");
        TestField("External Document No.");
        TestField(Description);
        TestField(Amount);

        if "Transaction Type" = "Transaction Type"::"Single Member" then
            TestField("Member No.");
        //  if "Transaction Type" = "Transaction Type"::"Single Member" then
        //     TestField("Prospective No.");

        /* ReceiptLine.Reset();
         ReceiptLine.SetRange("Document No.", "No.");
         if ReceiptLine.FindSet() then begin
             repeat
                 ReceiptLine.TestField("Account No.");
             // ReceiptLine.TestField("Line Amount");
             until ReceiptLine.Next = 0;
         end else begin
             Error('Please add at least one receipt line before sending for approval');
         end;
         */
    end;

    var
        CashManagement: Codeunit "Cash Management";
        IsVisibleSendApprovalRequest: Boolean;
        IsVisibleCancelApprovalRequest: Boolean;
        IsReopenVisible: Boolean;
        IsVisibleDelegateAction: Boolean;
        IsVisiblePost: Boolean;
        IsVisiblePrint: Boolean;
        IsBankVisible: Boolean;
        IsGlVisible: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CanCancelApprovalForRecord: Boolean;
        CanRequestApprovalForFlow: Boolean;
        NewApprovalEntriesExist: Boolean;
        CanCancelApprovalForFlow: Boolean;
        NewApprovalEntriesExistForCurrUser: Boolean;
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
        ModifyFields: Boolean;
        IsEnabled: Boolean;
        IsVisibleApproveAction: Boolean;
        IsVisibleRejectAction: Boolean;
        PostReceiptVoucherConfirmMsg: Label 'Do you want to post receipt voucher %1?';
        ReverseReceiptVoucherConfirmMsg: Label 'Do you want to post reverse receipt voucher %1?';

    local procedure PageVisibility()
    begin
        IF Status = Status::New THEN BEGIN
            IsVisibleCancelApprovalRequest := TRUE;
            IsVisibleSendApprovalRequest := TRUE;
            IsVisiblePost := FALSE;
        END ELSE BEGIN
            IsReopenVisible := true;
            IsVisibleCancelApprovalRequest := FALSE;
            IsVisibleSendApprovalRequest := FALSE;
        END;
        IF Status = Status::"Pending Approval" THEN BEGIN
            IsVisibleApproveAction := TRUE;
            IsVisibleRejectAction := TRUE;
            IsVisibleDelegateAction := TRUE;
        END ELSE BEGIN
            IsVisibleApproveAction := FALSE;
            IsVisibleRejectAction := FALSE;
            IsVisibleDelegateAction := FALSE;
        END;
        IF Status = Status::Approved THEN BEGIN
            IsVisiblePost := TRUE;
        END;
        IF Posted THEN
            IsVisiblePost := FALSE;
    end;

    local procedure PageEditable()
    begin
        IF Status = Status::New THEN
            CurrPage.EDITABLE := TRUE
        ELSE
            CurrPage.EDITABLE := FALSE;
    end;

}

