tableextension 50001 CustomerExt extends Customer
{

    fields
    {
        // Add changes to table fields here
        field(50000; "Member No."; Code[20])
        {
            TableRelation = Member;

        }
        field(50001; "Member Name"; Text[50])
        {


        }

        field(50003; Status; Option)
        {
            OptionMembers = Active,Blocked,Dormant;
            OptionCaption = 'Active,Blocked,Dormant';

        }
        field(50004; "Customer Type"; Option)
        {
            OptionMembers = Normal,Loan;
            OptionCaption = 'Normal,Loan';

        }
        field(50005; "Loan Product Type"; Code[20])
        {
            TableRelation = "Loan Product Type";
        }
        field(5006; "Loan Balance"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = Sum("Detailed Cust. Ledg. Entry".Amount WHERE("Customer No." = FIELD("No."),
                                                                         "Initial Entry Global Dim. 1" = FIELD("Global Dimension 1 Filter"),
                                                                         "Initial Entry Global Dim. 2" = FIELD("Global Dimension 2 Filter"),
                                                                         "Posting Date" = FIELD("Date Filter"),
                                                                         "Transaction Type Code" = filter(<> 'INTDUE'),
                                                                         "Currency Code" = FIELD("Currency Filter")));
            Caption = 'Loan Balance';
            Editable = false;
            FieldClass = FlowField;
        }

    }
    fieldgroups
    {
        addlast(DropDown; Balance)
        {

        }
    }

    var
        myInt: Integer;
}