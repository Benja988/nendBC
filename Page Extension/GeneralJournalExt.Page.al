pageextension 50006 GeneralJournalExt extends "General Journal"
{
    layout
    {
        addbefore(Amount)
        {
            field("Debit Amount2"; "Debit Amount")
            {
                ApplicationArea = All;
                trigger OnValidate()
                begin
                    if ("Account Type" = "Account Type"::Customer) and ("Member No" <> '') then begin
                        TestField("Transaction Type Code");
                    end;
                end;
            }
            field("Credit Amount2"; "Credit Amount")
            {
                ApplicationArea = All;
                trigger OnValidate()
                begin
                    if ("Account Type" = "Account Type"::Customer) and ("Member No" <> '') then begin
                        TestField("Transaction Type Code");
                    end;
                end;
            }
        }
        modify(Amount)
        {
            trigger OnBeforeValidate()
            begin
                if ("Account Type" = "Account Type"::Customer) and ("Member No" <> '') then begin
                    TestField("Transaction Type Code");
                end;
            end;
        }

        addafter("Document No.")
        {
            field("Member No"; "Member No")
            {
                ApplicationArea = All;
            }
        }
        addafter("Account Type")
        {
            field("Account No. 2"; "Account No. 2")
            {
                ApplicationArea = All;
                trigger OnValidate()
                begin
                    Clear("Posting Group");
                    "Account No." := "Account No. 2";
                    Validate("Account No.");
                end;
            }
        }
        modify("Account No.")
        {
            Visible = false;
        }
        modify("Amount (LCY)")
        {
            Visible = false;
        }

        addafter(Description)
        {
            field("Transaction Type Code"; "Transaction Type Code")
            {
                ApplicationArea = All;
            }
        }
        // addafter(Description)
        // {
        //     field(Status; Status)
        //     {
        //         ApplicationArea = All;
        //         Editable = false;
        //     }
        // }
    }

    actions
    {
        modify(Post)
        {
            Visible = true;
            // trigger OnBeforeAction()
            // var
            //     GenJournalLine: Record "Gen. Journal Line";
            // begin
            //     GenJournalLine.Reset();
            //     GenJournalLine.SetRange("Journal Template Name", "Journal Template Name");
            //     GenJournalLine.SetRange("Journal Batch Name", "Journal Batch Name");
            //     GenJournalLine.SetRange("Line No.", "Line No.");
            //     if GenJournalLine.FindFirst() then
            //         if GenJournalLine.Status <> GenJournalLine.Status::Approved then
            //             Error('Document must be approved before posting.');
            // end;
        }

        modify(PostAndPrint)
        {
            Visible = True;
        }

        addafter(Preview)
        {
            action(ReOpenRecord)
            {
                ApplicationArea = Suite;
                Caption = 'Set Status To Open';
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                ToolTip = 'Set Record Status To Open.';
                Visible = IsReopenVisible;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::New;
                    Rec.Modify();
                    CurrPage.Update(false);
                end;
            }
        }

        addafter("Request Approval")
        {
            action(ApproveAction)
            {
                ApplicationArea = Suite;
                Caption = 'Approve';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                ToolTip = 'Approve the document';
                Visible = IsPendingApprovalActionsVisible;


                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Approved;
                    Rec.Modify();
                    CurrPage.Update(true);
                end;
            }

            action(RejectAction)
            {
                ApplicationArea = Suite;
                Caption = 'Reject';
                Image = Reject;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                ToolTip = 'Reject the document';
                Visible = IsPendingApprovalActionsVisible;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Rejected;
                    Rec.Modify();
                    CurrPage.Update(true);
                end;
            }

            action(DelegateAction)
            {
                ApplicationArea = Suite;
                Caption = 'Delegate';
                Image = Delegate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                ToolTip = 'Delegate the approval to another user';
                Visible = IsPendingApprovalActionsVisible;

                trigger OnAction()
                begin
                end;
            }
        }

        // modify("Request Approval")
        // {
        //     Caption = 'Request Approval';
        // }
    }

    trigger OnAfterGetCurrRecord()
    begin
        UpdatePageVisibility();
    end;

    trigger OnOpenPage()
    begin
        UpdatePageVisibility();
    end;

    local procedure UpdatePageVisibility()
    begin
        IsReopenVisible := (Status = Status::Approved) or (Status = Status::Rejected);

        IsPostingActionsVisible := (Status = Status::Approved);

        IsPendingApprovalActionsVisible := (Status = Status::"Pending Approval");

        IsRequestApprovalVisible := (Status = Status::New);
    end;

    var
        IsReopenVisible: Boolean;
        IsPostingActionsVisible: Boolean;
        IsPendingApprovalActionsVisible: Boolean;
        IsRequestApprovalVisible: Boolean;
}