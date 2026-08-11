use crate::bignum::BigNum;
use crate::bignum::derive_bignum;
use crate::params::BigNumParams;

/// DKG parameters set corresponding to SECURE_DKG_16384 (LBFV).
pub global SECURE_DKG_16384: BigNumParams<1, 105> = BigNumParams {
        has_multiplicative_inverse: false,
        modulus: [
            0x0100000001500020005a00150001
        ],
        double_modulus: [
            0x01000200000002a0004000b4002a0001
        ],
        redc_param: [
            0xfffffffeafffe0015f003efeac6f
        ]
    };

#[derive_bignum(1, 105, quote { SECURE_DKG_16384 })]
pub struct SecureDkg16384 {limbs: [u128; 1]}
