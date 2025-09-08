// codeunit 50033 "Prospective Member Promotion"
// {
//     trigger OnRun()
//     begin
//         PromoteQualifiedProspectiveMembers();
//     end;

//     procedure PromoteQualifiedProspectiveMembers()
//     var
//         ProspectiveMember: Record "ProspectiveMember";
//         Vendor: Record Vendor;
//         MemberApplication: Record "Member Application";
//         FosaM: Codeunit "Fosa Management";
//         ShareCapitalAmount: Decimal;
//         ShareCapitalMinimum: Decimal;
//     begin
//         ShareCapitalMinimum := 10000;

//         ProspectiveMember.Reset();
//         ProspectiveMember.SetFilter(Status, '%1', ProspectiveMember.Status::Active);

//         if ProspectiveMember.FindSet() then begin
//             repeat
//                 if ProspectiveMember."No." <> '' then begin
//                     if Vendor.Get(ProspectiveMember."No.") then begin
//                         if Vendor."Vendor Posting Group" = 'SHARES' then begin
//                             ShareCapitalAmount := GetVendorBalance(Vendor."No.");

//                             if ShareCapitalAmount >= ShareCapitalMinimum then begin
//                                 if CreateMemberApplication(ProspectiveMember, MemberApplication) then begin
//                                     FosaM.CreateMember(MemberApplication);

//                                     ProspectiveMember.Status := ProspectiveMember.Status::Converted;
//                                     ProspectiveMember."Date Converted" := Today;
//                                     ProspectiveMember."Converted By" := UserId;
//                                     ProspectiveMember.Modify();
//                                 end;
//                             end;
//                         end;
//                     end;
//                 end;
//             until ProspectiveMember.Next() = 0;
//         end;
//     end;

//     local procedure GetVendorBalance(VendorNo: Code[20]): Decimal
//     var
//         Vendor: Record Vendor;
//     begin
//         Vendor.Reset();
//         Vendor.SetRange("No.", VendorNo);
//         Vendor.SetRange("Vendor Posting Group", 'SHARES');
//         if Vendor.FindFirst() then begin
//             Vendor.CalcFields("Balance (LCY)");
//             exit(Abs(Vendor."Balance (LCY)"));
//         end;
//         exit(0);
//     end;

//     local procedure CreateMemberApplication(ProspectiveMember: Record "ProspectiveMember"; var MemberApplication: Record "Member Application"): Boolean
//     var
//         MemberApplicationSetup: Record "Member Application Setup";
//         NoSeriesManagement: Codeunit NoSeriesManagement;
//     begin
//         MemberApplicationSetup.Get();

//         MemberApplication.Init();
//         MemberApplication."No." := NoSeriesManagement.GetNextNo(MemberApplicationSetup."Member Nos.", TODAY, TRUE);

//         ProspectiveMember.TransferFields(MemberApplication);
//         ProspectiveMember."Date of Registration" := Today;
//         ProspectiveMember."Approved By" := UserId;
//         ProspectiveMember."Approved Time" := Time;

//         if ProspectiveMember.Insert(true) then
//             exit(true)
//         else
//             exit(false);
//     end;
// }



codeunit 50033 "Prospective Member Promotion"
{
    trigger OnRun()
    begin
        PromoteQualifiedProspectiveMembers();
    end;

    procedure PromoteQualifiedProspectiveMembers()
    var
        Member: Record Member;
        Vendor: Record Vendor;
        MemberApplication: Record "Member Application";
        FosaM: Codeunit "Fosa Management";
        ShareCapitalAmount: Decimal;
        ShareCapitalMinimum: Decimal;
    begin
        ShareCapitalMinimum := 10000;

        Member.Reset();
        Member.SetRange(Status, Member.Status::Prospective);

        if Member.FindSet() then begin
            repeat
                if Member."No." <> '' then begin
                    ShareCapitalAmount := GetShareCapital(Member."No.");

                    if ShareCapitalAmount >= ShareCapitalMinimum then begin
                        if CreateMemberApplication(Member, MemberApplication) then begin
                            FosaM.CreateMember(MemberApplication);

                            Member.Status := Member.Status::Active;
                            Member."Created Date" := Today;
                            Member."Created By" := UserId;
                            Member.Modify();
                        end;
                    end;
                end;
            until Member.Next() = 0;
        end;
    end;

    local procedure GetShareCapital(MemberNo: Code[20]): Decimal
    var
        Vendor: Record Vendor;
        AccType: Record "Account Type";
        ShareCapital: Decimal;
    begin
        ShareCapital := 0;
        AccType.Reset();
        AccType.SetRange(Type, AccType.Type::"Share Capital");

        if AccType.FindFirst() then begin
            Vendor.Reset();
            Vendor.SetRange("Member No.", MemberNo);
            Vendor.SetRange("Account Type", AccType.Code);
            if Vendor.FindFirst() then begin
                Vendor.CalcFields(Balance);
                ShareCapital := Vendor.Balance;
            end;
        end;

        exit(ShareCapital);
    end;

    local procedure CreateMemberApplication(Member: Record Member; var MemberApplication: Record "Member Application"): Boolean
    var
        MemberApplicationSetup: Record "Member Application Setup";
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        MemberApplicationSetup.Get();

        MemberApplication.Init();
        MemberApplication."No." := NoSeriesManagement.GetNextNo(MemberApplicationSetup."Member Nos.", Today, true);

        // Transfer fields manually if needed (you can map individual fields instead of TransferFields)
        MemberApplication."No." := Member."No.";
        MemberApplication."Full Name" := Member."Full Name";
        MemberApplication."Date of Registration" := Today;
        MemberApplication."Approved By" := UserId;
        MemberApplication."Approved Time" := Time;

        if MemberApplication.Insert(true) then
            exit(true)
        else
            exit(false);
    end;
}
