page 50266 "MemberList - Prospective"
{
    // version TL2.0

    Caption = 'Members';
    CardPageID = "Member Card";
    PageType = List;
    PromotedActionCategories = 'New,Process,Reports,Related Information,Approval Request,Category 6,Category 7,Category 8';
    // SourceTableView = SORTING("No.") ORDER(Ascending) WHERE(Category = FILTER(Individual), "Sub Category" = filter(" "));
    SourceTableView = SORTING("No.") ORDER(Ascending) WHERE(Status = FILTER(prospective));
    SourceTable = Member;
    UsageCategory = Lists;
    ApplicationArea = All;
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;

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
                field("Full Name"; "Full Name")
                {
                    ApplicationArea = All;
                }
                field("National ID"; "National ID")
                {
                    ApplicationArea = All;
                }
                field(Category; Category)
                {
                    ApplicationArea = All;
                }
                field("Application No."; "Application No.")
                {
                    ApplicationArea = All;
                }
                field("Age Classification"; "Age Classification")
                {
                    ApplicationArea = All;
                }
                field(Gender; Gender)
                {
                    ApplicationArea = All;
                }
                field("Phone No."; "Phone No.")
                {
                    ApplicationArea = All;
                }
                field("Registration Date"; "Registration Date")
                {
                    ApplicationArea = All;
                }
                field("Phone No. 2"; "Phone No. 2")
                {
                    ApplicationArea = All;
                }
                field("E-mail"; "E-mail")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                }
                field("Dormancy Status"; "Dormancy Status")
                {
                    ApplicationArea = All;
                }
                field("Old Member Status"; "Old Member Status")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Mobile Loan Serries"; "Mobile Loan Serries")
                {
                    ApplicationArea = All;
                    Visible = true;
                }
            }
        }
        area(factboxes)
        {
            part(Page; 50041)
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Member Nominees")
            {
                Ellipsis = true;
                Image = Customer;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = IsVisibleIndividual;

                trigger OnAction()
                begin

                    if "Application No." <> '' then begin


                        BeneficiaryType.FILTERGROUP(10);
                        BeneficiaryType.SETRANGE("Application No.", Rec."Application No.");
                        BeneficiaryType.SETRANGE(Type, BeneficiaryType.Type::Nominee);
                        BeneficiaryType.FILTERGROUP(0);
                    end else begin
                        BeneficiaryType.FILTERGROUP(10);
                        BeneficiaryType.SETRANGE("Application No.", Rec."No.");
                        BeneficiaryType.SETRANGE(Type, BeneficiaryType.Type::Nominee);
                        BeneficiaryType.FILTERGROUP(0);
                    end;
                    PAGE.RUN(50005, BeneficiaryType);
                end;
            }
            action(pay)
            {
                Ellipsis = true;
                Image = Customer;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                trigger OnAction()
                begin
                    Codeunit.Run(50009);
                end;

            }
            action("Next of Kin")
            {
                Ellipsis = true;
                Image = Hierarchy;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = IsVisibleIndividual;

                trigger OnAction()
                begin
                    if "Application No." <> '' then begin


                        BeneficiaryType.FILTERGROUP(10);
                        BeneficiaryType.SETRANGE("Application No.", Rec."Application No.");
                        BeneficiaryType.SETRANGE(Type, BeneficiaryType.Type::"Next of Kin");
                        BeneficiaryType.FILTERGROUP(0);
                    end else begin
                        BeneficiaryType.FILTERGROUP(10);
                        BeneficiaryType.SETRANGE("Application No.", Rec."No.");
                        BeneficiaryType.SETRANGE(Type, BeneficiaryType.Type::"Next of Kin");
                        BeneficiaryType.FILTERGROUP(0);
                    end;
                    PAGE.RUN(50006, BeneficiaryType);
                end;
            }
            action(Agencies)
            {
                Image = ContactPerson;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = IsVisibleIndividual;

                trigger OnAction()
                begin
                    Agency.FILTERGROUP(10);
                    Agency.SETRANGE("Member No.", Rec."No.");
                    Agency.FILTERGROUP(0);
                    PAGE.RUN(50052, Agency);
                end;
            }
            action("Monthly Contributions")
            {
                Ellipsis = true;
                Image = ElectronicPayment;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    MemberMonthlyContribution.FILTERGROUP(10);
                    MemberMonthlyContribution.SETRANGE("Application No.", Rec."Application No.");
                    Agency.FILTERGROUP(0);
                    PAGE.RUN(50053, MemberMonthlyContribution);
                end;
            }
            action("Group Members")
            {
                Image = ContactPerson;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = IsVisibleGroup;

                trigger OnAction()
                begin
                    BeneficiaryType.FILTERGROUP(10);
                    BeneficiaryType.SETRANGE("Application No.", Rec."Application No.");
                    BeneficiaryType.SETRANGE(Type, BeneficiaryType.Type::"Group Member");
                    BeneficiaryType.FILTERGROUP(0);
                    PAGE.RUN(50057, BeneficiaryType);
                end;
            }
            action("Group Trustees")
            {
                Image = Trace;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = IsVisibleGroup;

                trigger OnAction()
                begin
                    BeneficiaryType.FILTERGROUP(10);
                    BeneficiaryType.SETRANGE("Application No.", Rec."Application No.");
                    BeneficiaryType.SETRANGE(Type, BeneficiaryType.Type::"Group Trustee");
                    BeneficiaryType.FILTERGROUP(0);
                    PAGE.RUN(50059, BeneficiaryType);
                end;
            }
            action("Company Signatories")
            {
                Image = Company;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = IsVisibleCompany;

                trigger OnAction()
                begin
                    BeneficiaryType.FILTERGROUP(10);
                    BeneficiaryType.SETRANGE("Application No.", Rec."Application No.");
                    BeneficiaryType.SETRANGE(Type, BeneficiaryType.Type::"Company Signatory");
                    BeneficiaryType.FILTERGROUP(0);
                    PAGE.RUN(50056, BeneficiaryType);
                end;
            }
            action("Company Trustees")
            {
                Image = Signature;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = IsVisibleCompany;

                trigger OnAction()
                begin
                    BeneficiaryType.FILTERGROUP(10);
                    BeneficiaryType.SETRANGE("Application No.", Rec."Application No.");
                    BeneficiaryType.SETRANGE(Type, BeneficiaryType.Type::"Company Trustee");
                    BeneficiaryType.FILTERGROUP(0);
                    PAGE.RUN(50058, BeneficiaryType);
                end;
            }
            action("Joint Members")
            {
                Image = Holiday;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = IsVisibleJoint;

                trigger OnAction()
                begin
                    BeneficiaryType.FILTERGROUP(10);
                    BeneficiaryType.SETRANGE("Application No.", Rec."Application No.");
                    BeneficiaryType.SETRANGE(Type, BeneficiaryType.Type::"Joint Member");
                    BeneficiaryType.FILTERGROUP(0);
                    PAGE.RUN(50071, BeneficiaryType);
                end;
            }
            action("Savings/Deposit Accounts")
            {
                Image = MapAccounts;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    Vendor.FILTERGROUP(10);
                    Vendor.SETRANGE("Member No.", Rec."No.");
                    Vendor.FILTERGROUP(0);
                    PAGE.RUN(50033, Vendor);
                end;
            }
            action("Loan Accounts")
            {
                Image = SocialListening;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    //Message('Loan Accounts');
                    LoanAc.FILTERGROUP(10);
                    LoanAc.Reset();
                    LoanAc.SETRANGE("Member No.", Rec."No.");
                    LoanAc.FILTERGROUP(0);
                    PAGE.RUN(50207, LoanAc);
                end;
            }
            group(Reports)
            {

                action(Statement)
                {
                    Image = SocialListening;
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        Vendor.FILTERGROUP(10);
                        Vendor.SETRANGE("Member No.", Rec."No.");
                        Vendor.FILTERGROUP(0);
                        Report.RUN(50082, true, false, Vendor);
                    end;
                }

                action(LoanStatement)
                {
                    Caption = 'Loan Statement';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    begin
                        LoanApplication.FILTERGROUP(10);
                        LoanApplication.SETRANGE("Member No.", Rec."No.");
                        LoanApplication.FILTERGROUP(0);
                        Report.RUN(50081, true, false, LoanApplication);
                    end;
                }
                action("Member Statement-Combined")
                {
                    Caption = 'Member Statement-Combined';
                    Image = BankAccountStatement;
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedIsBig = true;
                    PromotedOnly = true;


                    trigger OnAction()
                    var
                        Member: Record Member;
                    begin
                        Member.FILTERGROUP(10);
                        Member.SETRANGE("No.", Rec."No.");
                        Member.FILTERGROUP(0);
                        Report.RUN(50087, true, false, Member);
                    end;
                }
                action("UpdateStatus")
                {
                    Caption = 'Update Member Accounts';
                    Image = UpdateUnitCost;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    Visible = true;


                    trigger OnAction()
                    var
                        Member: Record Member;
                        Vend: Record Vendor;
                        DVend: Record "Detailed Vendor Ledg. Entry";
                        FosaM: Codeunit "FOSA Management";
                    begin
                        Member.Reset();
                        if Member.FindSet() then begin
                            repeat
                                FosaM.CreateDefaultAccount(Member);
                            until Member.Next = 0;
                        end;
                        Message('Update complete');
                    end;
                }
            }
        }
        area(Processing)
        {

            action(RefreshMemberStatus)
            {
                Caption = 'Refresh Status';
                Image = Refresh;
                ApplicationArea = All;
                trigger OnAction()
                var
                    Fmgt: Codeunit "FOSA Management";
                begin
                    Fmgt.CheckAndUpdateAllMembersStatusOnShareCapitalChange();
                    CurrPage.Update();
                end;
            }

        }
    }

    trigger OnAfterGetCurrRecord()
    var
        Fmngt: Codeunit "FOSA Management";


    begin
        SetVisible;
        SetEditable;

        Fmngt.CheckAndUpdateAllMembersStatusOnShareCapitalChange();

    end;

    trigger OnOpenPage()
    var
        Fmngt: Codeunit "FOSA Management";
    begin
        SetVisible;
        SetEditable;
        /*Member.Reset();
         Member.SetRange(Member."Section Name", '');
         if Member.FindSet() then begin
             repeat
                 ChurchSection := '';

                 ChrchSect.Reset();
                 ChrchSect.SetRange(ChrchSect.Code, Member."Church Section Code");

                 if ChrchSect.FindFirst() then begin
                     // Member."Section Name" := ChrchSect.Name;
                     // Member.Modify();
                 end;
             until Member.Next = 0;
         end;*/
        Fmngt.CheckAndUpdateAllMembersStatusOnShareCapitalChange();
    end;



    var
        BeneficiaryType: Record "Beneficiary Type";
        ChurchSection: text[150];
        ChrchSect: Record "Church Section";
        //ApprovalsMgmt: Codeunit "1535";
        [InDataSet]
        IsVisibleIndividual: Boolean;
        [InDataSet]
        IsVisibleGroup: Boolean;
        [InDataSet]
        IsVisibleCompany: Boolean;
        Member: Record Member;
        IsVisibleApprovalRequest: Boolean;
        Agency: Record "Member Agency";
        MemberMonthlyContribution: Record "Member Contribution";
        IsVisibleJoint: Boolean;
        [InDataSet]
        IsVisiblePastors: Boolean;
        IsVisibleSignature: Boolean;
        [InDataSet]
        IsVisiblePicture: Boolean;
        [InDataSet]
        IsVisibleFrontID: Boolean;
        [InDataSet]
        IsVisibleBackID: Boolean;
        IsVisibleCR: Boolean;
        Vendor: Record "Vendor";
        Customer: Record "Customer";
        LoanApplication: Record "Loan Application";
        LoanAc: Record "Loan Application";

    local procedure SetVisible()
    begin
        IF Category = Category::Individual THEN BEGIN
            IsVisibleGroup := FALSE;
            IsVisibleCompany := FALSE;
            IsVisibleIndividual := TRUE;
            IsVisiblePastors := FALSE;
            IsVisibleJoint := FALSE;
            IsVisiblePicture := TRUE;
            IsVisibleSignature := TRUE;
            IsVisibleBackID := TRUE;
            IsVisibleFrontID := TRUE;
            IsVisibleCR := FALSE;
        END ELSE
            IF Category = Category::Group THEN BEGIN
                IsVisibleIndividual := FALSE;
                IsVisibleCompany := FALSE;
                IsVisiblePastors := FALSE;
                IsVisibleGroup := TRUE;
                IsVisibleJoint := FALSE;
                IsVisiblePicture := TRUE;
                IsVisibleSignature := FALSE;
                IsVisibleFrontID := FALSE;
                IsVisibleBackID := FALSE;
                IsVisibleCR := TRUE;
            END ELSE
                IF Category = Category::Pastors THEN BEGIN
                    IsVisibleIndividual := FALSE;
                    IsVisibleCompany := FALSE;
                    IsVisibleGroup := TRUE;
                    IsVisiblePastors := TRUE;
                    IsVisibleJoint := FALSE;
                    IsVisiblePicture := TRUE;
                    IsVisibleSignature := FALSE;
                    IsVisibleFrontID := FALSE;
                    IsVisibleBackID := FALSE;
                    IsVisibleCR := TRUE;
                END ELSE
                    IF Category = Category::Company THEN BEGIN
                        IsVisibleIndividual := FALSE;
                        IsVisibleGroup := FALSE;
                        IsVisibleCompany := TRUE;
                        IsVisiblePastors := FALSE;
                        IsVisibleJoint := FALSE;
                        IsVisiblePicture := TRUE;
                        IsVisibleSignature := FALSE;
                        IsVisibleFrontID := FALSE;
                        IsVisibleBackID := FALSE;
                        IsVisibleCR := TRUE;
                    END ELSE
                        IF Category = Category::Joint THEN BEGIN
                            IsVisibleGroup := FALSE;
                            IsVisibleCompany := FALSE;
                            IsVisibleIndividual := FALSE;
                            IsVisiblePastors := FALSE;
                            IsVisibleJoint := TRUE;
                            IsVisiblePicture := TRUE;
                            IsVisibleSignature := FALSE;
                            IsVisibleFrontID := FALSE;
                            IsVisibleBackID := FALSE;
                            IsVisibleCR := FALSE;
                        END;
        IF Status = Status::Active THEN
            IsVisibleApprovalRequest := TRUE
        ELSE
            IsVisibleApprovalRequest := FALSE
    end;

    local procedure SetEditable()
    begin
        IF Status = Status::Active THEN
            CurrPage.EDITABLE := TRUE;
        IF Status = Status::Dormant THEN
            CurrPage.EDITABLE := FALSE;
        IF Status = Status::Suspended THEN
            CurrPage.EDITABLE := FALSE;
    end;
}

