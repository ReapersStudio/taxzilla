import { Account } from "../entities/account.schema";

export class AccountCreatedEvent {
    account: Account;
}