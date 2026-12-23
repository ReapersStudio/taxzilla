import { Prop, Schema } from "@nestjs/mongoose";


@Schema({ _id: false })
export class CountryPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createCountry: boolean;

    @Prop({ required: true, default: false })
    viewCountries: boolean;

    @Prop({ required: true, default: false })
    editCountry: boolean;

    @Prop({ required: true, default: false })
    deactivateCountry: boolean;

    @Prop({ required: true, default: false })
    activateCountry: boolean;
}


@Schema({ _id: false })
export class DistrictPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createDistrict: boolean;

    @Prop({ required: true, default: false })
    viewDistricts: boolean;

    @Prop({ required: true, default: false })
    editDistrict: boolean;

    @Prop({ required: true, default: false })
    deactivateDistrict: boolean;

    @Prop({ required: true, default: false })
    activateDistrict: boolean;
}


@Schema({ _id: false })
export class DocTypePermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createDocType: boolean;

    @Prop({ required: true, default: false })
    viewDocTypes: boolean;

    @Prop({ required: true, default: false })
    editDocType: boolean;

    @Prop({ required: true, default: false })
    deactivateDocType: boolean;

    @Prop({ required: true, default: false })
    activateDocType: boolean;
}


@Schema({ _id: false })
export class StatePermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createState: boolean;

    @Prop({ required: true, default: false })
    viewStates: boolean;

    @Prop({ required: true, default: false })
    editState: boolean;

    @Prop({ required: true, default: false })
    deactivateState: boolean;

    @Prop({ required: true, default: false })
    activateState: boolean;
}


@Schema({ _id: false })
export class IndustryPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createIndustry: boolean;

    @Prop({ required: true, default: false })
    viewIndustries: boolean;

    @Prop({ required: true, default: false })
    editIndustry: boolean;

    @Prop({ required: true, default: false })
    deactivateIndustry: boolean;

    @Prop({ required: true, default: false })
    activateIndustry: boolean;
}


@Schema({ _id: false })
export class PasswordSitePermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createPasswordSite: boolean;

    @Prop({ required: true, default: false })
    viewPasswordSites: boolean;

    @Prop({ required: true, default: false })
    editPasswordSite: boolean;

    @Prop({ required: true, default: false })
    deactivatePasswordSite: boolean;

    @Prop({ required: true, default: false })
    activatePasswordSite: boolean;
}


@Schema({ _id: false })
export class ReasonPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createReason: boolean;

    @Prop({ required: true, default: false })
    viewReasons: boolean;

    @Prop({ required: true, default: false })
    editReason: boolean;

    @Prop({ required: true, default: false })
    deactivateReason: boolean;

    @Prop({ required: true, default: false })
    activateReason: boolean;
}


@Schema({ _id: false })
export class SubIndustryPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createSubIndustry: boolean;

    @Prop({ required: true, default: false })
    viewSubIndustries: boolean;

    @Prop({ required: true, default: false })
    editSubIndustry: boolean;

    @Prop({ required: true, default: false })
    deactivateSubIndustry: boolean;

    @Prop({ required: true, default: false })
    activateSubIndustry: boolean;
}


@Schema({ _id: false })
export class VendorTypePermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createVendorType: boolean;

    @Prop({ required: true, default: false })
    viewVendorTypes: boolean;

    @Prop({ required: true, default: false })
    editVendorType: boolean;

    @Prop({ required: true, default: false })
    deactivateVendorType: boolean;

    @Prop({ required: true, default: false })
    activateVendorType: boolean;
}


@Schema({ _id: false })
export default class OptionsPermission {

    @Prop({ required: true, type: CountryPermission, default: new CountryPermission() })
    country: CountryPermission;

    @Prop({ required: true, type: DistrictPermission, default: new DistrictPermission() })
    district: DistrictPermission;

    @Prop({ required: true, type: DocTypePermission, default: new DocTypePermission() })
    docType: DocTypePermission;

    @Prop({ required: true, type: IndustryPermission, default: new IndustryPermission() })
    industry: IndustryPermission;

    @Prop({ required: true, type: PasswordSitePermission, default: new PasswordSitePermission() })
    passwordSite: PasswordSitePermission;

    @Prop({ required: true, type: ReasonPermission, default: new ReasonPermission() })
    reason: ReasonPermission;

    @Prop({ required: true, type: StatePermission, default: new StatePermission() })
    state: StatePermission;

    @Prop({ required: true, type: SubIndustryPermission, default: new SubIndustryPermission() })
    subIndustry: SubIndustryPermission;

    @Prop({ required: true, type: VendorTypePermission, default: new VendorTypePermission() })
    vendorType: VendorTypePermission;

}