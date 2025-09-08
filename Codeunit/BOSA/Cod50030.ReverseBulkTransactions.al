codeunit 50030 "Reverse Bulk Transaction"
{
    procedure ReverseCustomerTransaction(CustomerNo: Code[20])
    var
        CustL: Record "Cust. Ledger Entry";
        ReversalEntry: Record "Reversal Entry";
    begin
        CustL.Reset();
        CustL.SetFilter("Posting Date", '>%1', Today);
        CustL.SetRange(Reversed, false);
        CustL.SetRange("Customer No.", CustomerNo);

        if CustL.FindSet() then begin
            repeat
                ReversalEntry.SetHideWarningDialogs();
                ReversalEntry.SetHideDialog(true);
                ReversalEntry.ReverseTransaction(CustL."Transaction No.");
            until CustL.Next() = 0;
        end;
    end;
}
