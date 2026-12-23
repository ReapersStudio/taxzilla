import { registerDecorator, ValidationArguments, ValidationOptions } from 'class-validator';
import { PhoneNumberUtil } from 'google-libphonenumber';

const phoneUtil = PhoneNumberUtil.getInstance();

const digitsOnlyRegexp = /\D+/g;

const SHARED_COUNTRY_CODE_REGIONS: Record<number, string[]> = {
    1: ['US', 'CA'],
    7: ['RU', 'KZ'],
    44: ['GB', 'IM', 'GG', 'JE'],
    358: ['FI', 'AX'],
};

function coerceToDigits(value: unknown): string | null {
    if (value === null || value === undefined) {
        return null;
    }

    if (typeof value === 'bigint') {
        return value.toString();
    }

    if (typeof value === 'number') {
        if (!Number.isFinite(value)) {
            return null;
        }

        return Math.trunc(value).toString();
    }

    if (typeof value === 'string') {
        if (!value.trim()) {
            return null;
        }

        return value;
    }

    return null;
}

function normaliseDigits(raw: string): string {
    return raw.replace(digitsOnlyRegexp, '');
}

function getRegionsForCountryCode(countryCode: number): string[] {
    const regions = new Set<string>();
    const primaryRegion = phoneUtil.getRegionCodeForCountryCode(countryCode);

    if (primaryRegion && primaryRegion !== 'ZZ') {
        regions.add(primaryRegion);
    }

    const sharedRegions = SHARED_COUNTRY_CODE_REGIONS[countryCode];

    if (sharedRegions) {
        for (const region of sharedRegions) {
            regions.add(region);
        }
    }

    return Array.from(regions);
}


export function IsValidContactNumber(countryCodeProperty: string, validationOptions?: ValidationOptions) {
    return function (object: Object, propertyName: string) {
        registerDecorator({
            name: 'isValidContactNumber',
            target: object.constructor,
            propertyName,
            constraints: [countryCodeProperty],
            options: validationOptions,
            validator: {
                validate(value: unknown, args: ValidationArguments) {
                    if (value === null || value === undefined || value === '') {
                        return true;
                    }

                    const [countryCodeKey] = args.constraints;
                    const rawCountryCode = (args.object as Record<string, unknown>)[countryCodeKey];

                    if (rawCountryCode === null || rawCountryCode === undefined || rawCountryCode === '') {
                        return false;
                    }

                    const numericCountryCode = typeof rawCountryCode === 'string' ? Number.parseInt(rawCountryCode, 10) : Number(rawCountryCode);

                    if (!Number.isInteger(numericCountryCode) || numericCountryCode <= 0) {
                        return false;
                    }

                    const rawDigits = coerceToDigits(value);

                    if (!rawDigits) {
                        return false;
                    }

                    const nationalDigits = normaliseDigits(rawDigits);

                    if (!nationalDigits) {
                        return false;
                    }

                    try {
                        const parsedNumber = phoneUtil.parse(`+${numericCountryCode}${nationalDigits}`);

                        if (!phoneUtil.isValidNumber(parsedNumber)) {
                            return false;
                        }

                        if (parsedNumber.getCountryCode() !== numericCountryCode) {
                            return false;
                        }

                        const regions = getRegionsForCountryCode(numericCountryCode);

                        if (!regions.length) {
                            return true;
                        }

                        return regions.some((region) => phoneUtil.isValidNumberForRegion(parsedNumber, region));
                    } catch (error) {
                        return false;
                    }
                },
                defaultMessage(args: ValidationArguments) {
                    return `${args.property} must be a valid phone number`;
                },
            },
        });
    };
}
