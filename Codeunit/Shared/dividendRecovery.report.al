report 60999 dividendRecovery
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    Caption = 'Dividend recovery';


    dataset
    {
        dataitem(Member; Member)
        {
            column(No_; "No.")
            {

            }
            trigger OnPreDataItem()
            begin
                genJnlLine.Reset();
                genJnlLine.SetRange("Journal Template Name", 'GENERAL');
                genJnlLine.SetRange("Journal Batch Name", 'LOAN');
                IF genJnlLine.Find('-') then
                    genJnlLine.DeleteAll();
            end;

            trigger OnAfterGetRecord()
            begin

                divAmount := 0;
                objloandistribution.Reset();
                objloandistribution.SetRange(MemberNo, "No.");
                if objloandistribution.find('-') then begin
                    divAmount := objloandistribution.NetEarning;

                    objloan.Reset();
                    objloan.SetFilter("Outstanding Balance", '>%1', 0);
                    objloan.SetFilter(Reversed, '%1', false);
                    objloan.SetFilter(posted, '%1', true);
                    objloan.SetRange("No.", objloandistribution.LoanRef);
                    if objloan.Find('-') then begin
                        cuGlobalMgt.CalculateLoanArrearsAndOverpaymentFactbox(objloan."No.", 0D, TODAY, principleArrears, interestArrears, ledgerFeeArrears, pennaltyArrears,
                                                              principalOverpayment, interestOverPayment);

                        if divAmount > interestArrears then begin
                            interestArrears := interestArrears;
                            remainingAmount := divAmount - interestArrears;
                        end else begin
                            interestArrears := divAmount;
                            remainingAmount := 0;
                        end;



                        cuGlobalMgt.CreateJournal('GENERAL', 'LOAN', 'DIVRECOVERY', objloan."No.", Today, AccountTypeEnum::Customer, objloan."No.", 'Interest Paid- ' + objloan."No.", -interestArrears, LoanProductType."Interest Due Posting Group",
                                      TransactionTypeCodeSetup."Interest Paid", SourceCodeSetup.Loan, GlobalDimension1Code, BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '');

                        //Principal

                        if RemainingAmount > principleArrears then begin
                            principleArrears := principleArrears;
                            remainingAmount -= principleArrears;
                        end else begin
                            principleArrears := remainingAmount;
                            RemainingAmount := 0;
                        end;
                        principleArrears := principleArrears + remainingAmount;
                        cuGlobalMgt.CreateJournal('GENERAL', 'LOAN', 'DIVRECOVERY', objloan."No.", Today, AccountTypeEnum::Customer, objloan."No.", 'Principal Paid- ' + objloan."No.", -principleArrears, '', TransactionTypeCodeSetup."Principal Paid", SourceCodeSetup.Loan,
                                     GlobalDimension1Code, BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '');
                        if (principleArrears = 0) and (interestArrears = 0) then begin
                            cuGlobalMgt.CreateJournal('GENERAL', 'LOAN', 'DIVRECOVERY', objloan."No.", Today, AccountTypeEnum::Customer, objloan."No.", 'Principal Paid- ' + objloan."No.", -divAmount, '', TransactionTypeCodeSetup."Principal Paid", SourceCodeSetup.Loan,
                                   GlobalDimension1Code, BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '');

                            cuGlobalMgt.CreateJournal('GENERAL', 'LOAN', 'DIVRECOVERY', objloan."No.", Today, AccountTypeEnum::Vendor, fnGetVirtualActNo(objloan."Member No."), 'Loan Repayment- ' + objloan."No.", principleArrears + interestArrears, '', '', SourceCodeSetup.Loan,
                                  GlobalDimension1Code, BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '');
                        end;

                        cuGlobalMgt.CreateJournal('GENERAL', 'LOAN', 'DIVRECOVERY', objloan."No.", Today, AccountTypeEnum::Vendor, fnGetVirtualActNo(objloan."Member No."), 'Loan Repayment- ' + objloan."No.", principleArrears + interestArrears, '', '', SourceCodeSetup.Loan,
                                         GlobalDimension1Code, BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '');
                    end;

                end;
            end;



        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field("No."; myInt)
                    {
                        ApplicationArea = All;

                    }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {
                    ApplicationArea = All;

                }
            }
        }
    }

    local procedure fnGetVirtualActNo(No: Code[35]) actNo: code[28]
    Var
        objvendors: Record Vendor;
    begin
        objvendors.SetFilter("Account Type", '%1', '05');
        objvendors.SetRange("Member No.", No);
        if objvendors.find('-') then
            objvendors.CalcFields(Balance);
        actNo := objvendors."No.";
        exit(actNo);


    end;

    var
        myInt: Integer;
        objloan: Record "Loan Application";
        cuGlobalMgt: Codeunit "Global Management";
        principleArrears: Decimal;
        interestArrears: Decimal;
        ledgerFeeArrears: Decimal;
        pennaltyArrears: decimal;
        principalOverpayment: decimal;
        interestOverPayment: Decimal;
        divAmount: Decimal;
        remainingAmount: Decimal;
        CustomerPostingGroup: Record "Customer Posting Group";
        LoanProductType: Record "Loan Product Type";
        AccountTypeEnum: Enum "Gen. Journal Account Type";
        TransactionTypeCodeSetup: Record "Transaction Type Code Setup";
        SourceCodeSetup: Record "Source Code Setup";
        GlobalDimension1Code: Code[20];
        BalAccountTypeEnum: Enum "Gen. Journal Account Type";
        AppliesToDocTypeEnum: Enum "Gen. Journal Document Type";
        TotalPaid: Decimal;
        GlobalSetup: Record "Global Setup";
        Customer: record Customer;
        genJnlLine: Record "Gen. Journal Line";
        objloandistribution: Record LoanDestribution;
}