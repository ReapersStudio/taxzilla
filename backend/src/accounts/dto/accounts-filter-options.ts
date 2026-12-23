import { AccountType, EntityType } from "@app/shared";

export interface AccountFilterOptions extends Record<string, any> {
    entityType?: EntityType,
    accountType?: AccountType,
    isActive?: boolean,
}

export interface AccountAccessFilterOptions extends Record<string, any> {
    ownedBy?: string,
}