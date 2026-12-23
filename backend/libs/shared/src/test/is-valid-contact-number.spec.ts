import { validate } from 'class-validator';
import { IsValidContactNumber } from '../validators/is-valid-contact-number';

describe('IsValidContactNumber', () => {
  it('accepts a valid US contact number represented as a string', async () => {
    class ContactNumberFixture {
      countryCode!: number;

      @IsValidContactNumber('countryCode')
      number!: string;
    }

    const contact = new ContactNumberFixture();
    contact.countryCode = 1;
    contact.number = '2025550125';

    const validationErrors = await validate(contact);
    expect(validationErrors).toHaveLength(0);
  });

  it('accepts a valid Indian contact number represented as bigint', async () => {
    class ContactNumberFixture {
      countryCode!: number;

      @IsValidContactNumber('countryCode')
      number!: bigint;
    }

    const contact = new ContactNumberFixture();
    contact.countryCode = 91;
    contact.number = BigInt('9876543210');

    const validationErrors = await validate(contact);
    expect(validationErrors).toHaveLength(0);
  });

  it('rejects a number that is not valid for the provided country code', async () => {
    const customMessage = 'Invalid phone number';

    class ContactNumberFixture {
      countryCode!: number;

      @IsValidContactNumber('countryCode', { message: customMessage })
      number!: string;
    }

  const contact = new ContactNumberFixture();
  contact.countryCode = 44;
  contact.number = '6502530000';

    const validationErrors = await validate(contact);
    expect(validationErrors).toHaveLength(1);
    expect(validationErrors[0].constraints).toHaveProperty('isValidContactNumber', customMessage);
  });

  it('rejects a number containing invalid characters', async () => {
    class ContactNumberFixture {
      countryCode!: number;

      @IsValidContactNumber('countryCode')
      number!: string;
    }

    const contact = new ContactNumberFixture();
    contact.countryCode = 44;
    contact.number = '20AB550125';

    const validationErrors = await validate(contact);
    expect(validationErrors).toHaveLength(1);
    expect(validationErrors[0].constraints).toHaveProperty('isValidContactNumber');
  });
});
