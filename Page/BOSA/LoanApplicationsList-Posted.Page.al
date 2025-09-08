page 50207 "Loan Applications List-Posted"
{
    // version TL2.0

    Caption = 'Posted Loans';
    CardPageID = "Loan Application Card";
    PageType = List;
    PromotedActionCategories = 'New,Process,Reports,Security,Approval Request,Category 6,Category 7,Category 8';
    SourceTable = "Loan Application";
    SourceTableView = WHERE(Status = FILTER(Approved),
                            Posted = FILTER(true), "Outstanding Balance" = filter(> 0));
    //SourceTableView = WHERE(Posted = filter(true),);
    UsageCategory = History;
    ApplicationArea = All;
    Editable = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    InsertAllowed = false;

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
                field("Member No."; "Member No.")
                {
                    ApplicationArea = All;

                }
                field("Member Name"; "Member Name")
                {
                    ApplicationArea = All;
                    Editable = False;
                }
                field("Phone No"; PhoneNo)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Interest Rate"; "Interest Rate")
                {
                    ApplicationArea = All;
                }
                field("Repayment Period"; "Repayment Period")
                {
                    ApplicationArea = All;
                }
                field("Repayment Method"; "Repayment Method")
                {
                    ApplicationArea = All;
                }
                field("Requested Amount"; "Requested Amount")
                {
                    ApplicationArea = All;
                }
                field("Approved Amount"; "Approved Amount")
                {
                    ApplicationArea = All;
                }
                field("Disbursal Date"; "Disbursal Date")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Date of Completion"; "Date of Completion")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Principal"; "Outstanding Principal")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Interest"; "Outstanding Interest")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Penalty"; "Outstanding Penalty")
                {
                    ApplicationArea = All;
                }
                field(Prepayment; Prepayment)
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
                field("Days In Arrears"; "Days In Arrears")
                {
                    ApplicationArea = All;
                }
                field("Installment In Arrears"; "Installment In Arrears")
                {
                    ApplicationArea = All;
                }
                field(Classification; Classification)
                {
                    ApplicationArea = All;
                }

                field("Last Payment Date"; LastPDate)
                {
                    ApplicationArea = All;
                }

                field("Top-up"; "Top-up")
                {
                    ApplicationArea = All;
                }
                field("Disbursed By"; "Disbursed By")
                {

                }
                field("Economic Sector"; "Economic Sector")
                { }
                field("Economic Sector Category"; "Economic Sector Category")
                { }
                field("Economic Sector Sub-Category"; "Economic Sector Sub-Category")
                { }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(UpdateMobPen)
            {
                Caption = 'Mobile Penalty';
                ApplicationArea = Basic, Suite;
                Image = CoupledUsers;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = false;
                RunObject = codeunit "Charge Penalty Mobile Loans";
            }
            action(ReversePen)
            {
                Caption = 'ReversePen';
                ApplicationArea = Basic, Suite;
                Image = CoupledUsers;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = false;
                trigger OnAction()
                var
                    bosaMgt: Codeunit "BOSA Management";
                begin
                    bosaMgt.ReverseWrongPEnalties();
                    Message('reversal succesful');
                end;
            }
            action(ReverseInt)
            {
                Caption = 'ReverseInt';
                ApplicationArea = Basic, Suite;
                Image = CoupledUsers;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = false;
                trigger OnAction()
                var
                    bosaMgt: Codeunit "BOSA Management";
                begin
                    bosaMgt.ReverseWrongInterest();
                    Message('reversal succesful');
                end;
            }

            action(LoanUpdate1)
            {
                Caption = 'Update Interest';
                ApplicationArea = Basic, Suite;
                Image = CoupledUsers;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = false;
                //RunObject = report "Run Monthly Penalty";
                trigger OnAction()
                var
                    Loans: Record "Loan Application";
                    BOSAManagement: Codeunit "BOSA Management";
                    GlobalManagement: Codeunit "Global Management";
                    LoanApplicationSetup: Record "Loan Application Setup";
                    RunDate: Date;
                    PostingDate: Date;
                    Customer: Record Customer;
                    LoanRepSch: Record "Loan Repayment Schedule";
                    DcustL: Record "Detailed Cust. Ledg. Entry";
                    GlEntry: Record "G/L Entry";
                    Lprod: Record "Loan Product Type";
                    CustPG: Record "Customer Posting Group";
                    CustL: Record "Cust. Ledger Entry";
                    GenJLine: Record "Gen. Journal Line";
                    VendL: Record "Vendor Ledger Entry";
                    DVendL: Record "Detailed Vendor Ledg. Entry";
                    BankL: Record "Bank Account Ledger Entry";
                    i: date;
                begin
                    For i := 20240902D To Today do begin
                        LoanApplicationSetup.Get();
                        LoanApplicationSetup.TestField("Loan Interest Template Name");
                        LoanApplicationSetup.TestField("Loan Interest Batch Name");
                        GlobalManagement.ClearJournal(LoanApplicationSetup."Loan Interest Template Name", LoanApplicationSetup."Loan Interest Batch Name");

                        Loans.Reset();
                        Loans.SetRange(Posted, true);
                        Loans.SetRange("Pause Loan Interest", false);
                        Loans.SetRange("Loan Restructured", false);
                        If Loans.FindSet() then begin
                            repeat
                                If Loans."Date of Completion" >= i then begin
                                    Loans.CalcFields("Outstanding Balance");
                                    If Loans."Outstanding Balance" > 0 then begin
                                        Customer.Get(Loans."No.");
                                        LoanRepSch.Reset();
                                        LoanRepSch.SetRange("Loan No.", Loans."No.");
                                        LoanRepSch.SetRange("Repayment Date", i);
                                        if LoanRepSch.FindFirst() then begin
                                            CustL.Reset();
                                            CustL.SetRange("Customer No.", Customer."No.");
                                            CustL.SetRange("Transaction Type Code", 'INTDUE');
                                            CustL.SetRange("Posting Date", i);
                                            CustL.SetRange(Reversed, False);
                                            If not CustL.FindFirst() then begin
                                               BOSAManagement.CapitalizeInterest(Customer, i, i);
                                              // BOSAManagement.CapitalizeInterestDaily(Customer, i, i);

                                            end;
                                        end;
                                    end;
                                end;
                            until Loans.Next = 0;
                        end;
                        GlobalManagement.PostJournal(LoanApplicationSetup."Loan Interest Template Name", LoanApplicationSetup."Loan Interest Batch Name");
                    end;
                    Message('Interest Update Done!!');
                end;
            }

            action("Loan Guarantors")
            {
                ApplicationArea = Basic, Suite;
                Image = CoupledUsers;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                ToolTip = 'Request approval of the document.';

                trigger OnAction()
                var
                    ApprovalEntry: Record "Approval Entry";
                begin
                    LoanGuarantor.FILTERGROUP(10);
                    LoanGuarantor.SETRANGE("Loan No.", Rec."No.");
                    LoanGuarantor.FILTERGROUP(0);
                    PAGE.RUN(50210, LoanGuarantor);
                end;
            }


            action("Loan Collateral")
            {
                ApplicationArea = Basic, Suite;
                Image = Lock;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                ToolTip = 'Cancel the approval request.';

                trigger OnAction()
                var
                    ApprovalEntry: Record "Approval Entry";
                    WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
                begin
                    LoanCollateral.FILTERGROUP(10);
                    LoanCollateral.SETRANGE("Loan No.", Rec."No.");
                    LoanCollateral.FILTERGROUP(0);
                    PAGE.RUN(50209, LoanCollateral);
                end;
            }
            action("tst sms")
            {
                ApplicationArea = Basic, Suite;
                Image = Lock;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                //  RunObject= codeunit "BOSA Management"

                //ToolTip = 'Cancel the approval request.';
                Visible = false;
                trigger OnAction()
                var
                    GlobalM: Codeunit "Global Management";
                    SourceCodeSetup: Record "Source Code Setup";
                    LoanGuar: Record "Loan Guarantor";
                    SMSText: BigText;
                    Bosa: Codeunit "BOSA Management";
                    objloans: Record "Loan Application";
                    LoanRepayment: Record "Loan Repayment Schedule";
                    NoOfDaysInArrears: Decimal;
                    TotalArrears: Decimal;
                    Member: Record Member;
                    LoanDefaulterSetup: Record "Loan Defaulter Setup";
                    NoOfMonthsInArrears: Decimal;
                begin
                    LoanApp.Reset();
                    LoanApp.SetRange(Posted, true);
                    if LoanApp.FindSet() then begin
                        repeat
                            LoanApp.CalcFields("Outstanding Balance");
                            if LoanApp."Outstanding Balance" > 0 then begin
                                Bosa.SendGuarantorNotifaction(LoanApp);
                            end;
                        until LoanApp.Next = 0;
                    end;
                end;
            }
        }
    }
    trigger OnOpenPage()
    var

    begin
        CurrPage.Editable(false);
    end;

    trigger OnAfterGetRecord()
    var
        GlobalM: Codeunit "Global Management";
        ArrearsAmount: array[4] of Decimal;
        OverpaymentAmount: array[4] of Decimal;
        BosaM: Codeunit "BOSA Management";
        NoofDaysInArrears: Integer;
        NoofInstallmentInArrears: Integer;
        ClassificationCode: Code[100];
        ClassificationDesc: Text;
        ProvisioningPercent: Decimal;
        LRstrc: Record "Loan Restructuring";
    Begin
        LClassCode := '';
        PhoneNo := '';
        LastPDate := 0D;
        ArrearsAmount[1] := 0;
        ArrearsAmount[2] := 0;
        ArrearsAmount[3] := 0;
        ArrearsAmount[4] := 0;
        OverpaymentAmount[1] := 0;
        OverpaymentAmount[2] := 0;
        NoofDaysInArrears := 0;
        NoofInstallmentInArrears := 0;
        ClassificationDesc := '';

        CalcFields("Outstanding Balance");
        if "Outstanding Balance" > 0 then begin
            "Next Due Date" := CalcDate('1M', "Disbursal Date");
            "Date of Completion" := CalcDate("Repayment Period", "Disbursal Date");
            Modify();
            if "Loan Restructured" = true then begin
                "Economic Sector" := '0000';
                "Economic Sector Category" := '0000';
                "Economic Sector Sub-Category" := '0000';
                LRstrc.Reset();
                LRstrc.SetRange("Loan No.", "No.");
                LRstrc.SetRange(Status, LRstrc.Status::Approved);
                if LRstrc.FindLast() then begin
                    "Disbursal Date" := LRstrc."Approved Date";
                    "Next Due Date" := CalcDate('1M', LRstrc."Approved Date");
                    "Date of Completion" := CalcDate(LRstrc."New Repayment Period", LRstrc."Approved Date");
                    Modify();
                    BosaM.CreateRepaymentSchedule("No.", "Approved Amount");
                end;
            end;
            GlobalM.CalculateLoanArrearsAndOverpaymentFactbox("No.", 0D, Today, ArrearsAmount[1], ArrearsAmount[2], ArrearsAmount[3], ArrearsAmount[4], OverpaymentAmount[1], OverpaymentAmount[2]);
            "Principal Arrears" := ArrearsAmount[1];
            "Interest Arrears" := ArrearsAmount[2];
            "Ledger Fee Arrears" := ArrearsAmount[3];
            "Penalty Arrears" := ArrearsAmount[4];
            "Principal Overpayment" := OverpaymentAmount[1];
            "Interest Overpayment" := OverpaymentAmount[2];
            "Total Arrears" := ArrearsAmount[1] + ArrearsAmount[2] + ArrearsAmount[3] + ArrearsAmount[4];
            BosaM.CalculateDaysAndInstallmentsInArrearsDefaulter("No.", (ArrearsAmount[1] + ArrearsAmount[2]), NoofDaysInArrears, NoofInstallmentInArrears, Today);
            BosaM.GetClassificationClassDetails(NoofDaysInArrears, ClassificationCode, ClassificationDesc, ProvisioningPercent);
            "Days In Arrears" := NoofDaysInArrears;
            "Installment In Arrears" := NoofInstallmentInArrears;
            Classification := ClassificationDesc;
            Modify();
        end else begin
            if "Loan Restructured" = true then begin
                "Economic Sector" := '0000';
                "Economic Sector Category" := '0000';
                "Economic Sector Sub-Category" := '0000';
                LRstrc.Reset();
                LRstrc.SetRange("Loan No.", "No.");
                LRstrc.SetRange(Status, LRstrc.Status::Approved);
                if LRstrc.FindLast() then begin
                    "Disbursal Date" := LRstrc."Approved Date";
                    "Next Due Date" := CalcDate('1M', LRstrc."Approved Date");
                    "Date of Completion" := CalcDate(LRstrc."New Repayment Period", LRstrc."Approved Date");
                end;
            end;
            GlobalM.CalculateLoanArrearsAndOverpaymentFactbox("No.", 0D, Today, ArrearsAmount[1], ArrearsAmount[2], ArrearsAmount[3], ArrearsAmount[4], OverpaymentAmount[1], OverpaymentAmount[2]);
            "Principal Arrears" := 0;
            "Interest Arrears" := 0;
            "Ledger Fee Arrears" := 0;
            "Penalty Arrears" := 0;
            "Total Arrears" := 0;
            "Days In Arrears" := 0;
            "Installment In Arrears" := 0;
            Classification := '';
            "Principal Overpayment" := OverpaymentAmount[1];
            "Interest Overpayment" := OverpaymentAmount[2];

            Modify();
        end;

        Dcust.Reset();
        Dcust.SetRange("Customer No.", "No.");
        Dcust.SetFilter("Credit Amount", '>%1', 0);
        if Dcust.FindLast() then begin
            LastPDate := Dcust."Posting Date";
        end;


        //LoanClass.Reset();
        //LoanClass.SetRange("Loan No.", "No.");
        //If LoanClass.FindFirst() then begin
        //LClassCode := LoanClass."Class Description";
        //ArrearsAmount := LoanClass."Total Arrears";
        // LastPDate := LoanClass."Last Payment Date";
        //end;
        if Memb.Get("Member No.") then
            PhoneNo := Memb."Phone No.";
    End;
    /* If LoanApp.get(No.) then
     MemberName :=LoanApp.*/

    var
        LoanGuarantor: Record "Loan Guarantor";
        LoanCollateral: Record "Loan Collateral";
        LoanApp: Record "Loan Application";
        DateForm: DateFormula;
        LoanUpd: Record LoansUpdate;
        LoanProd: Record "Loan Product Type";
        LoanClass: Record "Loan Classification Entry";
        LClassCode: Code[100];
        ArrearsAmount: Decimal;
        LastPDate: Date;
        Dcust: Record "Detailed Cust. Ledg. Entry";
        PhoneNo: Code[50];
        Memb: Record Member;
        MemberName: Text;
        ProgressWindow: Dialog;
        i: Integer;
        TotalLoanAccount: Integer;
        Text000: Label 'Processing Principal Transactions..\';
        Text001: Label 'Posting Date.   #1#############################\';
        Text002: Label 'Document No  #2#############################\';
        Text003: Label 'Loan No.     #3#############################\\';
        Text004: Label 'Processed Transactions  #4#############################\';
        Text005: Label 'Total Transactions  #5#############################\';
        Text006: Label 'Progress          @6@@@@@@@@@@@@@@@@@@@@@@@\';



    //LoanOffset: Record "50106";
}

