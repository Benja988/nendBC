report 50009 "Daily Cash Analysis"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    Caption = 'Cash Analysis Report';
    RDLCLayout = 'Report/FOSA/DailyCashAnalysis.rdl';
    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = where(Number = filter(1));
            column(CompPicture; CompInfo.Picture)
            {

            }
            column(CompName; CompInfo.Name)
            {

            }
            column(AmountIn_1; AmountIn[1])
            {


            }
            column(AmountIn_2; AmountIn[2])
            {


            }
            column(AmountIn_3; AmountIn[3])
            {


            }
            column(AmountIn_4; AmountIn[4])
            {


            }
            column(AmountIn_5; AmountIn[5])
            {


            }
            column(AmountIn_6; AmountIn[6])
            {


            }
            column(AmountIn_7; AmountIn[7])
            {


            }
            column(AmountIn_8; AmountIn[8])
            {


            }
            column(AmountIn_9; AmountIn[9])
            {


            }
            column(AmountIn_10; AmountIn[10])
            {


            }
            column(AmountIn_11; AmountIn[11])
            {


            }
            column(AmountIn_12; AmountIn[12])
            {


            }
            column(AmountIn_13; AmountIn[13])
            {


            }
            column(AmountIn_14; AmountIn[14])
            {


            }
            column(AmountIn_15; AmountIn[15])
            {


            }
            column(AmountIn_16; AmountIn[16])
            {


            }
            column(AmountIn_17; AmountIn[17])
            {


            }
            column(AmountIn_18; AmountIn[18])
            {


            }
            column(AmountIn_19; AmountIn[19])
            {


            }
            column(AmountIn_20; AmountIn[20])
            {


            }
            column(AmountIn_21; AmountIn[21])
            {


            }
            column(AmountIn_22; AmountIn[22])
            {


            }
            column(AmountIn_23; AmountIn[23])
            {


            }
            column(AmountIn_24; AmountIn[24])
            {


            }
            column(AmountIn_25; AmountIn[25])
            {


            }
            column(AmountIn_26; AmountIn[26])
            {


            }
            column(AmountIn_27; AmountIn[27])
            {


            }
            column(AmountIn_28; AmountIn[28])
            {


            }















            column(AmountOut_1; AmountOut[1])
            {


            }
            column(AmountOut_2; AmountOut[2])
            {


            }
            column(AmountOut_3; AmountOut[3])
            {


            }
            column(AmountOut_4; AmountOut[4])
            {


            }
            column(AmountOut_5; AmountOut[5])
            {


            }
            column(AmountOut_6; AmountOut[6])
            {


            }
            column(AmountOut_7; AmountOut[7])
            {


            }
            column(AmountOut_8; AmountOut[8])
            {


            }
            column(AmountOut_9; AmountOut[9])
            {


            }
            column(AmountOut_10; AmountOut[10])
            {


            }
            column(AmountOut_11; AmountOut[11])
            {


            }
            column(AmountOut_12; AmountOut[12])
            {


            }
            column(AmountOut_13; AmountOut[13])
            {


            }
            column(AmountOut_14; AmountOut[14])
            {


            }
            column(AmountOut_15; AmountOut[15])
            {


            }
            column(AmountOut_16; AmountOut[16])
            {


            }
            column(AmountOut_17; AmountOut[18])
            {


            }
            column(AmountOut_18; AmountOut[18])
            {


            }
            column(AmountOut_19; AmountOut[19])
            {


            }
            column(AmountOut_20; AmountOut[20])
            {


            }
            column(AmountOut_21; AmountOut[21])
            {


            }
            column(AmountOut_22; AmountOut[22])
            {


            }
            column(AmountOut_23; AmountOut[23])
            {


            }
            column(AmountOut_24; AmountOut[24])
            {


            }
            column(AmountOut_25; AmountOut[25])
            {


            }
            column(AmountOut_26; AmountOut[26])
            {


            }
            column(AmountOut_27; AmountOut[27])
            {


            }
            column(AmountOut_28; AmountOut[28])
            {


            }
            column(AmountOut_29; AmountOut[29])
            {


            }
            column(AmountOut_30; AmountOut[30])
            {


            }
            column(AmountOut_31; AmountOut[31])
            {


            }
            column(AmountOut_32; AmountOut[32])
            {


            }
            column(AmountOut_33; AmountOut[33])
            {


            }
            column(AmountOut_34; AmountOut[34])
            {


            }
            column(AmountOut_35; AmountOut[35])
            {


            }
            column(AmountOut_36; AmountOut[36])
            {


            }
            column(AmountOut_37; AmountOut[37])
            {


            }
            column(AmountOut_38; AmountOut[38])
            {


            }
            column(AmountOut_39; AmountOut[39])
            {


            }
            column(AmountOut_40; AmountOut[40])
            {


            }
            column(AmountOut_41; AmountOut[41])
            {


            }
            column(AmountOut_42; AmountOut[42])
            {


            }
            column(AmountOut_43; AmountOut[43])
            {


            }
            column(AmountOut_44; AmountOut[44])
            {


            }
            column(AmountOut_45; AmountOut[45])
            {


            }
            column(AmountOut_46; AmountOut[46])
            {


            }
            column(AmountOut_47; AmountOut[47])
            {


            }
            column(AmountOut_48; AmountOut[48])
            {


            }
            column(AmountOut_49; AmountOut[49])
            {


            }
            column(AmountOut_50; AmountOut[50])
            {


            }
            column(AmountOut_51; AmountOut[51])
            {


            }
            column(AmountOut_52; AmountOut[52])
            {


            }
            column(AmountOut_53; AmountOut[53])
            {


            }
            column(AmountOut_54; AmountOut[54])
            {


            }
            column(AmountOut_55; AmountOut[55])
            {


            }
            column(AmountOut_56; AmountOut[56])
            {


            }
            Column(Total_In; Total_In)
            {

            }
            Column(Total_Out; Total_Out)
            {

            }








            column(CalculationDate; CalculationDate)
            {


            }


            column(DayofWeek; DayofWeek)
            {


            }


            trigger OnAfterGetRecord()
            var
                myInt: Integer;
            begin
                CalculateCashAnalysis();
                DayofWeek := FORMAT(CalculationDate, 0, '<Weekday Text>');

                Total_In := AmountIn[1] + AmountIn[2] + AmountIn[3] + AmountIn[4] + AmountIn[5] + AmountIn[6] + AmountIn[7] + AmountIn[8] + AmountIn[9] + AmountIn[10] + AmountIn[11] + AmountIn[12] + AmountIn[13] + AmountIn[14] + AmountIn[15] + AmountIn[16] + AmountIn[17] + AmountIn[18] + AmountIn[19] + AmountIn[20] + AmountIn[21] + AmountIn[22] + AmountIn[23] + AmountIn[24] + AmountIn[25];
                Total_Out := AmountOut[1] + AmountOut[2] + AmountOut[3] + AmountOut[4] + AmountOut[5] + AmountOut[6] + AmountOut[7] + AmountOut[8] + AmountOut[9] + AmountOut[10] + AmountOut[11] + AmountOut[12] + AmountOut[13] + AmountOut[14] + AmountOut[15] + AmountOut[16] + AmountOut[17] + AmountOut[18] + AmountOut[19] + AmountOut[20] + AmountOut[21] + AmountOut[22] + AmountOut[23] + AmountOut[24] + AmountOut[25] + AmountOut[26] + AmountOut[27] + AmountOut[28] + AmountOut[29] + AmountOut[30] + AmountOut[31] + AmountOut[32] + AmountOut[33] + AmountOut[34] + AmountOut[35] + AmountOut[36] + AmountOut[37] + AmountOut[38] + AmountOut[39] + AmountOut[40] + AmountOut[41] + AmountOut[42] + AmountOut[43] + AmountOut[44] + AmountOut[45] + AmountOut[46] + AmountOut[47] + AmountOut[48] + AmountOut[49] + AmountOut[50] + AmountOut[51] + AmountOut[52] + AmountOut[53] + AmountOut[54] + AmountOut[55];

            end;
        }

    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Calculation)
                {
                    field(CalculationDate; CalculationDate)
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
                action(ActionName)
                {
                    ApplicationArea = All;

                }
            }
        }
    }
    trigger OnPreReport()
    var

    begin
        CompInfo.get();
        CompInfo.CalcFields(Picture);
    end;

    local procedure CalculateCashAnalysis()
    var
        DRAmount: Decimal;
        CRAmount: Decimal;
        TotalLoan: Decimal;
        TotalPrincipalPaid: Decimal;
        TotalInterestPaid: Decimal;
    begin
        //EQUITY
        CalculateBLE('A005-001', CalculationDate, CalculationDate, DRAmount, CRAmount);
        AmountIn[1] := DRAmount;
        AmountOut[1] := CRAmount;
        //COOP
        CalculateBLE('A005-002', CalculationDate, CalculationDate, DRAmount, CRAmount);
        AmountIn[2] := DRAmount;
        AmountOut[2] := CRAmount;
        //BOA
        CalculateBLE('A005-003', CalculationDate, CalculationDate, DRAmount, CRAmount);
        AmountIn[3] := DRAmount;
        AmountOut[3] := CRAmount;
        //Paybill
        CalculateBLE('A005-004', CalculationDate, CalculationDate, DRAmount, CRAmount);
        AmountIn[4] := DRAmount;
        AmountOut[4] := CRAmount;

        LoanApplication.Reset();
        LoanApplication.SetRange(Posted, true);
        IF LoanApplication.FindSet() then begin
            repeat
                CalculateCLE(LoanApplication."No.", TotalLoan, TotalPrincipalPaid, TotalInterestPaid);
                AmountIn[5] += TotalPrincipalPaid;
                AmountIn[6] += TotalInterestPaid;
                AmountOut[5] += TotalLoan;
            UNTIL LoanApplication.Next() = 0;
        END;

        AccountType.Reset();
        AccountType.SetRange(Type, AccountType.Type::"Member Deposit");
        If AccountType.FindFirst() then begin
            Vendor.Reset();
            Vendor.SetRange("Account Type", AccountType.Code);
            Vendor.SetRange("Vendor Type", Vendor."Vendor Type"::FOSA);
            if Vendor.FindSet() then begin
                repeat
                    CalculateVLE(Vendor."No.", DRAmount, CRAmount);
                    AmountIn[7] += CRAmount;
                until Vendor.Next() = 0;
            end;
        end;

        AccountType.Reset();
        AccountType.SetRange(Type, AccountType.Type::"Share Capital");
        If AccountType.FindFirst() then begin
            Vendor.Reset();
            Vendor.SetRange("Account Type", AccountType.Code);
            Vendor.SetRange("Vendor Type", Vendor."Vendor Type"::FOSA);
            if Vendor.FindSet() then begin
                repeat
                    CalculateVLE(Vendor."No.", DRAmount, CRAmount);
                    AmountIn[8] += CRAmount;
                until Vendor.Next() = 0;
            end;
        end;
        //CRB Fee
        CalculateGLE('R002-003', DRAmount, CRAmount);
        AmountIn[9] := CRAmount;
        //Loan Processing Fee
        CalculateGLE('R002-002', DRAmount, CRAmount);
        AmountIn[10] := CRAmount;
        //Loan Interest
        CalculateGLE('R001-001', DRAmount, CRAmount);
        AmountIn[11] := CRAmount;
        //NORMAL LOAN-1 INTEREST	
        CalculateGLE('R001-002', DRAmount, CRAmount);
        AmountIn[12] := CRAmount;
        //SCHOOL FEES LOAN INTEREST		
        CalculateGLE('R001-003', DRAmount, CRAmount);
        AmountIn[13] := CRAmount;
        //Emergency Loan Interest		
        CalculateGLE('R001-004', DRAmount, CRAmount);
        AmountIn[14] := CRAmount;
        //Mobile Loan Interest	
        CalculateGLE('R001-005', DRAmount, CRAmount);
        AmountIn[15] := CRAmount;
        //Special Loan Interest
        CalculateGLE('R001-006', DRAmount, CRAmount);
        AmountIn[16] := CRAmount;
        //HOLIDAY LOAN INTEREST	
        CalculateGLE('R001-007', DRAmount, CRAmount);
        AmountIn[17] := CRAmount;
        //REGISTRATION FEE	
        CalculateGLE('R002-001', DRAmount, CRAmount);
        AmountIn[18] := CRAmount;
        //Insurance Fee
        CalculateGLE('R002-004', DRAmount, CRAmount);
        AmountIn[19] := CRAmount;
        //CIC Collection
        CalculateGLE('R002-005', DRAmount, CRAmount);
        AmountIn[20] := CRAmount;
        //Debt Collection Fee
        CalculateGLE('R002-006', DRAmount, CRAmount);
        AmountIn[21] := CRAmount;
        //CIC Commission
        CalculateGLE('R002-007', DRAmount, CRAmount);
        AmountIn[22] := CRAmount;
        //RE-Activiation FEE
        CalculateGLE('R002-009', DRAmount, CRAmount);
        AmountIn[23] := CRAmount;

        /* Expenses Cash Out */
        //A.G.M EXPENSE PAID
        CalculateGLE('E001-001', DRAmount, CRAmount);
        AmountOut[6] := DRAmount;
        //Committee Sitting Allowance
        CalculateGLE('E001-002', DRAmount, CRAmount);
        AmountOut[7] := DRAmount;
        //Committee Airtime
        CalculateGLE('E001-003', DRAmount, CRAmount);
        AmountOut[8] := DRAmount;
        //HONORARIA PAID	
        CalculateGLE('E001-004', DRAmount, CRAmount);
        AmountOut[9] := DRAmount;
        //Committee Walfare
        CalculateGLE('E001-005', DRAmount, CRAmount);
        AmountOut[10] := DRAmount;
        //Committee Travelling Allowance
        CalculateGLE('E001-006', DRAmount, CRAmount);
        AmountOut[11] := DRAmount;
        //Gross Salary
        CalculateGLE('E001-007', DRAmount, CRAmount);
        AmountOut[12] := DRAmount;
        //NSSF EXPENSE
        CalculateGLE('E002-001', DRAmount, CRAmount);
        AmountOut[13] := DRAmount;
        //Staff Christmas Gift
        CalculateGLE('E002-002', DRAmount, CRAmount);
        AmountOut[14] := DRAmount;
        //Wages And Overtime
        CalculateGLE('E002-003', DRAmount, CRAmount);
        AmountOut[15] := DRAmount;
        //Staff Education and Seminar
        CalculateGLE('E002-004', DRAmount, CRAmount);
        AmountOut[16] := DRAmount;
        //Staff allowance and Token
        CalculateGLE('E002-005', DRAmount, CRAmount);
        AmountOut[17] := DRAmount;
        //Staff Allowance and Travelling
        CalculateGLE('E002-006', DRAmount, CRAmount);
        AmountOut[18] := DRAmount;
        //Staff Walfare
        CalculateGLE('E002-007', DRAmount, CRAmount);
        AmountOut[19] := DRAmount;
        //Housing Levy
        CalculateGLE('E002-008', DRAmount, CRAmount);
        AmountOut[20] := DRAmount;
        //Printing And Stationary
        CalculateGLE('E003-001', DRAmount, CRAmount);
        AmountOut[21] := DRAmount;
        //Office Airtime/Bulk SMS
        CalculateGLE('E003-002', DRAmount, CRAmount);
        AmountOut[22] := DRAmount;
        //MArketing Expense
        CalculateGLE('E003-003', DRAmount, CRAmount);
        AmountOut[23] := DRAmount;
        //General Office Expense
        CalculateGLE('E003-004', DRAmount, CRAmount);
        AmountOut[24] := DRAmount;
        //Internet Charges
        CalculateGLE('E003-005', DRAmount, CRAmount);
        AmountOut[25] := DRAmount;
        //General Repairs And Maintenance
        CalculateGLE('E003-006', DRAmount, CRAmount);
        AmountOut[26] := DRAmount;
        //Comp Hardware Maintenance and Accessories 
        CalculateGLE('E003-007', DRAmount, CRAmount);
        AmountOut[27] := DRAmount;
        //Software Maintenance
        CalculateGLE('E003-008', DRAmount, CRAmount);
        AmountOut[28] := DRAmount;
        //Donations
        CalculateGLE('E003-009', DRAmount, CRAmount);
        AmountOut[29] := DRAmount;
        //Office Rent
        CalculateGLE('E003-010', DRAmount, CRAmount);
        AmountOut[30] := DRAmount;
        //Bad Debt Written Off
        CalculateGLE('E003-011', DRAmount, CRAmount);
        AmountOut[31] := DRAmount;
        //CRB Expense 
        CalculateGLE('E003-012', DRAmount, CRAmount);
        AmountOut[32] := DRAmount;
        //Hospitality Expense
        CalculateGLE('E003-013', DRAmount, CRAmount);
        AmountOut[33] := DRAmount;
        //Loan Insurance Expense
        CalculateGLE('E003-014', DRAmount, CRAmount);
        AmountOut[34] := DRAmount;
        //Transport Cost
        CalculateGLE('E003-015', DRAmount, CRAmount);
        AmountOut[35] := DRAmount;
        //Debt Collection Expense
        CalculateGLE('E003-016', DRAmount, CRAmount);
        AmountOut[36] := DRAmount;
        //Ushirika Day
        CalculateGLE('E003-017', DRAmount, CRAmount);
        AmountOut[37] := DRAmount;
        //Other Expense
        CalculateGLE('E003-018', DRAmount, CRAmount);
        AmountOut[38] := DRAmount;
        //Supervision
        CalculateGLE('E003-019', DRAmount, CRAmount);
        AmountOut[39] := DRAmount;
        //Members Education And Seminars 
        CalculateGLE('E003-020', DRAmount, CRAmount);
        AmountOut[40] := DRAmount;
        //Advertisiment Expense
        CalculateGLE('E003-021', DRAmount, CRAmount);
        AmountOut[41] := DRAmount;
        //CIC Claims
        CalculateGLE('E003-022', DRAmount, CRAmount);
        AmountOut[42] := DRAmount;
        //Depreciation
        CalculateGLE('E003-023', DRAmount, CRAmount);
        AmountOut[43] := DRAmount;
        //Loan Impairement Provison
        CalculateGLE('E004-001', DRAmount, CRAmount);
        AmountOut[44] := DRAmount;
        //Licences
        CalculateGLE('E004-002', DRAmount, CRAmount);
        AmountOut[45] := DRAmount;
        //Other Legal Charges 
        CalculateGLE('E004-003', DRAmount, CRAmount);
        AmountOut[46] := DRAmount;
        //WithholdingTax
        CalculateGLE('E004-004', DRAmount, CRAmount);
        AmountOut[47] := DRAmount;
        //Tax Expense
        CalculateGLE('E004-005', DRAmount, CRAmount);
        AmountOut[48] := DRAmount;
        //Proffessional Fee Consultancy
        CalculateGLE('E005-001', DRAmount, CRAmount);
        AmountOut[49] := DRAmount;
        //Internal Audit and System Review 
        CalculateGLE('E005-002', DRAmount, CRAmount);
        AmountOut[50] := DRAmount;
        //External Audit Fee
        CalculateGLE('E005-003', DRAmount, CRAmount);
        AmountOut[51] := DRAmount;
        //Special Audit Fee
        CalculateGLE('E005-004', DRAmount, CRAmount);
        AmountOut[52] := DRAmount;
        //Special Audit And Supervision
        CalculateGLE('E005-005', DRAmount, CRAmount);
        AmountOut[53] := DRAmount;
        //





        /*Vendor.Reset();
        Vendor.SetRange("Account Type", 'Income');
        if Vendor.FindSet() then begin
            repeat
                CalculateVLE(Vendor."No.", DRAmount, CRAmount);
                AmountIn[2] += CRAmount;
            until Vendor.Next() = 0;
        end;



        CalculateGLE('NORMAL LOAN', DRAmount, CRAmount);
        AmountIn[3] := CRAmount;
        CalculateGLE('NORMAL LOAN-1', DRAmount, CRAmount);
        AmountIn[4] := CRAmount;
        CalculateCLE('', TotalLoan, TotalPrincipalPaid, TotalInterestPaid);
        AmountIn[5] := abs(TotalPrincipalPaid);
        AmountIn[6] := abs(TotalInterestPaid);
        CalculateBLE('COOP', CalculationDate, CalculationDate, DRAmount, CRAmount);
        AmountIn[7] := DRAmount;
        CalculateGLE('EMERGENCY LOAN', DRAmount, CRAmount);
        AmountIn[8] := CRAmount;
        CalculateGLE('REGISTRATION FEE', DRAmount, CRAmount);
        AmountIn[9] := CRAmount;
        CalculateGLE('PROCESSING FEES', DRAmount, CRAmount);
        AmountIn[10] := CRAmount;

        Vendor.Reset();
        Vendor.SetRange("Account Type", '001');
        if Vendor.FindSet() then begin
            repeat
                CalculateVLE(Vendor."No.", DRAmount, CRAmount);
                AmountIn[11] += CRAmount;
            until Vendor.Next() = 0;
        end;


        Vendor.Reset();
        Vendor.SetRange("Account Type", 'A.G.M EXPENSE PAID	');
        if Vendor.FindSet() then begin
            repeat
                CalculateVLE(Vendor."No.", DRAmount, CRAmount);
                AmountIn[12] := CRAmount;
            until Vendor.Next() = 0;
        end;


        CalculateGLE('CRB FEE', DRAmount, CRAmount);
        AmountIn[13] := CRAmount;

        CalculateGLE('INSURANCE FEE', DRAmount, CRAmount);
        AmountIn[14] := CRAmount;

        //CASH OUT
        LoanApplication.Reset();
        LoanApplication.SetRange(Posted, true);
        LoanApplication.SetRange("Disbursal Date", CalculationDate);
        LoanApplication.SetRange("Mode of Disbursement", LoanApplication."Mode of Disbursement"::"Bank Account");
        LoanApplication.SetRange("Disbursal Account No.", 'CASH');
        IF LoanApplication.FindSet() then begin
            repeat
                CalculateCLE(LoanApplication."No.", TotalLoan, TotalPrincipalPaid, TotalInterestPaid);
                AmountOut[1] += TotalLoan;
            UNTIL LoanApplication.Next() = 0;
        END;

        CalculateBLE('INTEREST EQUITY BANK', CalculationDate, CalculationDate, DRAmount, CRAmount);
        AmountOut[2] := CRAmount;
        CalculateGLE('146', DRAmount, CRAmount);
        AmountOut[3] := DRAmount;
        CalculateGLE('141', DRAmount, CRAmount);
        AmountOut[4] := DRAmount;
        CalculateGLE('140', DRAmount, CRAmount);
        AmountOut[5] := DRAmount;
        CalculateGLE('135', DRAmount, CRAmount);
        AmountOut[6] := DRAmount;


        Vendor.Reset();
        Vendor.SetRange("Account Type", '001');
        if Vendor.FindSet() then begin
            repeat
                CalculateVLE(Vendor."No.", DRAmount, CRAmount);
                AmountOut[8] += DRAmount;
            until Vendor.Next() = 0;
        end;
        */
    end;

    local procedure
    CalculateVLE(AccountNo: Code[20]; var TotalDRAmount: Decimal; var TotalCRAmount: Decimal)
    var

    begin
        TotalDRAmount := 0;
        TotalCRAmount := 0;

        VendorLedgerEntry.Reset();
        VendorLedgerEntry.SetRange("Vendor No.", AccountNo);
        VendorLedgerEntry.SetRange("Posting Date", CalculationDate);
        VendorLedgerEntry.SetRange(Reversed, false);
        if VendorLedgerEntry.FindSet() then begin
            repeat
                VendorLedgerEntry.CalcFields("Debit Amount", "Credit Amount");
                TotalDRAmount += VendorLedgerEntry."Debit Amount";
                TotalCRAmount += VendorLedgerEntry."Credit Amount";
            until VendorLedgerEntry.Next() = 0;
        end;

    end;

    local procedure CalculateCLE(AccountNo: Code[20]; VAR TotalLoan: Decimal; VAR TotalPrincipalPaid: Decimal; VAR TotalInterestPaid: Decimal)
    var
        TransactionTypeCodeSetup: Record "Transaction Type Code Setup";
    begin
        TotalPrincipalPaid := 0;
        TotalInterestPaid := 0;
        TransactionTypeCodeSetup.Get();
        CustLedgerEntry.Reset();
        CustLedgerEntry.SetRange("Customer No.", AccountNo);
        CustLedgerEntry.SetRange("Posting Date", CalculationDate);
        CustLedgerEntry.SetRange(Reversed, false);
        if CustLedgerEntry.FindSet() then begin
            repeat
                CustLedgerEntry.CalcFields("Debit Amount", "Credit Amount");
                if CustLedgerEntry."Transaction Type Code" = TransactionTypeCodeSetup."New Loan" then
                    TotalLoan += CustLedgerEntry."Debit Amount";
                if CustLedgerEntry."Transaction Type Code" = TransactionTypeCodeSetup."Principal Paid" then
                    TotalPrincipalPaid += CustLedgerEntry."Credit Amount";
                if CustLedgerEntry."Transaction Type Code" = TransactionTypeCodeSetup."Interest Paid" then
                    TotalInterestPaid += CustLedgerEntry."Credit Amount";
            until CustLedgerEntry.Next() = 0;
        end;

    end;

    local procedure CalculateGLE(AccountNo: Code[20]; var TotalDRAmount: Decimal; var TotalCRAmount: Decimal)
    var

    begin
        TotalDRAmount := 0;
        TotalCRAmount := 0;
        GLEntry.Reset();
        GLEntry.SetRange("G/L Account No.", AccountNo);
        GLEntry.SetRange("Posting Date", CalculationDate);
        GLEntry.SetRange(Reversed, false);
        if GLEntry.FindSet() then begin
            repeat
                TotalDRAmount += GLEntry."Debit Amount";
                TotalCRAmount += GLEntry."Credit Amount";
            until GLEntry.Next() = 0;
        end;

    end;

    local procedure CalculateBLE(AccountNo: Code[20]; StartDate: Date; EndDate: Date; var TotalDRAmount: Decimal; var TotalCRAmount: Decimal)
    var

    begin
        TotalDRAmount := 0;
        TotalCRAmount := 0;

        BankAccountLedgerEntry.Reset();
        BankAccountLedgerEntry.SetRange("Bank Account No.", AccountNo);
        BankAccountLedgerEntry.SetRange("Posting Date", StartDate, EndDate);
        BankAccountLedgerEntry.SetRange(Reversed, false);
        if BankAccountLedgerEntry.FindSet() then begin
            repeat
                TotalDRAmount += BankAccountLedgerEntry."Debit Amount";
                TotalCRAmount += BankAccountLedgerEntry."Credit Amount";
            until BankAccountLedgerEntry.Next() = 0;
        end;
    end;

    var
        BankAccount: Record "Bank Account";
        BankAccountLedgerEntry: Record "Bank Account Ledger Entry";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        CustLedgerEntry: Record "Cust. Ledger Entry";
        GLEntry: Record "G/L Entry";
        CompInfo: Record "Company Information";
        AmountIn: array[100] of Decimal;
        AmountOut: array[100] of Decimal;
        Vendor: Record Vendor;
        AccountType: Record "Account Type";
        LoanApplication: Record "Loan Application";
        CalculationDate: Date;
        DayofWeek: Text;
        Total_In: Decimal;
        Total_Out: Decimal;








}