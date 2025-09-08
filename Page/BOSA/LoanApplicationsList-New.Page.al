page 50204 "Loan Application List-New"
{
    // version TL2.0

    Caption = 'New Loan Applications';
    CardPageID = "Loan Application Card";
    PageType = List;
    PromotedActionCategories = 'New,Process,Reports,Security,Approval Request,Category 6,Category 7,Category 8';
    SourceTable = "Loan Application";
    SourceTableView = WHERE(Status = CONST(New));
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                }
                field("Loan Product Type"; "Loan Product Type")
                {
                    Caption = 'Loan Product';
                    ApplicationArea = All;
                }
                field("Repayment Method"; "Repayment Method")
                {
                    ApplicationArea = All;
                }
                field("Member Name"; "Member Name")
                {
                    ApplicationArea = All;
                }
                field("Member No."; "Member No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Appraisal Date"; "Appraisal Date")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Balance"; "Outstanding Balance")
                {
                    ApplicationArea = All;
                }
                field("Total Arrears"; "Total Arrears")
                {
                    ApplicationArea = All;
                }
            }

        }
    }

    actions
    {
        area(Processing)
        {
            action("Preview Schedule")
            {
                Image = CalculateCost;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                PromotedOnly = true;
                ApplicationArea = All;
                ToolTip = 'Preview loan repayment schedule';
                trigger OnAction()
                begin

                    IF not Posted THEN BEGIN
                        TESTFIELD("Requested Amount");
                        BOSAManagement.CreateRepaymentSchedule("No.", "Requested Amount");
                        COMMIT;
                    END else begin
                        BOSAManagement.CreateRepaymentSchedule("No.", "Approved Amount");
                        COMMIT;
                        //if "Loan Restructured" = true then
                        //BOSAManagement.CreateRepaymentScheduleRestructure("No.", "Approved Amount");
                    END;

                    LoanApplication.GET("No.");
                    LoanApplication.SETRECFILTER;
                    REPORT.RUN(REPORT::"Loan Repayment Schedule", TRUE, FALSE, LoanApplication);
                end;
            }
            action("Loan Appraisal Report")
            {
                Image = Voucher;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                PromotedOnly = true;
                ApplicationArea = All;
                //Visible = Status = 0;
                ToolTip = 'Preview loan appraisal report';
                trigger OnAction()
                begin
                    TestField("Repayment Period");
                    TestField("Requested Amount");
                    If "Guarantors Notified" = false then
                        Error('Guarantors have to be notified first before appraisal stage');


                    BOSAManagement.CreateRepaymentSchedule("No.", "Requested Amount");

                    COMMIT;

                    LoanApplication.GET("No.");
                    LoanApplication.SETRECFILTER;
                    REPORT.RUN(REPORT::"Loan Appraisal Report", TRUE, FALSE, LoanApplication);
                end;
            }
        }
    }
    trigger OnOpenPage()
    begin
        SetActionVisible;
        CurrPage.Editable(false);
    end;


    var
        LoanGuarantor: Record "Loan Guarantor";
        LoanCollateral: Record "Loan Collateral";
        //LoanOffset: Record "loan off";
        IsVisibleSendApprovalRequest: Boolean;
        IsVisibleCancelApprovalRequest: Boolean;

        BOSAManagement: Codeunit "BOSA Management";
        LoanApplication: Record "Loan Application";


    local procedure SetActionVisible()
    begin
        /*
        IF ("FOSA Account"="FOSA Account"::"0")THEN BEGIN
            IsVisibleSendApprovalRequest:=TRUE;
            IsVisibleCancelApprovalRequest:=TRUE;
        END ELSE BEGIN
          IsVisibleSendApprovalRequest:=FALSE;
          IsVisibleCancelApprovalRequest:=FALSE;
        END;
        */

    end;
}

