export default interface BranchFilterOptions extends Record<string, any> {
    'address.country'?: string[],
    'address.district'?: string[],
    'address.state'?: string[],
    isActive?: boolean,
}