export default interface EmployeeFilterOptions extends Record<string, any> {
  branch?: string[],
  department?: string[],
  designation?: string[],
  isActive?: boolean,
}