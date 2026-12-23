import { Client, PopulatedClient } from "../entities/client.schema";
import { CreateClientDto } from "./create-client.dto";
import { CreateClientForUserDto } from "./create-client-for-user.dto";
import { User } from "src/users/entities/user.schema";

export class ClientCreatedEvent {

    client: PopulatedClient;

    createClientDto: CreateClientDto | CreateClientForUserDto;

}