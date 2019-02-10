//rtl file list [crypto core]

/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/mux_21.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/mux_31.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/mux31.v

// Fetch stage and inst mem heirarchy
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/pc.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/pc_adder.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/pc_top.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/im_mem0.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/im_mem1.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/im_mem2.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/im_mem3.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/im_mem_top.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/Fetch_cycle.v


//Decode and Control unit, register file

/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/riscv_control_unit.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/sign_extend.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/register_file.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/decoder_cycle.v

//Execute unit - bit manipulation module leaf + wrapper
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/bit_andn.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/bit_brev.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/bit_orn.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/bit_packh.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/bit_pack.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/bit_rev8.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/bit_rol.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/bit_rori.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/bit_unzip.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/bit_xnor.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/bit_zip.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/bit_ror.v 
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/bitmanipulation.v


// carry less multiply leaf + wrapper  
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/carry_less_multiplication.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/carry_less_engine.v


// aes leaf + wrapper 
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/sbox_values.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/mix_op.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/aes32esi.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/aes32esmi.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/aes_engine.v



// sha leaf + wrapper
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/sha256_msg_datapath.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/sha256_round.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/sha_engine.v


/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/crypto_engine.v

//Execute, Data memory, write-back, hazard uni
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/execute_cycle.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/data_memory.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/data_memory_top.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/write_back_cycle.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/hazard_unit.v
/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/performance.v


/home/vv2trainee25/Desktop/shashank/crypto_work/crypto_verif/CRYPTO_CORE/CORE/riscv_scalar_cryptography_processor.v
