use crate::bignum::BigNum;
use crate::bignum::derive_bignum;
use crate::params::BigNumParams;

/// Threshold parameters set corresponding to SECURE_THRESHOLD_16384 (LBFV).
pub global SECURE_THRESHOLD_16384: BigNumParams<3, 251> = BigNumParams {
        has_multiplicative_inverse: false,
        modulus: [
            0x5fd6e045f14dccc65eb737029c0001, 0x029c0005adcdc2b28c6783cfc590, 0x0400
        ],
        double_modulus: [
            0x01bfadc08be29b998cbd6e6e05380002, 0x01000538000b5b9b856518cf079f8b1f, 0x07ff
        ],
        redc_param: [
            0x54bc0f6237baab29c59376e7d20f22, 0xfd63fffc05f64399f1320a945ae8d8, 0x03ffff
        ]
    };

#[derive_bignum(3, 251, quote { SECURE_THRESHOLD_16384 })]
pub struct SecureThreshold16384 {limbs: [u128; 3]}
