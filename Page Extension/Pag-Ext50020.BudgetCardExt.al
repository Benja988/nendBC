pageextension 50020 BudgetCardExt extends Budget
{
    actions
    {
        addafter(ReportTrialBalance)
        {
            action(ReportTrialBalanceC)
            {
                ApplicationArea = Suite;
                Caption = 'TB Actual Vs Budget';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                PromotedOnly = true;
                ToolTip = 'View budget details for the specified period.';

                trigger OnAction()
                begin
                    REPORT.Run(REPORT::"TB Actual/Budget");
                end;
            }
        }
    }
}
