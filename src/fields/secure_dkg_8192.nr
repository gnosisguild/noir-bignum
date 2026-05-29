use crate::bignum::BigNum;
use crate::bignum::derive_bignum;
use crate::params::BigNumParams;

/// DKG parameters set corresponding to SECURE_DKG_8192.
pub global SECURE_DKG_8192: BigNumParams<2, 124> = BigNumParams {
    has_multiplicative_inverse: false,
    modulus: [0x8e685c745c882c7e366fc702dc8001, 0x0f],
    double_modulus: [0x011cd0b8e8b91058fc6cdf8e05b90002, 0x1e],
    redc_param: [0x3545f2395295e5b1f27ef94737b4d8, 0x041d],
};

#[derive_bignum(2, 124, quote { SECURE_DKG_8192 })]
pub struct SecureDkg8192 {
    limbs: [u128; 2],
}
