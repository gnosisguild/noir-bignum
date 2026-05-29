use crate::bignum::BigNum;
use crate::bignum::derive_bignum;
use crate::params::BigNumParams;

/// Threshold parameters set corresponding to SECURE_THRESHOLD_8192.
pub global SECURE_THRESHOLD_8192: BigNumParams<2, 124> = BigNumParams {
    has_multiplicative_inverse: false,
    modulus: [0x837f0518dcad33944cba6b20ca4001, 0x09],
    double_modulus: [0x0106fe0a31b95a67289974d641948002, 0x12],
    redc_param: [0x27e656b41dd9463a4f1fdd42a1c828, 0x06ba],
};

#[derive_bignum(2, 124, quote { SECURE_THRESHOLD_8192 })]
pub struct SecureThreshold8192 {
    limbs: [u128; 2],
}
