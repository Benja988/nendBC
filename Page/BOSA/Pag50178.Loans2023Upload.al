page 50178 "Loans 2023 Upload"
{
    ApplicationArea = All;
    Caption = 'Loans 2023 Upload';
    PageType = List;
    SourceTable = Loans2023Upload;
    UsageCategory = Lists;
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Loan No."; Rec."Loan No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Loan No. field.';
                }
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Member No. field.';
                }
                field("Member Name"; Rec."Member Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Member Name field.';
                }
                field("Loan Product Type"; Rec."Loan Product Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Loan Product Type field.';
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Application Date field.';
                }
                field("Disbursal Date"; Rec."Disbursal Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Disbursal Date field.';
                }
                field("Approved Amount"; Rec."Approved Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Approved Amount field.';
                }
                field("Processing Fee"; Rec."Processing Fee")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Processing Fee field.';
                }
                field("Insurance Fee"; Rec."Insurance Fee")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Insurance Fee field.';
                }
                field("Crb Fee"; Rec."Crb Fee")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Crb Fee field.';
                }
                field("RLoan No. 1"; Rec."RLoan No. 1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the RLoan No. 1 field.';
                }
                field("RLoan Amount 1"; Rec."RLoan Amount 1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the RLoan Amount 1 field.';
                }
                field("RLoan No. 2"; Rec."RLoan No. 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the RLoan No. 2 field.';
                }
                field("RLoan Amount 2"; Rec."RLoan Amount 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the RLoan Amount 2 field.';
                }
                field("RLoan No. 3"; Rec."RLoan No. 3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the RLoan No. 3 field.';
                }
                field("RLoan Amount 3"; Rec."RLoan Amount 3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the RLoan Amount 3 field.';
                }
                field(Posted; Posted)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posted field.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(UpdateInt)
            {
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = True;
                ApplicationArea = All;
                trigger OnAction()
                var
                    CustL: Record "Cust. Ledger Entry";
                    DCustL: Record "Detailed Cust. Ledg. Entry";
                    GLEntry: Record "G/L Entry";
                    BankL: Record "Bank Account Ledger Entry";
                    JulyRep: Record "July Member Cont";
                begin
                    CustL.Reset();
                    CustL.SetRange("Document No.", 'INT08/01/23');
                    If CustL.FindSet() then begin
                        CustL.DeleteAll();
                    end;
                    DCustL.Reset();
                    DCustL.SetRange("Document No.", 'INT08/01/23');
                    If DCustL.FindSet() then begin
                        DCustL.DeleteAll();
                    end;
                    GLEntry.Reset();
                    GLEntry.SetRange("Document No.", 'INT08/01/23');
                    if GLEntry.FindSet() then begin
                        GLEntry.DeleteAll();
                    end;
                    FOR i := 20230801D TO 20230802D DO BEGIN
                        Loans.Reset();
                        Loans.SetRange(Posted, true);
                        If Loans.FindSet() then begin
                            repeat
                                Loans.CalcFields("Outstanding Balance");
                                If Loans."Outstanding Balance" > 0 then begin
                                    //------------------------------Charge Interest----------------------------------------
                                    GlobalM.ClearJournal('GENERAL', 'INTDUE');
                                    Cust.Get(Loans."No.");
                                    LoanRepSch.Reset();
                                    LoanRepSch.SetRange("Loan No.", Loans."No.");
                                    LoanRepSch.SetRange("Repayment Date", i);
                                    If LoanRepSch.FindFirst() then begin
                                        CustL.Reset();
                                        CustL.SetRange("Customer No.", Loans."No.");
                                        CustL.SetRange("Posting Date", i);
                                        CustL.SetRange("Transaction Type Code", 'INTDUE');
                                        CustL.SetRange(Reversed, false);
                                        If not CustL.FindFirst() then begin
                                           // BOSAManagement.CapitalizeInterest(Cust, i, i);
                                           BOSAManagement.CapitalizeInterestDaily(Cust, i, i);
                                        end;
                                    end;
                                    GlobalM.PostJournal('GENERAL', 'INTDUE');
                                    //------------------------------END Charge Interest----------------------------------------
                                end;
                            until Loans.Next = 0;
                        end;
                    END;
                    Message('Update Complete');
                end;
            }
            action(July)
            {
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = true;
                ApplicationArea = All;
                trigger OnAction()
                var
                    CustL: Record "Cust. Ledger Entry";
                    DCustL: Record "Detailed Cust. Ledg. Entry";
                    GLEntry: Record "G/L Entry";
                    BankL: Record "Bank Account Ledger Entry";
                    JulyRep: Record "July Member Cont";
                    Memb: Record Member;
                    ReversalEntry: Record "Reversal Entry";
                begin
                    FOR i := 20230701D TO 20230731D DO BEGIN
                        /*Loans.Reset();
                        Loans.SetRange(Posted, true);
                        If Loans.FindSet() then begin
                            repeat
                                Loans.CalcFields("Outstanding Balance");
                                If Loans."Outstanding Balance" > 0 then begin
                                    //------------------------------Charge Interest----------------------------------------
                                    GlobalM.ClearJournal('GENERAL', 'INTDUE');
                                    Cust.Get(Loans."No.");
                                    LoanRepSch.Reset();
                                    LoanRepSch.SetRange("Loan No.", Loans."No.");
                                    LoanRepSch.SetRange("Repayment Date", i);
                                    If LoanRepSch.FindFirst() then begin
                                        CustL.Reset();
                                        CustL.SetRange("Customer No.", Loans."No.");
                                        CustL.SetRange("Posting Date", i);
                                        CustL.SetRange("Transaction Type Code", 'INTDUE');
                                        CustL.SetRange(Reversed, false);
                                        If not CustL.FindFirst() then begin
                                            BOSAManagement.CapitalizeInterest(Cust, i, i);
                                        end;
                                    end;
                                    GlobalM.PostJournal('GENERAL', 'INTDUE');
                                    //------------------------------END Charge Interest----------------------------------------
                                end;
                            until Loans.Next = 0;
                        end;*/

                        JulyRep.Reset();
                        JulyRep.SetRange("Posting Date", i);
                        JulyRep.SetRange(Posted, true);
                        If JulyRep.FindSet() then begin
                            repeat
                                If JulyRep."Member No." <> '0000' then
                                    Memb.Get(JulyRep."Member No.");

                                JulyRep."Ref No." := COPYSTR(JulyRep."Ref No.", 1, 20);
                                JulyRep.Modify();

                                GlobalM.ClearJournal('GENERAL', 'MIGRATION');
                                if JulyRep."Loan No." <> '' then begin
                                    Loans.Get(JulyRep."Loan No.");
                                    LoanProd.Get(Loans."Loan Product Type");
                                    PostingGroup := LoanProd."Interest Due Posting Group";

                                    GlobalM.CreateJournal('GENERAL', 'MIGRATION', JulyRep."Doc No.", JulyRep."Ref No.", i, AccountTypeEnum::Customer, JulyRep."Loan No.",
                                    'Member ' + JulyRep."Member No." + ' -' + JulyRep."Ref No." + ' Interest Paid ' + JulyRep."Loan No.", -JulyRep.Interest, PostingGroup,
                                    'INTPAID', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);

                                    PostingGroup := '';

                                    GlobalM.CreateJournal('GENERAL', 'MIGRATION', JulyRep."Doc No.", JulyRep."Ref No.", i, AccountTypeEnum::Customer, JulyRep."Loan No.",
                                    'Member ' + JulyRep."Member No." + ' -' + JulyRep."Ref No." + ' Principal Paid ' + JulyRep."Loan No.", -JulyRep.Principal, PostingGroup,
                                    'PPAID', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                end;

                                PostingGroup := '';
                                if JulyRep.Reactivation <> 0 then begin
                                    GlobalM.CreateJournal('GENERAL', 'MIGRATION', JulyRep."Doc No.", JulyRep."Ref No.", i, AccountTypeEnum::"G/L Account", 'R002-009',
                                       'Member ' + JulyRep."Member No." + ' -' + JulyRep."Ref No." + ' Reactivation Fee Paid ', -JulyRep.Reactivation, PostingGroup,
                                       '', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                end;
                                if JulyRep.Registration <> 0 then begin
                                    GlobalM.CreateJournal('GENERAL', 'MIGRATION', JulyRep."Doc No.", JulyRep."Ref No.", i, AccountTypeEnum::"G/L Account", 'R002-001',
                                       'Member ' + JulyRep."Member No." + ' -' + JulyRep."Ref No." + ' Registration Fee Paid ', -JulyRep.Registration, PostingGroup,
                                       '', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                end;
                                If JulyRep."Member No." = '0000' then begin
                                    GlobalM.CreateJournal('GENERAL', 'MIGRATION', JulyRep."Doc No.", JulyRep."Ref No.", i, AccountTypeEnum::"G/L Account", 'A006-002',
                                      'Member ' + JulyRep."Member No." + ' -' + JulyRep."Ref No." + ' Unknown Deposit ', -JulyRep.Registration, PostingGroup,
                                      '', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                end;
                                if JulyRep.Deposits <> 0 then begin

                                    GlobalM.CreateJournal('GENERAL', 'MIGRATION', JulyRep."Doc No.", JulyRep."Ref No.", i, AccountTypeEnum::Vendor, FosaM.GetDepositsAcc(Memb),
                                       'Member ' + JulyRep."Member No." + ' -' + JulyRep."Ref No." + ' Deposits Contribution ', -JulyRep.Deposits, PostingGroup,
                                       'CONT', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                end;
                                if JulyRep.Shares <> 0 then begin
                                    GlobalM.CreateJournal('GENERAL', 'MIGRATION', JulyRep."Doc No.", JulyRep."Ref No.", i, AccountTypeEnum::Vendor, FosaM.GetSharesAcc(Memb),
                                       'Member ' + JulyRep."Member No." + ' -' + JulyRep."Ref No." + ' Shares Contribution ', -JulyRep.Shares, PostingGroup,
                                       'CONT', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                end;
                                if JulyRep."Receipt Amount" <> 0 then begin
                                    GlobalM.CreateJournal('GENERAL', 'MIGRATION', JulyRep."Doc No.", JulyRep."Ref No.", i, AccountTypeEnum::"Bank Account", JulyRep."Bank Acc",
                                        'Member ' + JulyRep."Member No." + ' ' + JulyRep."Member Name" + ' -' + JulyRep."Ref No.", /*JulyRep.Shares + JulyRep.Deposits+JulyRep.Reactivation+JulyRep.Registration+JulyRep.Interest+JulyRep.Principal*/JulyRep."Receipt Amount", PostingGroup,
                                        '', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                end;
                                GlobalM.PostJournal('GENERAL', 'MIGRATION');
                                JulyRep.Posted := false;
                                JulyRep.Modify();

                            /*GLEntry.Reset();
                            GLEntry.SetRange("Document No.", JulyRep."Loan No.");
                            GLEntry.SetRange("Posting Date", i);
                            GLEntry.SetRange(Reversed, false);
                            if GLEntry.FindSet() then begin
                                repeat
                                    ReversalEntry.SetHideWarningDialogs();
                                    ReversalEntry.SetHideDialog(true);
                                    ReversalEntry.ReverseTransaction(GLEntry."Transaction No.");
                                until GLEntry.Next() = 0;
                            end;*/
                            until JulyRep.Next = 0;
                        end;
                    END;
                    Message('Update Complete');
                end;
            }
            action(IntCorr)
            {
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = false;
                ApplicationArea = All;
                Caption = 'Interest Correction';
                trigger OnAction()
                var
                    CustL: Record "Cust. Ledger Entry";
                    DCustL: Record "Detailed Cust. Ledg. Entry";
                    GLEntry: Record "G/L Entry";
                    BankL: Record "Bank Account Ledger Entry";
                begin
                    Loans.Reset();
                    Loans.SetRange(Posted, true);
                    If Loans.FindSet() then begin
                        repeat
                            Loans.CalcFields("Outstanding Balance");
                            If Loans."Outstanding Balance" <> 0 then begin
                                //--------------------------------------------------------------------------------
                                CustL.Reset();
                                CustL.SetRange("Customer No.", Loans."No.");
                                CustL.SetRange("Transaction Type Code", 'INTDUE');
                                CustL.SetFilter("Posting Date", '>%1', 20221231D);
                                If CustL.FindSet() then begin
                                    repeat
                                        DCustL.Reset();
                                        DCustL.SetRange("Cust. Ledger Entry No.", CustL."Entry No.");
                                        If DCustL.FindSet() then begin
                                            DCustL.DeleteAll();
                                        end;
                                        GLEntry.Reset();
                                        GLEntry.SetRange("Transaction No.", CustL."Transaction No.");
                                        If GLEntry.FindSet() then begin
                                            GLEntry.DeleteAll();
                                        end;
                                        CustL.Delete();
                                    until CustL.Next = 0;
                                end;
                                //---------------------------------------------------------------------------------- 
                                LoanProd.Get(Loans."Loan Product Type");
                                Loans."Interest Rate" := LoanProd."Interest Rate";
                                Loans."Repayment Method" := LoanProd."Repayment Method";
                                Loans."Repayment Frequency" := LoanProd."Repayment Frequency";
                                Loans.Description := LoanProd.Description;
                                Loans.Modify();
                                BOSAManagement.CreateRepaymentSchedule(Loans."No.", Loans."Approved Amount");
                            end;
                        until Loans.Next = 0;
                    end;
                    FOR i := 20230101D TO 20230630D DO BEGIN
                        Loans.Reset();
                        Loans.SetRange(Posted, true);
                        If Loans.FindSet() then begin
                            repeat
                                Loans.CalcFields("Outstanding Balance");
                                If Loans."Outstanding Balance" <> 0 then begin
                                    //------------------------------Charge Interest----------------------------------------
                                    GlobalM.ClearJournal('GENERAL', 'INTDUE');
                                    Cust.Get(Loans."No.");
                                    LoanRepSch.Reset();
                                    LoanRepSch.SetRange("Loan No.", Loans."No.");
                                    LoanRepSch.SetRange("Repayment Date", i);
                                    If LoanRepSch.FindFirst() then begin
                                        CustL.Reset();
                                        CustL.SetRange("Customer No.", Loans."No.");
                                        CustL.SetRange("Posting Date", i);
                                        CustL.SetRange("Transaction Type Code", 'INTDUE');
                                        CustL.SetRange(Reversed, false);
                                        If not CustL.FindFirst() then begin
                                            BOSAManagement.CapitalizeInterest(Cust, CalcDate('-1D', i), i);
                                          // BOSAManagement.CapitalizeInterestDaily(Cust, CalcDate('-1D', i), i);
                                        end;
                                    end;
                                    GlobalM.PostJournal('GENERAL', 'INTDUE');
                                    //------------------------------END Charge Interest----------------------------------------
                                end;
                            until Loans.Next = 0;
                        end;
                    END;
                    Message('Update Complete');
                end;
            }
            action(Post)
            {
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = false;
                ApplicationArea = All;
                ToolTip = 'Post loans and create new loan account';

                trigger OnAction()
                var
                    CustL: Record "Cust. Ledger Entry";
                    DCustL: Record "Detailed Cust. Ledg. Entry";
                    GLEntry: Record "G/L Entry";
                    BankL: Record "Bank Account Ledger Entry";
                    Text1: Label 'Loan Principal Offset %1 by Member deposits';
                    Text2: Label 'Loan Interest Offset %1 by Member deposits';
                begin
                    FOR i := 20230101D TO 20230630D DO BEGIN
                        Loans2023.Reset();
                        Loans2023.SetRange("Disbursal Date", i);
                        Loans2023.SetRange(Posted, false);
                        If Loans2023.FindSet() then begin
                            repeat
                                GlobalM.ClearJournal('GENERAL', 'LOAN');
                                If Not Loans.Get(Loans2023."Loan No.") then begin
                                    Loans.Init();
                                    Loans."No." := Loans2023."Loan No.";
                                    Loans."Member No." := Loans2023."Member No.";
                                    Loans."Member Name" := Loans2023."Member Name";
                                    Loans."Loan Product Type" := Loans2023."Loan Product Type";
                                    Loans."Requested Amount" := Loans2023."Approved Amount";
                                    Loans."Approved Amount" := Loans2023."Approved Amount";
                                    Loans."Disbursal Date" := Loans2023."Disbursal Date";
                                    Loans."Repayment Period" := Loans2023."Repayment Period";
                                    Loans."Next Due Date" := CalcDate('1M', Loans2023."Disbursal Date");
                                    Loans."Date of Completion" := CalcDate(Loans2023."Repayment Period", Loans2023."Disbursal Date");
                                    Loans.Status := Loans.Status::Approved;
                                    Loans.Posted := true;
                                    LoanProd.Get(Loans2023."Loan Product Type");
                                    Loans."Interest Rate" := LoanProd."Interest Rate";
                                    Loans."Repayment Method" := LoanProd."Repayment Method";
                                    Loans."Repayment Frequency" := LoanProd."Repayment Frequency";
                                    Loans.Description := LoanProd.Description;
                                    Loans.Insert();
                                    Loans2.Get(Loans2023."Loan No.");
                                    BOSAManagement.CreateLoanAccount(Loans2);
                                end;

                                Loans2.Get(Loans2023."Loan No.");
                                //A005-005
                                GlobalM.CreateJournal('GENERAL', 'LOAN', Loans2023."Loan No.", '', Loans2023."Disbursal Date", AccountTypeEnum::Customer,
                                Loans2023."Loan No.", Loans2023."Member Name" + ' -' + Loans2.Description, Loans2023."Approved Amount", '', 'NEWLOAN', '', '',
                                BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                GlobalM.CreateJournal('GENERAL', 'LOAN', Loans2023."Loan No.", '', Loans2023."Disbursal Date", AccountTypeEnum::"G/L Account",
                                'R002-002', Loans2023."Member Name" + ' -' + Loans2.Description + ' -Processing Fee', -Loans2023."Processing Fee", '', '', '', '',
                                BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                GlobalM.CreateJournal('GENERAL', 'LOAN', Loans2023."Loan No.", '', Loans2023."Disbursal Date", AccountTypeEnum::"G/L Account",
                                'R002-004', Loans2023."Member Name" + ' -' + Loans2.Description + ' -Insurance Fee', -Loans2023."Insurance Fee", '', '', '', '',
                                BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                GlobalM.CreateJournal('GENERAL', 'LOAN', Loans2023."Loan No.", '', Loans2023."Disbursal Date", AccountTypeEnum::"G/L Account",
                                'R002-002', Loans2023."Member Name" + ' -' + Loans2.Description + ' -CRB Fee', -Loans2023."Crb Fee", '', '', '', '',
                                BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                If Loans2023."RLoan No. 1" <> '' then begin
                                    GlobalM.CalculateLoanArrearsAndOverpayment(Loans2023."RLoan No. 1", 0D, Loans2023."Disbursal Date", Arrears[1], Arrears[2], Arrears[3], Arrears[4], Arrears[5], Arrears[6]);
                                    PostingGroup := '';
                                    If Arrears[2] > 0 then begin
                                        If Arrears[2] > Loans2023."RLoan Amount 1" then
                                            Arrears[2] := Loans2023."RLoan Amount 1";
                                        PostingGroup := LoanProd."Interest Due Posting Group";
                                        GlobalM.CreateJournal('GENERAL', 'LOAN', Loans2023."Loan No.", '', Loans2023."Disbursal Date", AccountTypeEnum::Customer, Loans2023."RLoan No. 1", Loans2023."Member Name"
                                        + ' -' + Loans2.Description + ' -Refinancing', -Arrears[2], PostingGroup, 'INTPAID', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                    end;
                                    PostingGroup := '';

                                    GlobalM.CreateJournal('GENERAL', 'LOAN', Loans2023."Loan No.", '', Loans2023."Disbursal Date", AccountTypeEnum::Customer, Loans2023."RLoan No. 1", Loans2023."Member Name"
                                        + ' -' + Loans2.Description + ' -Refinancing', -(Loans2023."RLoan Amount 1" - Arrears[2]), PostingGroup, 'PPAID', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                end;
                                If Loans2023."RLoan No. 2" <> '' then begin
                                    GlobalM.CalculateLoanArrearsAndOverpayment(Loans2023."RLoan No. 2", 0D, Loans2023."Disbursal Date", Arrears[1], Arrears[2], Arrears[3], Arrears[4], Arrears[5], Arrears[6]);
                                    PostingGroup := '';
                                    If Arrears[2] > 0 then begin
                                        If Arrears[2] > Loans2023."RLoan Amount 2" then
                                            Arrears[2] := Loans2023."RLoan Amount 2";
                                        PostingGroup := LoanProd."Interest Due Posting Group";
                                        GlobalM.CreateJournal('GENERAL', 'LOAN', Loans2023."Loan No.", '', Loans2023."Disbursal Date", AccountTypeEnum::Customer, Loans2023."RLoan No. 2", Loans2023."Member Name"
                                        + ' -' + Loans2.Description + ' -Refinancing', -Arrears[2], PostingGroup, 'INTPAID', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                    end;
                                    PostingGroup := '';

                                    GlobalM.CreateJournal('GENERAL', 'LOAN', Loans2023."Loan No.", '', Loans2023."Disbursal Date", AccountTypeEnum::Customer, Loans2023."RLoan No. 2", Loans2023."Member Name"
                                        + ' -' + Loans2.Description + ' -Refinancing', -(Loans2023."RLoan Amount 2" - Arrears[2]), PostingGroup, 'PPAID', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                end;
                                GlobalM.CreateJournal('GENERAL', 'LOAN', Loans2023."Loan No.", '', Loans2023."Disbursal Date", AccountTypeEnum::"Bank Account",
                                'A005-005', Loans2023."Member Name" + ' -' + Loans2.Description, -(Loans2023."Approved Amount" - Loans2023."Processing Fee" - Loans2023."Insurance Fee" - Loans2023."Crb Fee"
                                - Loans2023."RLoan Amount 1" - Loans2023."RLoan Amount 2"), '', '', '', '', BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                If GlobalM.PostJournal('GENERAL', 'LOAN') then begin
                                    Loans2023.Posted := true;
                                    Loans2023.Modify();
                                end;
                            until Loans2023.Next = 0;
                        end;
                    END;



                    Loans.Reset();
                    Loans.SetRange(Posted, true);
                    If Loans.FindSet() then begin
                        repeat
                            LoanProd.Get(Loans."Loan Product Type");
                            Loans."Interest Rate" := LoanProd."Interest Rate";
                            Loans."Repayment Method" := LoanProd."Repayment Method";
                            Loans."Repayment Frequency" := LoanProd."Repayment Frequency";
                            Loans.Description := LoanProd.Description;
                            Loans.Modify();
                            BOSAManagement.CreateRepaymentSchedule(Loans."No.", Loans."Approved Amount");
                        until Loans.Next = 0;
                    end;

                    /*
                                        FOR i := 20230101D TO 20230630D DO BEGIN
                                            Loans.Reset();
                                            Loans.SetRange(Posted, true);
                                            If Loans.FindSet() then begin
                                                repeat
                                                    //------------------------------Charge Interest----------------------------------------
                                                    GlobalM.ClearJournal('GENERAL', 'INTDUE');
                                                    Cust.Get(Loans."No.");
                                                    LoanRepSch.Reset();
                                                    LoanRepSch.SetRange("Loan No.", Loans."No.");
                                                    LoanRepSch.SetRange("Repayment Date", i);
                                                    If LoanRepSch.FindFirst() then begin
                                                        CustL.Reset();
                                                        CustL.SetRange("Customer No.", Loans."No.");
                                                        CustL.SetRange("Posting Date", i);
                                                        CustL.SetRange("Transaction Type Code", 'INTDUE');
                                                        CustL.SetRange(Reversed, false);
                                                        If not CustL.FindFirst() then begin
                                                            BOSAManagement.CapitalizeInterest(Cust, i, i);
                                                        end;
                                                    end;
                                                    GlobalM.PostJournal('GENERAL', 'INTDUE');
                                                    //------------------------------END Charge Interest----------------------------------------

                                                    LoanProd.Get(Loans."Loan Product Type");
                                                    LoanRepup.Reset();
                                                    LoanRepup.SetRange("Loan No.", Loans."No.");
                                                    LoanRepup.SetRange("Posting Date", i);
                                                    LoanRepup.SetRange(Posted, false);
                                                    If LoanRepup.FindSet() then begin
                                                        repeat
                                                            GlobalM.ClearJournal('GENERAL', 'MIGRATION');

                                                            If LoanRepup."TransType Code" = 'INTPAID' then
                                                                PostingGroup := LoanProd."Interest Due Posting Group"
                                                            else
                                                                PostingGroup := '';

                                                            GlobalM.CreateJournal('GENERAL', 'MIGRATION', LoanRepup."Doc No.", LoanRepup."Ext Doc No.", LoanRepup."Posting Date", AccountTypeEnum::Customer,
                                                            LoanRepup."Loan No.", LoanRepup.Description, LoanRepup.Amount, PostingGroup, LoanRepup."TransType Code", SourceCode, GlobalDimensionCode,
                                                            BalAccountTypeEnum::"Bank Account", LoanRepup."Bank Ac No.", ApplyToDocType, AppliesToDocNo);

                                                            GlobalM.PostJournal('GENERAL', 'MIGRATION');
                                                            LoanRepup.Posted := true;
                                                            LoanRepup.Modify();
                                                        until LoanRepup.Next = 0;
                                                    end;
                                                until Loans.Next = 0;
                                            end;

                                        END;


                                        GlobalM.ClearJournal('GENERAL', 'MIGRATION');
                                        DivToLoans.Reset();
                                        If DivToLoans.FindSet() then begin
                                            repeat
                                                Loans.Get(DivToLoans."Loan No.");
                                                LoanProd.Get(Loans."Loan Product Type");

                                                GlobalM.CalculateLoanArrearsAndOverpayment(DivToLoans."Loan No.", 0D, 20230630D, Arrears[1], Arrears[2], Arrears[3], Arrears[4], Arrears[5], Arrears[6]);
                                                PostingGroup := '';
                                                If Arrears[2] > 0 then begin
                                                    If Arrears[2] > DivToLoans."Dividend Amount" then
                                                        Arrears[2] := DivToLoans."Dividend Amount";
                                                    PostingGroup := LoanProd."Interest Due Posting Group";
                                                    GlobalM.CreateJournal('GENERAL', 'MIGRATION', 'DIVCAP', DivToLoans."Loan No.", 20230630D, AccountTypeEnum::Customer, DivToLoans."Loan No.",
                                                    'Dividend capitalization to Loan ' + DivToLoans."Loan No." + ' Interest Member No ' + DivToLoans."Member No.", -Arrears[2], PostingGroup,
                                                    'INTPAID', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                                end;
                                                PostingGroup := '';

                                                GlobalM.CreateJournal('GENERAL', 'MIGRATION', 'DIVCAP', DivToLoans."Loan No.", 20230630D, AccountTypeEnum::Customer, DivToLoans."Loan No.",
                                                'Dividend capitalization to Loan ' + DivToLoans."Loan No." + ' Principal Member No ' + DivToLoans."Member No.", -(DivToLoans."Dividend Amount" - Arrears[2]), PostingGroup,
                                                'PPAID', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);

                                                GlobalM.CreateJournal('GENERAL', 'MIGRATION', 'DIVCAP', DivToLoans."Loan No.", 20230630D, AccountTypeEnum::"G/L Account", 'L002-007',
                                                'Dividend capitalization to Loan ' + DivToLoans."Loan No." + ' Member No ' + DivToLoans."Member No.", DivToLoans."Dividend Amount", PostingGroup,
                                                '', SourceCode, GlobalDimensionCode, BalAccountTypeEnum::"G/L Account", '', ApplyToDocType, AppliesToDocNo);
                                            until DivToLoans.Next = 0;
                                        end;
                                        //GlobalM.PostJournal('GENERAL', 'MIGRATION');
                    */
                    Message('Update Complete');
                end;
            }
        }
    }
    Var
        BOSAManagement: Codeunit "BOSA Management";
        i: Date;
        Loans: Record "Loan Application";
        Loans2: Record "Loan Application";
        LoanRepup: Record "Loan Repayments Upload";
        LoanRepSch: Record "Loan Repayment Schedule";
        GlobalM: Codeunit "Global Management";
        JournalTemplateName: Code[20];
        JournalBatchName: Code[20];
        DocumentNo: Code[20];
        ExternalDocNo: Code[20];
        PostingDate: Date;
        Arrears: array[10] of Decimal;
        AccountTypeEnum: Enum "Gen. Journal Account Type";
        AccountNo: Code[20];
        Description: Text[100];
        Amount: Decimal;
        PostingGroup: Code[20];
        TransactionTypeCode: Code[20];
        SourceCode: Code[20];
        GlobalDimensionCode: Code[20];
        BalAccountTypeEnum: Enum "Gen. Journal Account Type";
        BalAccountNo: Code[20];
        ApplyToDocType: Enum "Gen. Journal Document Type";
        AppliesToDocNo: Code[20];
        LoanProd: Record "Loan Product Type";
        DCustL: Record "Detailed Cust. Ledg. Entry";
        CustL: Record "Cust. Ledger Entry";
        Cust: Record Customer;
        Loans2023: Record Loans2023Upload;
        DivToLoans: Record "Dividends To Loans";
        FosaM: Codeunit "FOSA Management";
}
