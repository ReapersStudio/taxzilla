export class PaginationResponse<T> {
    constructor(
        public readonly items: T,
        public readonly total: number,
        public readonly limit: number,
        public readonly page: number
    ) { }
}