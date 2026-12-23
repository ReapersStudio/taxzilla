/// <reference types="jest" />

import { plainToInstance } from 'class-transformer';
import { validate } from 'class-validator';
import { ContactNumber } from '../model/schema/contact-number.schema';

describe('ContactNumber schema validation', () => {
  it('normalizes frontend contact number values before validation', async () => {
    const contact = plainToInstance(ContactNumber, {
      countryCode: '+91',
      number: '9876543210',
    });

    const validationErrors = await validate(contact);

    expect(contact.countryCode).toBe(91);
    expect(contact.number).toBe(9876543210);
    expect(contact.isPrimary).toBe(false);
    expect(contact.isWhatsApp).toBe(false);
    expect(validationErrors).toHaveLength(0);
  });

  it('accepts boolean-like contact flags', async () => {
    const contact = plainToInstance(ContactNumber, {
      countryCode: '91',
      number: '9876543210',
      isPrimary: 'true',
      isWhatsApp: '0',
    });

    const validationErrors = await validate(contact);

    expect(contact.isPrimary).toBe(true);
    expect(contact.isWhatsApp).toBe(false);
    expect(validationErrors).toHaveLength(0);
  });
});
