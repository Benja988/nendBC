report 50199 latePaymentsPenalty
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;


    dataset
    {
        dataitem("Loan Application"; "Loan Application")
        {
            DataItemTableView = where(Posted = filter(true), "Outstanding Balance" = filter(> 0), Reversed = filter(false));
            column(No_; "No.")
            {

            }
            trigger OnAfterGetRecord()
            begin
                objRepaymentSchedule.Reset();
                objRepaymentSchedule.SetRange("Loan No.", "No.");
                objRepaymentSchedule.SetFilter("Repayment Date", '%1..%2', CalcDate('-CM', Today), CalcDate('CM', Today));
                if objRepaymentSchedule.Find('-') then begin
                    objCustledg.Reset();
                    objCustledg.SetFilter("Transaction Type Code", '%1&%2', 'INTPAID', 'PPAID');
                    objCustledg.SetFilter(Reversed, '%1', false);
                    objCustledg.SetRange("Customer No.", "Loan Application"."No.");
                    if objCustledg.FindLast() then begin
                        objDetailedCust.Reset();
                        objDetailedCust.SetRange("Customer No.", objCustledg."Customer No.");
                        if objDetailedCust.FindLast() then begin
                            if objDetailedCust."Posting Date" > objRepaymentSchedule."Repayment Date" then begin
                                diffBtnDays := objDetailedCust."Posting Date" - objRepaymentSchedule."Repayment Date";
                                if diffBtnDays >= 14 then begin
                                    chargeAmount := objRepaymentSchedule."Total Installment" * 1 / 100;
                                    GlobalManagement.ClearJournal('GENERAL', 'DEFAULT');
                                    /*  GlobalManagement.CreateJournal('GENERAL','DEFAULT','PEN'+Format(Today),objRepaymentSchedule."Loan No.",Today,AccountTypeEnum::Customer,objRepaymentSchedule."Loan No."
                                      ,'Late payment Charge'+objRepaymentSchedule."Loan No.",chargeAmount,fnGetLoanPostingGrp("Loan Application"."Loan Product Type"),'PENDUE','LOAN',BalAccountTypeEnum::"G/L Account",
                                      )*/



                                end;

                            end;
                        end;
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
                    /*  field(Name; SourceExpression)
                      {
                          ApplicationArea = All;

                      }*/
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
    local procedure fnGetLoanPostingGrp(prdct: Code[40]) postngGrp: Code[50]
    begin
        if loanprdctType.Get(prdct) then
            postngGrp := loanprdctType."Loan Posting Group";
        exit(postngGrp);

    end;


    var
        myInt: Integer;
        objRepaymentSchedule: Record "Loan Repayment Schedule";
        objDetailedCust: Record "Detailed Cust. Ledg. Entry";
        objCustledg: Record "Cust. Ledger Entry";
        diffBtnDays: Integer;
        chargeAmount: Decimal;
        GlobalManagement: Codeunit "Global Management";
        AccountTypeEnum: Enum "Gen. Journal Account Type";
        loanprdctType: Record "Loan Product Type";
        BalAccountTypeEnum: Enum "Gen. Journal Account Type";
}