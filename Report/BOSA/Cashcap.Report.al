report 60711 CashRecovery
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    Caption = 'Cash recovery';


    dataset
    {
        dataitem(Vendor; Vendor)
        {
            DataItemTableView = WHERE("Account Type" = FILTER('05'));
            column(No_; "No.")
            {

            }
            trigger OnPreDataItem()
            begin
                // Message('proceed');
                genJnlLine.Reset();
                genJnlLine.SetRange("Journal Template Name", 'GENERAL');
                genJnlLine.SetRange("Journal Batch Name", 'DEFAULT');
                IF genJnlLine.Find('-') then
                    genJnlLine.DeleteAll();
            end;

            trigger OnAfterGetRecord()
            begin
                //  Message('proceed');
                divAmount := 0;
                CashDestribution.Reset();
                CashDestribution.SetRange(MemberNo, "Member No.");
                if CashDestribution.find('-') then begin
                    divAmount := CashDestribution.NetEarning;








                    cuGlobalMgt.CreateJournal('GENERAL', 'DEFAULT', 'DIVCASHCAPITALIZE', "No.", Today, AccountTypeEnum::Vendor, "No.", 'DIVCAPITALIZE- ' + "No.", divAmount, "Vendor Posting Group",
                                  '', '', GlobalDimension1Code, BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '');




                    cuGlobalMgt.CreateJournal('GENERAL', 'DEFAULT', 'DIVCASHCAPITALIZE', "No.", Today, AccountTypeEnum::"Bank Account", CashDestribution.bankref, 'DIVCAPITALIZE- ' + "No.", -divAmount, '', '', '',
                                     GlobalDimension1Code, BalAccountTypeEnum::"G/L Account", '', AppliesToDocTypeEnum::" ", '');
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
        objvendors.SetFilter("Account Type", '%1', '02');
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
        CashDestribution: Record CashDestribution;
}