//! # V4L2 for zig
//!
//! Human friendly interface to the
//! [video for linux](https://www.kernel.org/doc/html/latest/userspace-api/media/v4l/v4l2.html)
//! sub-system in zig.
//!
//! The high level structures are `Device`, `Capture`, `Frame` and `Controls`.

const std = @import("std");
pub const cv4l2 = @cImport({
    @cInclude("linux/v4l2-common.h");
    @cInclude("linux/v4l2-controls.h");
    @cInclude("linux/videodev2.h");
    @cInclude("linux/v4l2-mediabus.h");
    @cInclude("linux/v4l2-dv-timings.h");
    @cInclude("linux/v4l2-subdev.h");
});

const func = @import("./func.zig");
pub const Device = @import("./Device.zig");
pub const Capture = @import("./Capture.zig");
pub const Frame = @import("./Frame.zig");
pub const Controls = @import("./Controls.zig");

pub const device_paths = func.device_paths;
pub const Fd = func.Fd;

pub const open = func.open;
pub const close = func.close;
pub const queryCapability = func.queryCapability;
pub const getFormat = func.getFormat;
pub const iterFormats = func.iterFormats;
pub const iterFrameSizes = func.iterFrameSizes;
pub const iterFrameIntervals = func.iterFrameIntervals;
pub const iterInputs = func.iterInputs;
pub const setFormat = func.setFormat;
pub const getTimePerFame = func.getTimePerFame;
pub const getFPS = func.getFPS;
pub const setTimePerFrame = func.setTimePerFrame;
pub const setFPS = func.setFPS;
pub const requestBuffers = func.requestBuffers;
pub const queryBuffer = func.queryBuffer;
pub const enqueueBufferRaw = func.enqueueBufferRaw;
pub const enqueueBuffer = func.enqueueBuffer;
pub const dequeueBuffer = func.dequeueBuffer;
pub const dequeueEvent = func.dequeueEvent;
pub const mmapBuffer = func.mmapBuffer;
pub const streamOn = func.streamOn;
pub const streamOff = func.streamOff;
pub const getInput = func.getInput;
pub const setInput = func.setInput;
pub const PathIterator = func.PathIterator;

const timeval = std.c.timeval;
const timespec = std.c.timespec;

pub const ControlClass = enum(u32) {
    user = cv4l2.V4L2_CTRL_CLASS_USER,
    codec = cv4l2.V4L2_CTRL_CLASS_CODEC,
    camera = cv4l2.V4L2_CTRL_CLASS_CAMERA,
    fm_tx = cv4l2.V4L2_CTRL_CLASS_FM_TX,
    flash = cv4l2.V4L2_CTRL_CLASS_FLASH,
    jpeg = cv4l2.V4L2_CTRL_CLASS_JPEG,
    image_source = cv4l2.V4L2_CTRL_CLASS_IMAGE_SOURCE,
    image_proc = cv4l2.V4L2_CTRL_CLASS_IMAGE_PROC,
    dv = cv4l2.V4L2_CTRL_CLASS_DV,
    fm_rx = cv4l2.V4L2_CTRL_CLASS_FM_RX,
    rf_tuner = cv4l2.V4L2_CTRL_CLASS_RF_TUNER,
    detect = cv4l2.V4L2_CTRL_CLASS_DETECT,
    codec_stateless = cv4l2.V4L2_CTRL_CLASS_CODEC_STATELESS,
    colorimetry = cv4l2.V4L2_CTRL_CLASS_COLORIMETRY,
    mpeg = cv4l2.V4L2_CTRL_CLASS_MPEG,
};

pub const ControlID = enum(u32) {
    base = cv4l2.V4L2_CID_BASE,
    user_base = cv4l2.V4L2_CID_USER_BASE,
    user_class = cv4l2.V4L2_CID_USER_CLASS,
    brightness = cv4l2.V4L2_CID_BRIGHTNESS,
    contrast = cv4l2.V4L2_CID_CONTRAST,
    saturation = cv4l2.V4L2_CID_SATURATION,
    hue = cv4l2.V4L2_CID_HUE,
    audio_volume = cv4l2.V4L2_CID_AUDIO_VOLUME,
    audio_balance = cv4l2.V4L2_CID_AUDIO_BALANCE,
    audio_bass = cv4l2.V4L2_CID_AUDIO_BASS,
    audio_treble = cv4l2.V4L2_CID_AUDIO_TREBLE,
    audio_mute = cv4l2.V4L2_CID_AUDIO_MUTE,
    audio_loudness = cv4l2.V4L2_CID_AUDIO_LOUDNESS,
    black_level = cv4l2.V4L2_CID_BLACK_LEVEL,
    auto_white_balance = cv4l2.V4L2_CID_AUTO_WHITE_BALANCE,
    do_white_balance = cv4l2.V4L2_CID_DO_WHITE_BALANCE,
    red_balance = cv4l2.V4L2_CID_RED_BALANCE,
    blue_balance = cv4l2.V4L2_CID_BLUE_BALANCE,
    gamma = cv4l2.V4L2_CID_GAMMA,
    whiteness = cv4l2.V4L2_CID_WHITENESS,
    exposure = cv4l2.V4L2_CID_EXPOSURE,
    autogain = cv4l2.V4L2_CID_AUTOGAIN,
    gain = cv4l2.V4L2_CID_GAIN,
    hflip = cv4l2.V4L2_CID_HFLIP,
    vflip = cv4l2.V4L2_CID_VFLIP,
    power_line_frequency = cv4l2.V4L2_CID_POWER_LINE_FREQUENCY,
    hue_auto = cv4l2.V4L2_CID_HUE_AUTO,
    white_balance_temperature = cv4l2.V4L2_CID_WHITE_BALANCE_TEMPERATURE,
    sharpness = cv4l2.V4L2_CID_SHARPNESS,
    backlight_compensation = cv4l2.V4L2_CID_BACKLIGHT_COMPENSATION,
    chroma_agc = cv4l2.V4L2_CID_CHROMA_AGC,
    color_killer = cv4l2.V4L2_CID_COLOR_KILLER,
    colorfx = cv4l2.V4L2_CID_COLORFX,
    autobrightness = cv4l2.V4L2_CID_AUTOBRIGHTNESS,
    band_stop_filter = cv4l2.V4L2_CID_BAND_STOP_FILTER,
    rotate = cv4l2.V4L2_CID_ROTATE,
    bg_color = cv4l2.V4L2_CID_BG_COLOR,
    chroma_gain = cv4l2.V4L2_CID_CHROMA_GAIN,
    illuminators_1 = cv4l2.V4L2_CID_ILLUMINATORS_1,
    illuminators_2 = cv4l2.V4L2_CID_ILLUMINATORS_2,
    min_buffers_for_capture = cv4l2.V4L2_CID_MIN_BUFFERS_FOR_CAPTURE,
    min_buffers_for_output = cv4l2.V4L2_CID_MIN_BUFFERS_FOR_OUTPUT,
    alpha_component = cv4l2.V4L2_CID_ALPHA_COMPONENT,
    colorfx_cbcr = cv4l2.V4L2_CID_COLORFX_CBCR,
    colorfx_rgb = cv4l2.V4L2_CID_COLORFX_RGB,
    lastp1 = cv4l2.V4L2_CID_LASTP1,
    user_meye_base = cv4l2.V4L2_CID_USER_MEYE_BASE,
    user_bttv_base = cv4l2.V4L2_CID_USER_BTTV_BASE,
    user_s2255_base = cv4l2.V4L2_CID_USER_S2255_BASE,
    user_si476x_base = cv4l2.V4L2_CID_USER_SI476X_BASE,
    user_ti_vpe_base = cv4l2.V4L2_CID_USER_TI_VPE_BASE,
    user_saa7134_base = cv4l2.V4L2_CID_USER_SAA7134_BASE,
    user_adv7180_base = cv4l2.V4L2_CID_USER_ADV7180_BASE,
    user_tc358743_base = cv4l2.V4L2_CID_USER_TC358743_BASE,
    user_max217x_base = cv4l2.V4L2_CID_USER_MAX217X_BASE,
    user_imx_base = cv4l2.V4L2_CID_USER_IMX_BASE,
    user_atmel_isc_base = cv4l2.V4L2_CID_USER_ATMEL_ISC_BASE,
    user_coda_base = cv4l2.V4L2_CID_USER_CODA_BASE,
    user_ccs_base = cv4l2.V4L2_CID_USER_CCS_BASE,
    user_allegro_base = cv4l2.V4L2_CID_USER_ALLEGRO_BASE,
    user_isl7998x_base = cv4l2.V4L2_CID_USER_ISL7998X_BASE,
    user_dw100_base = cv4l2.V4L2_CID_USER_DW100_BASE,
    user_aspeed_base = cv4l2.V4L2_CID_USER_ASPEED_BASE,
    user_npcm_base = cv4l2.V4L2_CID_USER_NPCM_BASE,
    user_thp7312_base = cv4l2.V4L2_CID_USER_THP7312_BASE,
    codec_base = cv4l2.V4L2_CID_CODEC_BASE,
    codec_class = cv4l2.V4L2_CID_CODEC_CLASS,
    mpeg_stream_type = cv4l2.V4L2_CID_MPEG_STREAM_TYPE,
    mpeg_stream_pid_pmt = cv4l2.V4L2_CID_MPEG_STREAM_PID_PMT,
    mpeg_stream_pid_audio = cv4l2.V4L2_CID_MPEG_STREAM_PID_AUDIO,
    mpeg_stream_pid_video = cv4l2.V4L2_CID_MPEG_STREAM_PID_VIDEO,
    mpeg_stream_pid_pcr = cv4l2.V4L2_CID_MPEG_STREAM_PID_PCR,
    mpeg_stream_pes_id_audio = cv4l2.V4L2_CID_MPEG_STREAM_PES_ID_AUDIO,
    mpeg_stream_pes_id_video = cv4l2.V4L2_CID_MPEG_STREAM_PES_ID_VIDEO,
    mpeg_stream_vbi_fmt = cv4l2.V4L2_CID_MPEG_STREAM_VBI_FMT,
    mpeg_audio_sampling_freq = cv4l2.V4L2_CID_MPEG_AUDIO_SAMPLING_FREQ,
    mpeg_audio_encoding = cv4l2.V4L2_CID_MPEG_AUDIO_ENCODING,
    mpeg_audio_l1_bitrate = cv4l2.V4L2_CID_MPEG_AUDIO_L1_BITRATE,
    mpeg_audio_l2_bitrate = cv4l2.V4L2_CID_MPEG_AUDIO_L2_BITRATE,
    mpeg_audio_l3_bitrate = cv4l2.V4L2_CID_MPEG_AUDIO_L3_BITRATE,
    mpeg_audio_mode = cv4l2.V4L2_CID_MPEG_AUDIO_MODE,
    mpeg_audio_mode_extension = cv4l2.V4L2_CID_MPEG_AUDIO_MODE_EXTENSION,
    mpeg_audio_emphasis = cv4l2.V4L2_CID_MPEG_AUDIO_EMPHASIS,
    mpeg_audio_crc = cv4l2.V4L2_CID_MPEG_AUDIO_CRC,
    mpeg_audio_mute = cv4l2.V4L2_CID_MPEG_AUDIO_MUTE,
    mpeg_audio_aac_bitrate = cv4l2.V4L2_CID_MPEG_AUDIO_AAC_BITRATE,
    mpeg_audio_ac3_bitrate = cv4l2.V4L2_CID_MPEG_AUDIO_AC3_BITRATE,
    mpeg_audio_dec_playback = cv4l2.V4L2_CID_MPEG_AUDIO_DEC_PLAYBACK,
    mpeg_audio_dec_multilingual_playback = cv4l2.V4L2_CID_MPEG_AUDIO_DEC_MULTILINGUAL_PLAYBACK,
    mpeg_video_encoding = cv4l2.V4L2_CID_MPEG_VIDEO_ENCODING,
    mpeg_video_aspect = cv4l2.V4L2_CID_MPEG_VIDEO_ASPECT,
    mpeg_video_b_frames = cv4l2.V4L2_CID_MPEG_VIDEO_B_FRAMES,
    mpeg_video_gop_size = cv4l2.V4L2_CID_MPEG_VIDEO_GOP_SIZE,
    mpeg_video_gop_closure = cv4l2.V4L2_CID_MPEG_VIDEO_GOP_CLOSURE,
    mpeg_video_pulldown = cv4l2.V4L2_CID_MPEG_VIDEO_PULLDOWN,
    mpeg_video_bitrate_mode = cv4l2.V4L2_CID_MPEG_VIDEO_BITRATE_MODE,
    mpeg_video_bitrate = cv4l2.V4L2_CID_MPEG_VIDEO_BITRATE,
    mpeg_video_bitrate_peak = cv4l2.V4L2_CID_MPEG_VIDEO_BITRATE_PEAK,
    mpeg_video_temporal_decimation = cv4l2.V4L2_CID_MPEG_VIDEO_TEMPORAL_DECIMATION,
    mpeg_video_mute = cv4l2.V4L2_CID_MPEG_VIDEO_MUTE,
    mpeg_video_mute_yuv = cv4l2.V4L2_CID_MPEG_VIDEO_MUTE_YUV,
    mpeg_video_decoder_slice_interface = cv4l2.V4L2_CID_MPEG_VIDEO_DECODER_SLICE_INTERFACE,
    mpeg_video_decoder_mpeg4_deblock_filter = cv4l2.V4L2_CID_MPEG_VIDEO_DECODER_MPEG4_DEBLOCK_FILTER,
    mpeg_video_cyclic_intra_refresh_mb = cv4l2.V4L2_CID_MPEG_VIDEO_CYCLIC_INTRA_REFRESH_MB,
    mpeg_video_frame_rc_enable = cv4l2.V4L2_CID_MPEG_VIDEO_FRAME_RC_ENABLE,
    mpeg_video_header_mode = cv4l2.V4L2_CID_MPEG_VIDEO_HEADER_MODE,
    mpeg_video_max_ref_pic = cv4l2.V4L2_CID_MPEG_VIDEO_MAX_REF_PIC,
    mpeg_video_mb_rc_enable = cv4l2.V4L2_CID_MPEG_VIDEO_MB_RC_ENABLE,
    mpeg_video_multi_slice_max_bytes = cv4l2.V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_BYTES,
    mpeg_video_multi_slice_max_mb = cv4l2.V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_MB,
    mpeg_video_multi_slice_mode = cv4l2.V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MODE,
    mpeg_video_vbv_size = cv4l2.V4L2_CID_MPEG_VIDEO_VBV_SIZE,
    mpeg_video_dec_pts = cv4l2.V4L2_CID_MPEG_VIDEO_DEC_PTS,
    mpeg_video_dec_frame = cv4l2.V4L2_CID_MPEG_VIDEO_DEC_FRAME,
    mpeg_video_vbv_delay = cv4l2.V4L2_CID_MPEG_VIDEO_VBV_DELAY,
    mpeg_video_repeat_seq_header = cv4l2.V4L2_CID_MPEG_VIDEO_REPEAT_SEQ_HEADER,
    mpeg_video_mv_h_search_range = cv4l2.V4L2_CID_MPEG_VIDEO_MV_H_SEARCH_RANGE,
    mpeg_video_mv_v_search_range = cv4l2.V4L2_CID_MPEG_VIDEO_MV_V_SEARCH_RANGE,
    mpeg_video_force_key_frame = cv4l2.V4L2_CID_MPEG_VIDEO_FORCE_KEY_FRAME,
    mpeg_video_baselayer_priority_id = cv4l2.V4L2_CID_MPEG_VIDEO_BASELAYER_PRIORITY_ID,
    mpeg_video_au_delimiter = cv4l2.V4L2_CID_MPEG_VIDEO_AU_DELIMITER,
    mpeg_video_ltr_count = cv4l2.V4L2_CID_MPEG_VIDEO_LTR_COUNT,
    mpeg_video_frame_ltr_index = cv4l2.V4L2_CID_MPEG_VIDEO_FRAME_LTR_INDEX,
    mpeg_video_use_ltr_frames = cv4l2.V4L2_CID_MPEG_VIDEO_USE_LTR_FRAMES,
    mpeg_video_dec_conceal_color = cv4l2.V4L2_CID_MPEG_VIDEO_DEC_CONCEAL_COLOR,
    mpeg_video_intra_refresh_period = cv4l2.V4L2_CID_MPEG_VIDEO_INTRA_REFRESH_PERIOD,
    mpeg_video_intra_refresh_period_type = cv4l2.V4L2_CID_MPEG_VIDEO_INTRA_REFRESH_PERIOD_TYPE,
    mpeg_video_mpeg2_level = cv4l2.V4L2_CID_MPEG_VIDEO_MPEG2_LEVEL,
    mpeg_video_mpeg2_profile = cv4l2.V4L2_CID_MPEG_VIDEO_MPEG2_PROFILE,
    fwht_i_frame_qp = cv4l2.V4L2_CID_FWHT_I_FRAME_QP,
    fwht_p_frame_qp = cv4l2.V4L2_CID_FWHT_P_FRAME_QP,
    mpeg_video_h263_i_frame_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H263_I_FRAME_QP,
    mpeg_video_h263_p_frame_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H263_P_FRAME_QP,
    mpeg_video_h263_b_frame_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H263_B_FRAME_QP,
    mpeg_video_h263_min_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H263_MIN_QP,
    mpeg_video_h263_max_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H263_MAX_QP,
    mpeg_video_h264_i_frame_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H264_I_FRAME_QP,
    mpeg_video_h264_p_frame_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H264_P_FRAME_QP,
    mpeg_video_h264_b_frame_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H264_B_FRAME_QP,
    mpeg_video_h264_min_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H264_MIN_QP,
    mpeg_video_h264_max_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H264_MAX_QP,
    mpeg_video_h264_8x8_transform = cv4l2.V4L2_CID_MPEG_VIDEO_H264_8X8_TRANSFORM,
    mpeg_video_h264_cpb_size = cv4l2.V4L2_CID_MPEG_VIDEO_H264_CPB_SIZE,
    mpeg_video_h264_entropy_mode = cv4l2.V4L2_CID_MPEG_VIDEO_H264_ENTROPY_MODE,
    mpeg_video_h264_i_period = cv4l2.V4L2_CID_MPEG_VIDEO_H264_I_PERIOD,
    mpeg_video_h264_level = cv4l2.V4L2_CID_MPEG_VIDEO_H264_LEVEL,
    mpeg_video_h264_loop_filter_alpha = cv4l2.V4L2_CID_MPEG_VIDEO_H264_LOOP_FILTER_ALPHA,
    mpeg_video_h264_loop_filter_beta = cv4l2.V4L2_CID_MPEG_VIDEO_H264_LOOP_FILTER_BETA,
    mpeg_video_h264_loop_filter_mode = cv4l2.V4L2_CID_MPEG_VIDEO_H264_LOOP_FILTER_MODE,
    mpeg_video_h264_profile = cv4l2.V4L2_CID_MPEG_VIDEO_H264_PROFILE,
    mpeg_video_h264_vui_ext_sar_height = cv4l2.V4L2_CID_MPEG_VIDEO_H264_VUI_EXT_SAR_HEIGHT,
    mpeg_video_h264_vui_ext_sar_width = cv4l2.V4L2_CID_MPEG_VIDEO_H264_VUI_EXT_SAR_WIDTH,
    mpeg_video_h264_vui_sar_enable = cv4l2.V4L2_CID_MPEG_VIDEO_H264_VUI_SAR_ENABLE,
    mpeg_video_h264_vui_sar_idc = cv4l2.V4L2_CID_MPEG_VIDEO_H264_VUI_SAR_IDC,
    mpeg_video_h264_sei_frame_packing = cv4l2.V4L2_CID_MPEG_VIDEO_H264_SEI_FRAME_PACKING,
    mpeg_video_h264_sei_fp_current_frame_0 = cv4l2.V4L2_CID_MPEG_VIDEO_H264_SEI_FP_CURRENT_FRAME_0,
    mpeg_video_h264_sei_fp_arrangement_type = cv4l2.V4L2_CID_MPEG_VIDEO_H264_SEI_FP_ARRANGEMENT_TYPE,
    mpeg_video_h264_fmo = cv4l2.V4L2_CID_MPEG_VIDEO_H264_FMO,
    mpeg_video_h264_fmo_map_type = cv4l2.V4L2_CID_MPEG_VIDEO_H264_FMO_MAP_TYPE,
    mpeg_video_h264_fmo_slice_group = cv4l2.V4L2_CID_MPEG_VIDEO_H264_FMO_SLICE_GROUP,
    mpeg_video_h264_fmo_change_direction = cv4l2.V4L2_CID_MPEG_VIDEO_H264_FMO_CHANGE_DIRECTION,
    mpeg_video_h264_fmo_change_rate = cv4l2.V4L2_CID_MPEG_VIDEO_H264_FMO_CHANGE_RATE,
    mpeg_video_h264_fmo_run_length = cv4l2.V4L2_CID_MPEG_VIDEO_H264_FMO_RUN_LENGTH,
    mpeg_video_h264_aso = cv4l2.V4L2_CID_MPEG_VIDEO_H264_ASO,
    mpeg_video_h264_aso_slice_order = cv4l2.V4L2_CID_MPEG_VIDEO_H264_ASO_SLICE_ORDER,
    mpeg_video_h264_hierarchical_coding = cv4l2.V4L2_CID_MPEG_VIDEO_H264_HIERARCHICAL_CODING,
    mpeg_video_h264_hierarchical_coding_type = cv4l2.V4L2_CID_MPEG_VIDEO_H264_HIERARCHICAL_CODING_TYPE,
    mpeg_video_h264_hierarchical_coding_layer = cv4l2.V4L2_CID_MPEG_VIDEO_H264_HIERARCHICAL_CODING_LAYER,
    mpeg_video_h264_hierarchical_coding_layer_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H264_HIERARCHICAL_CODING_LAYER_QP,
    mpeg_video_h264_constrained_intra_prediction = cv4l2.V4L2_CID_MPEG_VIDEO_H264_CONSTRAINED_INTRA_PREDICTION,
    mpeg_video_h264_chroma_qp_index_offset = cv4l2.V4L2_CID_MPEG_VIDEO_H264_CHROMA_QP_INDEX_OFFSET,
    mpeg_video_h264_i_frame_min_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H264_I_FRAME_MIN_QP,
    mpeg_video_h264_i_frame_max_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H264_I_FRAME_MAX_QP,
    mpeg_video_h264_p_frame_min_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H264_P_FRAME_MIN_QP,
    mpeg_video_h264_p_frame_max_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H264_P_FRAME_MAX_QP,
    mpeg_video_h264_b_frame_min_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H264_B_FRAME_MIN_QP,
    mpeg_video_h264_b_frame_max_qp = cv4l2.V4L2_CID_MPEG_VIDEO_H264_B_FRAME_MAX_QP,
    mpeg_video_h264_hier_coding_l0_br = cv4l2.V4L2_CID_MPEG_VIDEO_H264_HIER_CODING_L0_BR,
    mpeg_video_h264_hier_coding_l1_br = cv4l2.V4L2_CID_MPEG_VIDEO_H264_HIER_CODING_L1_BR,
    mpeg_video_h264_hier_coding_l2_br = cv4l2.V4L2_CID_MPEG_VIDEO_H264_HIER_CODING_L2_BR,
    mpeg_video_h264_hier_coding_l3_br = cv4l2.V4L2_CID_MPEG_VIDEO_H264_HIER_CODING_L3_BR,
    mpeg_video_h264_hier_coding_l4_br = cv4l2.V4L2_CID_MPEG_VIDEO_H264_HIER_CODING_L4_BR,
    mpeg_video_h264_hier_coding_l5_br = cv4l2.V4L2_CID_MPEG_VIDEO_H264_HIER_CODING_L5_BR,
    mpeg_video_h264_hier_coding_l6_br = cv4l2.V4L2_CID_MPEG_VIDEO_H264_HIER_CODING_L6_BR,
    mpeg_video_mpeg4_i_frame_qp = cv4l2.V4L2_CID_MPEG_VIDEO_MPEG4_I_FRAME_QP,
    mpeg_video_mpeg4_p_frame_qp = cv4l2.V4L2_CID_MPEG_VIDEO_MPEG4_P_FRAME_QP,
    mpeg_video_mpeg4_b_frame_qp = cv4l2.V4L2_CID_MPEG_VIDEO_MPEG4_B_FRAME_QP,
    mpeg_video_mpeg4_min_qp = cv4l2.V4L2_CID_MPEG_VIDEO_MPEG4_MIN_QP,
    mpeg_video_mpeg4_max_qp = cv4l2.V4L2_CID_MPEG_VIDEO_MPEG4_MAX_QP,
    mpeg_video_mpeg4_level = cv4l2.V4L2_CID_MPEG_VIDEO_MPEG4_LEVEL,
    mpeg_video_mpeg4_profile = cv4l2.V4L2_CID_MPEG_VIDEO_MPEG4_PROFILE,
    mpeg_video_mpeg4_qpel = cv4l2.V4L2_CID_MPEG_VIDEO_MPEG4_QPEL,
    mpeg_video_vpx_num_partitions = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_NUM_PARTITIONS,
    mpeg_video_vpx_imd_disable_4x4 = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_IMD_DISABLE_4X4,
    mpeg_video_vpx_num_ref_frames = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_NUM_REF_FRAMES,
    mpeg_video_vpx_filter_level = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_FILTER_LEVEL,
    mpeg_video_vpx_filter_sharpness = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_FILTER_SHARPNESS,
    mpeg_video_vpx_golden_frame_ref_period = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_GOLDEN_FRAME_REF_PERIOD,
    mpeg_video_vpx_golden_frame_sel = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_GOLDEN_FRAME_SEL,
    mpeg_video_vpx_min_qp = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_MIN_QP,
    mpeg_video_vpx_max_qp = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_MAX_QP,
    mpeg_video_vpx_i_frame_qp = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_I_FRAME_QP,
    mpeg_video_vpx_p_frame_qp = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_P_FRAME_QP,
    mpeg_video_vp8_profile = cv4l2.V4L2_CID_MPEG_VIDEO_VP8_PROFILE,
    mpeg_video_vpx_profile = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_PROFILE,
    mpeg_video_vp9_profile = cv4l2.V4L2_CID_MPEG_VIDEO_VP9_PROFILE,
    mpeg_video_vp9_level = cv4l2.V4L2_CID_MPEG_VIDEO_VP9_LEVEL,
    mpeg_video_hevc_min_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_MIN_QP,
    mpeg_video_hevc_max_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_MAX_QP,
    mpeg_video_hevc_i_frame_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_I_FRAME_QP,
    mpeg_video_hevc_p_frame_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_P_FRAME_QP,
    mpeg_video_hevc_b_frame_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_B_FRAME_QP,
    mpeg_video_hevc_hier_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_QP,
    mpeg_video_hevc_hier_coding_type = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_TYPE,
    mpeg_video_hevc_hier_coding_layer = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_LAYER,
    mpeg_video_hevc_hier_coding_l0_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L0_QP,
    mpeg_video_hevc_hier_coding_l1_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L1_QP,
    mpeg_video_hevc_hier_coding_l2_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L2_QP,
    mpeg_video_hevc_hier_coding_l3_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L3_QP,
    mpeg_video_hevc_hier_coding_l4_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L4_QP,
    mpeg_video_hevc_hier_coding_l5_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L5_QP,
    mpeg_video_hevc_hier_coding_l6_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L6_QP,
    mpeg_video_hevc_profile = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_PROFILE,
    mpeg_video_hevc_level = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_LEVEL,
    mpeg_video_hevc_frame_rate_resolution = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_FRAME_RATE_RESOLUTION,
    mpeg_video_hevc_tier = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_TIER,
    mpeg_video_hevc_max_partition_depth = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_MAX_PARTITION_DEPTH,
    mpeg_video_hevc_loop_filter_mode = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_LOOP_FILTER_MODE,
    mpeg_video_hevc_lf_beta_offset_div2 = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_LF_BETA_OFFSET_DIV2,
    mpeg_video_hevc_lf_tc_offset_div2 = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_LF_TC_OFFSET_DIV2,
    mpeg_video_hevc_refresh_type = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_REFRESH_TYPE,
    mpeg_video_hevc_refresh_period = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_REFRESH_PERIOD,
    mpeg_video_hevc_lossless_cu = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_LOSSLESS_CU,
    mpeg_video_hevc_const_intra_pred = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_CONST_INTRA_PRED,
    mpeg_video_hevc_wavefront = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_WAVEFRONT,
    mpeg_video_hevc_general_pb = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_GENERAL_PB,
    mpeg_video_hevc_temporal_id = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_TEMPORAL_ID,
    mpeg_video_hevc_strong_smoothing = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_STRONG_SMOOTHING,
    mpeg_video_hevc_max_num_merge_mv_minus1 = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_MAX_NUM_MERGE_MV_MINUS1,
    mpeg_video_hevc_intra_pu_split = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_INTRA_PU_SPLIT,
    mpeg_video_hevc_tmv_prediction = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_TMV_PREDICTION,
    mpeg_video_hevc_without_startcode = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_WITHOUT_STARTCODE,
    mpeg_video_hevc_size_of_length_field = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_SIZE_OF_LENGTH_FIELD,
    mpeg_video_hevc_hier_coding_l0_br = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L0_BR,
    mpeg_video_hevc_hier_coding_l1_br = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L1_BR,
    mpeg_video_hevc_hier_coding_l2_br = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L2_BR,
    mpeg_video_hevc_hier_coding_l3_br = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L3_BR,
    mpeg_video_hevc_hier_coding_l4_br = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L4_BR,
    mpeg_video_hevc_hier_coding_l5_br = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L5_BR,
    mpeg_video_hevc_hier_coding_l6_br = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L6_BR,
    mpeg_video_ref_number_for_pframes = cv4l2.V4L2_CID_MPEG_VIDEO_REF_NUMBER_FOR_PFRAMES,
    mpeg_video_prepend_spspps_to_idr = cv4l2.V4L2_CID_MPEG_VIDEO_PREPEND_SPSPPS_TO_IDR,
    mpeg_video_constant_quality = cv4l2.V4L2_CID_MPEG_VIDEO_CONSTANT_QUALITY,
    mpeg_video_frame_skip_mode = cv4l2.V4L2_CID_MPEG_VIDEO_FRAME_SKIP_MODE,
    mpeg_video_hevc_i_frame_min_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_I_FRAME_MIN_QP,
    mpeg_video_hevc_i_frame_max_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_I_FRAME_MAX_QP,
    mpeg_video_hevc_p_frame_min_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_P_FRAME_MIN_QP,
    mpeg_video_hevc_p_frame_max_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_P_FRAME_MAX_QP,
    mpeg_video_hevc_b_frame_min_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_B_FRAME_MIN_QP,
    mpeg_video_hevc_b_frame_max_qp = cv4l2.V4L2_CID_MPEG_VIDEO_HEVC_B_FRAME_MAX_QP,
    mpeg_video_dec_display_delay = cv4l2.V4L2_CID_MPEG_VIDEO_DEC_DISPLAY_DELAY,
    mpeg_video_dec_display_delay_enable = cv4l2.V4L2_CID_MPEG_VIDEO_DEC_DISPLAY_DELAY_ENABLE,
    mpeg_video_av1_profile = cv4l2.V4L2_CID_MPEG_VIDEO_AV1_PROFILE,
    mpeg_video_av1_level = cv4l2.V4L2_CID_MPEG_VIDEO_AV1_LEVEL,
    codec_cx2341x_base = cv4l2.V4L2_CID_CODEC_CX2341X_BASE,
    mpeg_cx2341x_video_spatial_filter_mode = cv4l2.V4L2_CID_MPEG_CX2341X_VIDEO_SPATIAL_FILTER_MODE,
    mpeg_cx2341x_video_spatial_filter = cv4l2.V4L2_CID_MPEG_CX2341X_VIDEO_SPATIAL_FILTER,
    mpeg_cx2341x_video_luma_spatial_filter_type = cv4l2.V4L2_CID_MPEG_CX2341X_VIDEO_LUMA_SPATIAL_FILTER_TYPE,
    mpeg_cx2341x_video_chroma_spatial_filter_type = cv4l2.V4L2_CID_MPEG_CX2341X_VIDEO_CHROMA_SPATIAL_FILTER_TYPE,
    mpeg_cx2341x_video_temporal_filter_mode = cv4l2.V4L2_CID_MPEG_CX2341X_VIDEO_TEMPORAL_FILTER_MODE,
    mpeg_cx2341x_video_temporal_filter = cv4l2.V4L2_CID_MPEG_CX2341X_VIDEO_TEMPORAL_FILTER,
    mpeg_cx2341x_video_median_filter_type = cv4l2.V4L2_CID_MPEG_CX2341X_VIDEO_MEDIAN_FILTER_TYPE,
    mpeg_cx2341x_video_luma_median_filter_bottom = cv4l2.V4L2_CID_MPEG_CX2341X_VIDEO_LUMA_MEDIAN_FILTER_BOTTOM,
    mpeg_cx2341x_video_luma_median_filter_top = cv4l2.V4L2_CID_MPEG_CX2341X_VIDEO_LUMA_MEDIAN_FILTER_TOP,
    mpeg_cx2341x_video_chroma_median_filter_bottom = cv4l2.V4L2_CID_MPEG_CX2341X_VIDEO_CHROMA_MEDIAN_FILTER_BOTTOM,
    mpeg_cx2341x_video_chroma_median_filter_top = cv4l2.V4L2_CID_MPEG_CX2341X_VIDEO_CHROMA_MEDIAN_FILTER_TOP,
    mpeg_cx2341x_stream_insert_nav_packets = cv4l2.V4L2_CID_MPEG_CX2341X_STREAM_INSERT_NAV_PACKETS,
    codec_mfc51_base = cv4l2.V4L2_CID_CODEC_MFC51_BASE,
    mpeg_mfc51_video_decoder_h264_display_delay = cv4l2.V4L2_CID_MPEG_MFC51_VIDEO_DECODER_H264_DISPLAY_DELAY,
    mpeg_mfc51_video_decoder_h264_display_delay_enable = cv4l2.V4L2_CID_MPEG_MFC51_VIDEO_DECODER_H264_DISPLAY_DELAY_ENABLE,
    mpeg_mfc51_video_frame_skip_mode = cv4l2.V4L2_CID_MPEG_MFC51_VIDEO_FRAME_SKIP_MODE,
    mpeg_mfc51_video_force_frame_type = cv4l2.V4L2_CID_MPEG_MFC51_VIDEO_FORCE_FRAME_TYPE,
    mpeg_mfc51_video_padding = cv4l2.V4L2_CID_MPEG_MFC51_VIDEO_PADDING,
    mpeg_mfc51_video_padding_yuv = cv4l2.V4L2_CID_MPEG_MFC51_VIDEO_PADDING_YUV,
    mpeg_mfc51_video_rc_fixed_target_bit = cv4l2.V4L2_CID_MPEG_MFC51_VIDEO_RC_FIXED_TARGET_BIT,
    mpeg_mfc51_video_rc_reaction_coeff = cv4l2.V4L2_CID_MPEG_MFC51_VIDEO_RC_REACTION_COEFF,
    mpeg_mfc51_video_h264_adaptive_rc_activity = cv4l2.V4L2_CID_MPEG_MFC51_VIDEO_H264_ADAPTIVE_RC_ACTIVITY,
    mpeg_mfc51_video_h264_adaptive_rc_dark = cv4l2.V4L2_CID_MPEG_MFC51_VIDEO_H264_ADAPTIVE_RC_DARK,
    mpeg_mfc51_video_h264_adaptive_rc_smooth = cv4l2.V4L2_CID_MPEG_MFC51_VIDEO_H264_ADAPTIVE_RC_SMOOTH,
    mpeg_mfc51_video_h264_adaptive_rc_static = cv4l2.V4L2_CID_MPEG_MFC51_VIDEO_H264_ADAPTIVE_RC_STATIC,
    mpeg_mfc51_video_h264_num_ref_pic_for_p = cv4l2.V4L2_CID_MPEG_MFC51_VIDEO_H264_NUM_REF_PIC_FOR_P,
    camera_class_base = cv4l2.V4L2_CID_CAMERA_CLASS_BASE,
    camera_class = cv4l2.V4L2_CID_CAMERA_CLASS,
    exposure_auto = cv4l2.V4L2_CID_EXPOSURE_AUTO,
    exposure_absolute = cv4l2.V4L2_CID_EXPOSURE_ABSOLUTE,
    exposure_auto_priority = cv4l2.V4L2_CID_EXPOSURE_AUTO_PRIORITY,
    pan_relative = cv4l2.V4L2_CID_PAN_RELATIVE,
    tilt_relative = cv4l2.V4L2_CID_TILT_RELATIVE,
    pan_reset = cv4l2.V4L2_CID_PAN_RESET,
    tilt_reset = cv4l2.V4L2_CID_TILT_RESET,
    pan_absolute = cv4l2.V4L2_CID_PAN_ABSOLUTE,
    tilt_absolute = cv4l2.V4L2_CID_TILT_ABSOLUTE,
    focus_absolute = cv4l2.V4L2_CID_FOCUS_ABSOLUTE,
    focus_relative = cv4l2.V4L2_CID_FOCUS_RELATIVE,
    focus_auto = cv4l2.V4L2_CID_FOCUS_AUTO,
    zoom_absolute = cv4l2.V4L2_CID_ZOOM_ABSOLUTE,
    zoom_relative = cv4l2.V4L2_CID_ZOOM_RELATIVE,
    zoom_continuous = cv4l2.V4L2_CID_ZOOM_CONTINUOUS,
    privacy = cv4l2.V4L2_CID_PRIVACY,
    iris_absolute = cv4l2.V4L2_CID_IRIS_ABSOLUTE,
    iris_relative = cv4l2.V4L2_CID_IRIS_RELATIVE,
    auto_exposure_bias = cv4l2.V4L2_CID_AUTO_EXPOSURE_BIAS,
    auto_n_preset_white_balance = cv4l2.V4L2_CID_AUTO_N_PRESET_WHITE_BALANCE,
    wide_dynamic_range = cv4l2.V4L2_CID_WIDE_DYNAMIC_RANGE,
    image_stabilization = cv4l2.V4L2_CID_IMAGE_STABILIZATION,
    iso_sensitivity = cv4l2.V4L2_CID_ISO_SENSITIVITY,
    iso_sensitivity_auto = cv4l2.V4L2_CID_ISO_SENSITIVITY_AUTO,
    exposure_metering = cv4l2.V4L2_CID_EXPOSURE_METERING,
    scene_mode = cv4l2.V4L2_CID_SCENE_MODE,
    _3a_lock = cv4l2.V4L2_CID_3A_LOCK,
    auto_focus_start = cv4l2.V4L2_CID_AUTO_FOCUS_START,
    auto_focus_stop = cv4l2.V4L2_CID_AUTO_FOCUS_STOP,
    auto_focus_status = cv4l2.V4L2_CID_AUTO_FOCUS_STATUS,
    auto_focus_range = cv4l2.V4L2_CID_AUTO_FOCUS_RANGE,
    pan_speed = cv4l2.V4L2_CID_PAN_SPEED,
    tilt_speed = cv4l2.V4L2_CID_TILT_SPEED,
    camera_orientation = cv4l2.V4L2_CID_CAMERA_ORIENTATION,
    camera_sensor_rotation = cv4l2.V4L2_CID_CAMERA_SENSOR_ROTATION,
    hdr_sensor_mode = cv4l2.V4L2_CID_HDR_SENSOR_MODE,
    fm_tx_class_base = cv4l2.V4L2_CID_FM_TX_CLASS_BASE,
    fm_tx_class = cv4l2.V4L2_CID_FM_TX_CLASS,
    rds_tx_deviation = cv4l2.V4L2_CID_RDS_TX_DEVIATION,
    rds_tx_pi = cv4l2.V4L2_CID_RDS_TX_PI,
    rds_tx_pty = cv4l2.V4L2_CID_RDS_TX_PTY,
    rds_tx_ps_name = cv4l2.V4L2_CID_RDS_TX_PS_NAME,
    rds_tx_radio_text = cv4l2.V4L2_CID_RDS_TX_RADIO_TEXT,
    rds_tx_mono_stereo = cv4l2.V4L2_CID_RDS_TX_MONO_STEREO,
    rds_tx_artificial_head = cv4l2.V4L2_CID_RDS_TX_ARTIFICIAL_HEAD,
    rds_tx_compressed = cv4l2.V4L2_CID_RDS_TX_COMPRESSED,
    rds_tx_dynamic_pty = cv4l2.V4L2_CID_RDS_TX_DYNAMIC_PTY,
    rds_tx_traffic_announcement = cv4l2.V4L2_CID_RDS_TX_TRAFFIC_ANNOUNCEMENT,
    rds_tx_traffic_program = cv4l2.V4L2_CID_RDS_TX_TRAFFIC_PROGRAM,
    rds_tx_music_speech = cv4l2.V4L2_CID_RDS_TX_MUSIC_SPEECH,
    rds_tx_alt_freqs_enable = cv4l2.V4L2_CID_RDS_TX_ALT_FREQS_ENABLE,
    rds_tx_alt_freqs = cv4l2.V4L2_CID_RDS_TX_ALT_FREQS,
    audio_limiter_enabled = cv4l2.V4L2_CID_AUDIO_LIMITER_ENABLED,
    audio_limiter_release_time = cv4l2.V4L2_CID_AUDIO_LIMITER_RELEASE_TIME,
    audio_limiter_deviation = cv4l2.V4L2_CID_AUDIO_LIMITER_DEVIATION,
    audio_compression_enabled = cv4l2.V4L2_CID_AUDIO_COMPRESSION_ENABLED,
    audio_compression_gain = cv4l2.V4L2_CID_AUDIO_COMPRESSION_GAIN,
    audio_compression_threshold = cv4l2.V4L2_CID_AUDIO_COMPRESSION_THRESHOLD,
    audio_compression_attack_time = cv4l2.V4L2_CID_AUDIO_COMPRESSION_ATTACK_TIME,
    audio_compression_release_time = cv4l2.V4L2_CID_AUDIO_COMPRESSION_RELEASE_TIME,
    pilot_tone_enabled = cv4l2.V4L2_CID_PILOT_TONE_ENABLED,
    pilot_tone_deviation = cv4l2.V4L2_CID_PILOT_TONE_DEVIATION,
    pilot_tone_frequency = cv4l2.V4L2_CID_PILOT_TONE_FREQUENCY,
    tune_preemphasis = cv4l2.V4L2_CID_TUNE_PREEMPHASIS,
    tune_power_level = cv4l2.V4L2_CID_TUNE_POWER_LEVEL,
    tune_antenna_capacitor = cv4l2.V4L2_CID_TUNE_ANTENNA_CAPACITOR,
    flash_class_base = cv4l2.V4L2_CID_FLASH_CLASS_BASE,
    flash_class = cv4l2.V4L2_CID_FLASH_CLASS,
    flash_led_mode = cv4l2.V4L2_CID_FLASH_LED_MODE,
    flash_strobe_source = cv4l2.V4L2_CID_FLASH_STROBE_SOURCE,
    flash_strobe = cv4l2.V4L2_CID_FLASH_STROBE,
    flash_strobe_stop = cv4l2.V4L2_CID_FLASH_STROBE_STOP,
    flash_strobe_status = cv4l2.V4L2_CID_FLASH_STROBE_STATUS,
    flash_timeout = cv4l2.V4L2_CID_FLASH_TIMEOUT,
    flash_intensity = cv4l2.V4L2_CID_FLASH_INTENSITY,
    flash_torch_intensity = cv4l2.V4L2_CID_FLASH_TORCH_INTENSITY,
    flash_indicator_intensity = cv4l2.V4L2_CID_FLASH_INDICATOR_INTENSITY,
    flash_fault = cv4l2.V4L2_CID_FLASH_FAULT,
    flash_charge = cv4l2.V4L2_CID_FLASH_CHARGE,
    flash_ready = cv4l2.V4L2_CID_FLASH_READY,
    jpeg_class_base = cv4l2.V4L2_CID_JPEG_CLASS_BASE,
    jpeg_class = cv4l2.V4L2_CID_JPEG_CLASS,
    jpeg_chroma_subsampling = cv4l2.V4L2_CID_JPEG_CHROMA_SUBSAMPLING,
    jpeg_restart_interval = cv4l2.V4L2_CID_JPEG_RESTART_INTERVAL,
    jpeg_compression_quality = cv4l2.V4L2_CID_JPEG_COMPRESSION_QUALITY,
    jpeg_active_marker = cv4l2.V4L2_CID_JPEG_ACTIVE_MARKER,
    image_source_class_base = cv4l2.V4L2_CID_IMAGE_SOURCE_CLASS_BASE,
    image_source_class = cv4l2.V4L2_CID_IMAGE_SOURCE_CLASS,
    vblank = cv4l2.V4L2_CID_VBLANK,
    hblank = cv4l2.V4L2_CID_HBLANK,
    analogue_gain = cv4l2.V4L2_CID_ANALOGUE_GAIN,
    test_pattern_red = cv4l2.V4L2_CID_TEST_PATTERN_RED,
    test_pattern_greenr = cv4l2.V4L2_CID_TEST_PATTERN_GREENR,
    test_pattern_blue = cv4l2.V4L2_CID_TEST_PATTERN_BLUE,
    test_pattern_greenb = cv4l2.V4L2_CID_TEST_PATTERN_GREENB,
    unit_cell_size = cv4l2.V4L2_CID_UNIT_CELL_SIZE,
    notify_gains = cv4l2.V4L2_CID_NOTIFY_GAINS,
    image_proc_class_base = cv4l2.V4L2_CID_IMAGE_PROC_CLASS_BASE,
    image_proc_class = cv4l2.V4L2_CID_IMAGE_PROC_CLASS,
    link_freq = cv4l2.V4L2_CID_LINK_FREQ,
    pixel_rate = cv4l2.V4L2_CID_PIXEL_RATE,
    test_pattern = cv4l2.V4L2_CID_TEST_PATTERN,
    deinterlacing_mode = cv4l2.V4L2_CID_DEINTERLACING_MODE,
    digital_gain = cv4l2.V4L2_CID_DIGITAL_GAIN,
    dv_class_base = cv4l2.V4L2_CID_DV_CLASS_BASE,
    dv_class = cv4l2.V4L2_CID_DV_CLASS,
    dv_tx_hotplug = cv4l2.V4L2_CID_DV_TX_HOTPLUG,
    dv_tx_rxsense = cv4l2.V4L2_CID_DV_TX_RXSENSE,
    dv_tx_edid_present = cv4l2.V4L2_CID_DV_TX_EDID_PRESENT,
    dv_tx_mode = cv4l2.V4L2_CID_DV_TX_MODE,
    dv_tx_rgb_range = cv4l2.V4L2_CID_DV_TX_RGB_RANGE,
    dv_tx_it_content_type = cv4l2.V4L2_CID_DV_TX_IT_CONTENT_TYPE,
    dv_rx_power_present = cv4l2.V4L2_CID_DV_RX_POWER_PRESENT,
    dv_rx_rgb_range = cv4l2.V4L2_CID_DV_RX_RGB_RANGE,
    dv_rx_it_content_type = cv4l2.V4L2_CID_DV_RX_IT_CONTENT_TYPE,
    fm_rx_class_base = cv4l2.V4L2_CID_FM_RX_CLASS_BASE,
    fm_rx_class = cv4l2.V4L2_CID_FM_RX_CLASS,
    tune_deemphasis = cv4l2.V4L2_CID_TUNE_DEEMPHASIS,
    rds_reception = cv4l2.V4L2_CID_RDS_RECEPTION,
    rds_rx_pty = cv4l2.V4L2_CID_RDS_RX_PTY,
    rds_rx_ps_name = cv4l2.V4L2_CID_RDS_RX_PS_NAME,
    rds_rx_radio_text = cv4l2.V4L2_CID_RDS_RX_RADIO_TEXT,
    rds_rx_traffic_announcement = cv4l2.V4L2_CID_RDS_RX_TRAFFIC_ANNOUNCEMENT,
    rds_rx_traffic_program = cv4l2.V4L2_CID_RDS_RX_TRAFFIC_PROGRAM,
    rds_rx_music_speech = cv4l2.V4L2_CID_RDS_RX_MUSIC_SPEECH,
    rf_tuner_class_base = cv4l2.V4L2_CID_RF_TUNER_CLASS_BASE,
    rf_tuner_class = cv4l2.V4L2_CID_RF_TUNER_CLASS,
    rf_tuner_bandwidth_auto = cv4l2.V4L2_CID_RF_TUNER_BANDWIDTH_AUTO,
    rf_tuner_bandwidth = cv4l2.V4L2_CID_RF_TUNER_BANDWIDTH,
    rf_tuner_rf_gain = cv4l2.V4L2_CID_RF_TUNER_RF_GAIN,
    rf_tuner_lna_gain_auto = cv4l2.V4L2_CID_RF_TUNER_LNA_GAIN_AUTO,
    rf_tuner_lna_gain = cv4l2.V4L2_CID_RF_TUNER_LNA_GAIN,
    rf_tuner_mixer_gain_auto = cv4l2.V4L2_CID_RF_TUNER_MIXER_GAIN_AUTO,
    rf_tuner_mixer_gain = cv4l2.V4L2_CID_RF_TUNER_MIXER_GAIN,
    rf_tuner_if_gain_auto = cv4l2.V4L2_CID_RF_TUNER_IF_GAIN_AUTO,
    rf_tuner_if_gain = cv4l2.V4L2_CID_RF_TUNER_IF_GAIN,
    rf_tuner_pll_lock = cv4l2.V4L2_CID_RF_TUNER_PLL_LOCK,
    detect_class_base = cv4l2.V4L2_CID_DETECT_CLASS_BASE,
    detect_class = cv4l2.V4L2_CID_DETECT_CLASS,
    detect_md_mode = cv4l2.V4L2_CID_DETECT_MD_MODE,
    detect_md_global_threshold = cv4l2.V4L2_CID_DETECT_MD_GLOBAL_THRESHOLD,
    detect_md_threshold_grid = cv4l2.V4L2_CID_DETECT_MD_THRESHOLD_GRID,
    detect_md_region_grid = cv4l2.V4L2_CID_DETECT_MD_REGION_GRID,
    codec_stateless_base = cv4l2.V4L2_CID_CODEC_STATELESS_BASE,
    codec_stateless_class = cv4l2.V4L2_CID_CODEC_STATELESS_CLASS,
    stateless_h264_decode_mode = cv4l2.V4L2_CID_STATELESS_H264_DECODE_MODE,
    stateless_h264_start_code = cv4l2.V4L2_CID_STATELESS_H264_START_CODE,
    stateless_h264_sps = cv4l2.V4L2_CID_STATELESS_H264_SPS,
    stateless_h264_pps = cv4l2.V4L2_CID_STATELESS_H264_PPS,
    stateless_h264_scaling_matrix = cv4l2.V4L2_CID_STATELESS_H264_SCALING_MATRIX,
    stateless_h264_pred_weights = cv4l2.V4L2_CID_STATELESS_H264_PRED_WEIGHTS,
    stateless_h264_slice_params = cv4l2.V4L2_CID_STATELESS_H264_SLICE_PARAMS,
    stateless_h264_decode_params = cv4l2.V4L2_CID_STATELESS_H264_DECODE_PARAMS,
    stateless_fwht_params = cv4l2.V4L2_CID_STATELESS_FWHT_PARAMS,
    stateless_vp8_frame = cv4l2.V4L2_CID_STATELESS_VP8_FRAME,
    stateless_mpeg2_sequence = cv4l2.V4L2_CID_STATELESS_MPEG2_SEQUENCE,
    stateless_mpeg2_picture = cv4l2.V4L2_CID_STATELESS_MPEG2_PICTURE,
    stateless_mpeg2_quantisation = cv4l2.V4L2_CID_STATELESS_MPEG2_QUANTISATION,
    stateless_hevc_sps = cv4l2.V4L2_CID_STATELESS_HEVC_SPS,
    stateless_hevc_pps = cv4l2.V4L2_CID_STATELESS_HEVC_PPS,
    stateless_hevc_slice_params = cv4l2.V4L2_CID_STATELESS_HEVC_SLICE_PARAMS,
    stateless_hevc_scaling_matrix = cv4l2.V4L2_CID_STATELESS_HEVC_SCALING_MATRIX,
    stateless_hevc_decode_params = cv4l2.V4L2_CID_STATELESS_HEVC_DECODE_PARAMS,
    stateless_hevc_decode_mode = cv4l2.V4L2_CID_STATELESS_HEVC_DECODE_MODE,
    stateless_hevc_start_code = cv4l2.V4L2_CID_STATELESS_HEVC_START_CODE,
    stateless_hevc_entry_point_offsets = cv4l2.V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS,
    colorimetry_class_base = cv4l2.V4L2_CID_COLORIMETRY_CLASS_BASE,
    colorimetry_class = cv4l2.V4L2_CID_COLORIMETRY_CLASS,
    colorimetry_hdr10_cll_info = cv4l2.V4L2_CID_COLORIMETRY_HDR10_CLL_INFO,
    colorimetry_hdr10_mastering_display = cv4l2.V4L2_CID_COLORIMETRY_HDR10_MASTERING_DISPLAY,
    stateless_vp9_frame = cv4l2.V4L2_CID_STATELESS_VP9_FRAME,
    stateless_vp9_compressed_hdr = cv4l2.V4L2_CID_STATELESS_VP9_COMPRESSED_HDR,
    stateless_av1_sequence = cv4l2.V4L2_CID_STATELESS_AV1_SEQUENCE,
    stateless_av1_tile_group_entry = cv4l2.V4L2_CID_STATELESS_AV1_TILE_GROUP_ENTRY,
    stateless_av1_frame = cv4l2.V4L2_CID_STATELESS_AV1_FRAME,
    stateless_av1_film_grain = cv4l2.V4L2_CID_STATELESS_AV1_FILM_GRAIN,
    mpeg_class = cv4l2.V4L2_CID_MPEG_CLASS,
    mpeg_base = cv4l2.V4L2_CID_MPEG_BASE,
    mpeg_cx2341x_base = cv4l2.V4L2_CID_MPEG_CX2341X_BASE,
    mpeg_mfc51_base = cv4l2.V4L2_CID_MPEG_MFC51_BASE,
    max_ctrls = cv4l2.V4L2_CID_MAX_CTRLS,
};

pub const PixelFmt = enum(u32) {
    rgb332 = cv4l2.V4L2_PIX_FMT_RGB332,
    rgb444 = cv4l2.V4L2_PIX_FMT_RGB444,
    argb444 = cv4l2.V4L2_PIX_FMT_ARGB444,
    xrgb444 = cv4l2.V4L2_PIX_FMT_XRGB444,
    rgba444 = cv4l2.V4L2_PIX_FMT_RGBA444,
    rgbx444 = cv4l2.V4L2_PIX_FMT_RGBX444,
    abgr444 = cv4l2.V4L2_PIX_FMT_ABGR444,
    xbgr444 = cv4l2.V4L2_PIX_FMT_XBGR444,
    bgra444 = cv4l2.V4L2_PIX_FMT_BGRA444,
    bgrx444 = cv4l2.V4L2_PIX_FMT_BGRX444,
    rgb555 = cv4l2.V4L2_PIX_FMT_RGB555,
    argb555 = cv4l2.V4L2_PIX_FMT_ARGB555,
    xrgb555 = cv4l2.V4L2_PIX_FMT_XRGB555,
    rgba555 = cv4l2.V4L2_PIX_FMT_RGBA555,
    rgbx555 = cv4l2.V4L2_PIX_FMT_RGBX555,
    abgr555 = cv4l2.V4L2_PIX_FMT_ABGR555,
    xbgr555 = cv4l2.V4L2_PIX_FMT_XBGR555,
    bgra555 = cv4l2.V4L2_PIX_FMT_BGRA555,
    bgrx555 = cv4l2.V4L2_PIX_FMT_BGRX555,
    rgb565 = cv4l2.V4L2_PIX_FMT_RGB565,
    rgb555x = cv4l2.V4L2_PIX_FMT_RGB555X,
    argb555x = cv4l2.V4L2_PIX_FMT_ARGB555X,
    xrgb555x = cv4l2.V4L2_PIX_FMT_XRGB555X,
    rgb565x = cv4l2.V4L2_PIX_FMT_RGB565X,
    bgr666 = cv4l2.V4L2_PIX_FMT_BGR666,
    bgr24 = cv4l2.V4L2_PIX_FMT_BGR24,
    rgb24 = cv4l2.V4L2_PIX_FMT_RGB24,
    bgr32 = cv4l2.V4L2_PIX_FMT_BGR32,
    abgr32 = cv4l2.V4L2_PIX_FMT_ABGR32,
    xbgr32 = cv4l2.V4L2_PIX_FMT_XBGR32,
    bgra32 = cv4l2.V4L2_PIX_FMT_BGRA32,
    bgrx32 = cv4l2.V4L2_PIX_FMT_BGRX32,
    rgb32 = cv4l2.V4L2_PIX_FMT_RGB32,
    rgba32 = cv4l2.V4L2_PIX_FMT_RGBA32,
    rgbx32 = cv4l2.V4L2_PIX_FMT_RGBX32,
    argb32 = cv4l2.V4L2_PIX_FMT_ARGB32,
    xrgb32 = cv4l2.V4L2_PIX_FMT_XRGB32,
    rgbx1010102 = cv4l2.V4L2_PIX_FMT_RGBX1010102,
    rgba1010102 = cv4l2.V4L2_PIX_FMT_RGBA1010102,
    argb2101010 = cv4l2.V4L2_PIX_FMT_ARGB2101010,
    bgr48_12 = cv4l2.V4L2_PIX_FMT_BGR48_12,
    abgr64_12 = cv4l2.V4L2_PIX_FMT_ABGR64_12,
    grey = cv4l2.V4L2_PIX_FMT_GREY,
    y4 = cv4l2.V4L2_PIX_FMT_Y4,
    y6 = cv4l2.V4L2_PIX_FMT_Y6,
    y10 = cv4l2.V4L2_PIX_FMT_Y10,
    y12 = cv4l2.V4L2_PIX_FMT_Y12,
    y012 = cv4l2.V4L2_PIX_FMT_Y012,
    y14 = cv4l2.V4L2_PIX_FMT_Y14,
    y16 = cv4l2.V4L2_PIX_FMT_Y16,
    y16_be = cv4l2.V4L2_PIX_FMT_Y16_BE,
    y10bpack = cv4l2.V4L2_PIX_FMT_Y10BPACK,
    y10p = cv4l2.V4L2_PIX_FMT_Y10P,
    ipu3_y10 = cv4l2.V4L2_PIX_FMT_IPU3_Y10,
    pal8 = cv4l2.V4L2_PIX_FMT_PAL8,
    uv8 = cv4l2.V4L2_PIX_FMT_UV8,
    yuyv = cv4l2.V4L2_PIX_FMT_YUYV,
    yyuv = cv4l2.V4L2_PIX_FMT_YYUV,
    yvyu = cv4l2.V4L2_PIX_FMT_YVYU,
    uyvy = cv4l2.V4L2_PIX_FMT_UYVY,
    vyuy = cv4l2.V4L2_PIX_FMT_VYUY,
    y41p = cv4l2.V4L2_PIX_FMT_Y41P,
    yuv444 = cv4l2.V4L2_PIX_FMT_YUV444,
    yuv555 = cv4l2.V4L2_PIX_FMT_YUV555,
    yuv565 = cv4l2.V4L2_PIX_FMT_YUV565,
    yuv24 = cv4l2.V4L2_PIX_FMT_YUV24,
    yuv32 = cv4l2.V4L2_PIX_FMT_YUV32,
    ayuv32 = cv4l2.V4L2_PIX_FMT_AYUV32,
    xyuv32 = cv4l2.V4L2_PIX_FMT_XYUV32,
    vuya32 = cv4l2.V4L2_PIX_FMT_VUYA32,
    vuyx32 = cv4l2.V4L2_PIX_FMT_VUYX32,
    yuva32 = cv4l2.V4L2_PIX_FMT_YUVA32,
    yuvx32 = cv4l2.V4L2_PIX_FMT_YUVX32,
    m420 = cv4l2.V4L2_PIX_FMT_M420,
    yuv48_12 = cv4l2.V4L2_PIX_FMT_YUV48_12,
    y210 = cv4l2.V4L2_PIX_FMT_Y210,
    y212 = cv4l2.V4L2_PIX_FMT_Y212,
    y216 = cv4l2.V4L2_PIX_FMT_Y216,
    nv12 = cv4l2.V4L2_PIX_FMT_NV12,
    nv21 = cv4l2.V4L2_PIX_FMT_NV21,
    nv16 = cv4l2.V4L2_PIX_FMT_NV16,
    nv61 = cv4l2.V4L2_PIX_FMT_NV61,
    nv24 = cv4l2.V4L2_PIX_FMT_NV24,
    nv42 = cv4l2.V4L2_PIX_FMT_NV42,
    p010 = cv4l2.V4L2_PIX_FMT_P010,
    p012 = cv4l2.V4L2_PIX_FMT_P012,
    nv12m = cv4l2.V4L2_PIX_FMT_NV12M,
    nv21m = cv4l2.V4L2_PIX_FMT_NV21M,
    nv16m = cv4l2.V4L2_PIX_FMT_NV16M,
    nv61m = cv4l2.V4L2_PIX_FMT_NV61M,
    p012m = cv4l2.V4L2_PIX_FMT_P012M,
    yuv410 = cv4l2.V4L2_PIX_FMT_YUV410,
    yvu410 = cv4l2.V4L2_PIX_FMT_YVU410,
    yuv411p = cv4l2.V4L2_PIX_FMT_YUV411P,
    yuv420 = cv4l2.V4L2_PIX_FMT_YUV420,
    yvu420 = cv4l2.V4L2_PIX_FMT_YVU420,
    yuv422p = cv4l2.V4L2_PIX_FMT_YUV422P,
    yuv420m = cv4l2.V4L2_PIX_FMT_YUV420M,
    yvu420m = cv4l2.V4L2_PIX_FMT_YVU420M,
    yuv422m = cv4l2.V4L2_PIX_FMT_YUV422M,
    yvu422m = cv4l2.V4L2_PIX_FMT_YVU422M,
    yuv444m = cv4l2.V4L2_PIX_FMT_YUV444M,
    yvu444m = cv4l2.V4L2_PIX_FMT_YVU444M,
    nv12_4l4 = cv4l2.V4L2_PIX_FMT_NV12_4L4,
    nv12_16l16 = cv4l2.V4L2_PIX_FMT_NV12_16L16,
    nv12_32l32 = cv4l2.V4L2_PIX_FMT_NV12_32L32,
    nv15_4l4 = cv4l2.V4L2_PIX_FMT_NV15_4L4,
    p010_4l4 = cv4l2.V4L2_PIX_FMT_P010_4L4,
    nv12_8l128 = cv4l2.V4L2_PIX_FMT_NV12_8L128,
    nv12_10be_8l128 = cv4l2.V4L2_PIX_FMT_NV12_10BE_8L128,
    nv12mt = cv4l2.V4L2_PIX_FMT_NV12MT,
    nv12mt_16x16 = cv4l2.V4L2_PIX_FMT_NV12MT_16X16,
    nv12m_8l128 = cv4l2.V4L2_PIX_FMT_NV12M_8L128,
    nv12m_10be_8l128 = cv4l2.V4L2_PIX_FMT_NV12M_10BE_8L128,
    sbggr8 = cv4l2.V4L2_PIX_FMT_SBGGR8,
    sgbrg8 = cv4l2.V4L2_PIX_FMT_SGBRG8,
    sgrbg8 = cv4l2.V4L2_PIX_FMT_SGRBG8,
    srggb8 = cv4l2.V4L2_PIX_FMT_SRGGB8,
    sbggr10 = cv4l2.V4L2_PIX_FMT_SBGGR10,
    sgbrg10 = cv4l2.V4L2_PIX_FMT_SGBRG10,
    sgrbg10 = cv4l2.V4L2_PIX_FMT_SGRBG10,
    srggb10 = cv4l2.V4L2_PIX_FMT_SRGGB10,
    sbggr10p = cv4l2.V4L2_PIX_FMT_SBGGR10P,
    sgbrg10p = cv4l2.V4L2_PIX_FMT_SGBRG10P,
    sgrbg10p = cv4l2.V4L2_PIX_FMT_SGRBG10P,
    srggb10p = cv4l2.V4L2_PIX_FMT_SRGGB10P,
    sbggr10alaw8 = cv4l2.V4L2_PIX_FMT_SBGGR10ALAW8,
    sgbrg10alaw8 = cv4l2.V4L2_PIX_FMT_SGBRG10ALAW8,
    sgrbg10alaw8 = cv4l2.V4L2_PIX_FMT_SGRBG10ALAW8,
    srggb10alaw8 = cv4l2.V4L2_PIX_FMT_SRGGB10ALAW8,
    sbggr10dpcm8 = cv4l2.V4L2_PIX_FMT_SBGGR10DPCM8,
    sgbrg10dpcm8 = cv4l2.V4L2_PIX_FMT_SGBRG10DPCM8,
    sgrbg10dpcm8 = cv4l2.V4L2_PIX_FMT_SGRBG10DPCM8,
    srggb10dpcm8 = cv4l2.V4L2_PIX_FMT_SRGGB10DPCM8,
    sbggr12 = cv4l2.V4L2_PIX_FMT_SBGGR12,
    sgbrg12 = cv4l2.V4L2_PIX_FMT_SGBRG12,
    sgrbg12 = cv4l2.V4L2_PIX_FMT_SGRBG12,
    srggb12 = cv4l2.V4L2_PIX_FMT_SRGGB12,
    sbggr12p = cv4l2.V4L2_PIX_FMT_SBGGR12P,
    sgbrg12p = cv4l2.V4L2_PIX_FMT_SGBRG12P,
    sgrbg12p = cv4l2.V4L2_PIX_FMT_SGRBG12P,
    srggb12p = cv4l2.V4L2_PIX_FMT_SRGGB12P,
    sbggr14 = cv4l2.V4L2_PIX_FMT_SBGGR14,
    sgbrg14 = cv4l2.V4L2_PIX_FMT_SGBRG14,
    sgrbg14 = cv4l2.V4L2_PIX_FMT_SGRBG14,
    srggb14 = cv4l2.V4L2_PIX_FMT_SRGGB14,
    sbggr14p = cv4l2.V4L2_PIX_FMT_SBGGR14P,
    sgbrg14p = cv4l2.V4L2_PIX_FMT_SGBRG14P,
    sgrbg14p = cv4l2.V4L2_PIX_FMT_SGRBG14P,
    srggb14p = cv4l2.V4L2_PIX_FMT_SRGGB14P,
    sbggr16 = cv4l2.V4L2_PIX_FMT_SBGGR16,
    sgbrg16 = cv4l2.V4L2_PIX_FMT_SGBRG16,
    sgrbg16 = cv4l2.V4L2_PIX_FMT_SGRBG16,
    srggb16 = cv4l2.V4L2_PIX_FMT_SRGGB16,
    hsv24 = cv4l2.V4L2_PIX_FMT_HSV24,
    hsv32 = cv4l2.V4L2_PIX_FMT_HSV32,
    mjpeg = cv4l2.V4L2_PIX_FMT_MJPEG,
    jpeg = cv4l2.V4L2_PIX_FMT_JPEG,
    dv = cv4l2.V4L2_PIX_FMT_DV,
    mpeg = cv4l2.V4L2_PIX_FMT_MPEG,
    h264 = cv4l2.V4L2_PIX_FMT_H264,
    h264_no_sc = cv4l2.V4L2_PIX_FMT_H264_NO_SC,
    h264_mvc = cv4l2.V4L2_PIX_FMT_H264_MVC,
    h263 = cv4l2.V4L2_PIX_FMT_H263,
    mpeg1 = cv4l2.V4L2_PIX_FMT_MPEG1,
    mpeg2 = cv4l2.V4L2_PIX_FMT_MPEG2,
    mpeg2_slice = cv4l2.V4L2_PIX_FMT_MPEG2_SLICE,
    mpeg4 = cv4l2.V4L2_PIX_FMT_MPEG4,
    xvid = cv4l2.V4L2_PIX_FMT_XVID,
    vc1_annex_g = cv4l2.V4L2_PIX_FMT_VC1_ANNEX_G,
    vc1_annex_l = cv4l2.V4L2_PIX_FMT_VC1_ANNEX_L,
    vp8 = cv4l2.V4L2_PIX_FMT_VP8,
    vp8_frame = cv4l2.V4L2_PIX_FMT_VP8_FRAME,
    vp9 = cv4l2.V4L2_PIX_FMT_VP9,
    vp9_frame = cv4l2.V4L2_PIX_FMT_VP9_FRAME,
    hevc = cv4l2.V4L2_PIX_FMT_HEVC,
    fwht = cv4l2.V4L2_PIX_FMT_FWHT,
    fwht_stateless = cv4l2.V4L2_PIX_FMT_FWHT_STATELESS,
    h264_slice = cv4l2.V4L2_PIX_FMT_H264_SLICE,
    hevc_slice = cv4l2.V4L2_PIX_FMT_HEVC_SLICE,
    av1_frame = cv4l2.V4L2_PIX_FMT_AV1_FRAME,
    spk = cv4l2.V4L2_PIX_FMT_SPK,
    rv30 = cv4l2.V4L2_PIX_FMT_RV30,
    rv40 = cv4l2.V4L2_PIX_FMT_RV40,
    cpia1 = cv4l2.V4L2_PIX_FMT_CPIA1,
    wnva = cv4l2.V4L2_PIX_FMT_WNVA,
    sn9c10x = cv4l2.V4L2_PIX_FMT_SN9C10X,
    sn9c20x_i420 = cv4l2.V4L2_PIX_FMT_SN9C20X_I420,
    pwc1 = cv4l2.V4L2_PIX_FMT_PWC1,
    pwc2 = cv4l2.V4L2_PIX_FMT_PWC2,
    et61x251 = cv4l2.V4L2_PIX_FMT_ET61X251,
    spca501 = cv4l2.V4L2_PIX_FMT_SPCA501,
    spca505 = cv4l2.V4L2_PIX_FMT_SPCA505,
    spca508 = cv4l2.V4L2_PIX_FMT_SPCA508,
    spca561 = cv4l2.V4L2_PIX_FMT_SPCA561,
    pac207 = cv4l2.V4L2_PIX_FMT_PAC207,
    mr97310a = cv4l2.V4L2_PIX_FMT_MR97310A,
    jl2005bcd = cv4l2.V4L2_PIX_FMT_JL2005BCD,
    sn9c2028 = cv4l2.V4L2_PIX_FMT_SN9C2028,
    sq905c = cv4l2.V4L2_PIX_FMT_SQ905C,
    pjpg = cv4l2.V4L2_PIX_FMT_PJPG,
    ov511 = cv4l2.V4L2_PIX_FMT_OV511,
    ov518 = cv4l2.V4L2_PIX_FMT_OV518,
    stv0680 = cv4l2.V4L2_PIX_FMT_STV0680,
    tm6000 = cv4l2.V4L2_PIX_FMT_TM6000,
    cit_yyvyuy = cv4l2.V4L2_PIX_FMT_CIT_YYVYUY,
    konica420 = cv4l2.V4L2_PIX_FMT_KONICA420,
    jpgl = cv4l2.V4L2_PIX_FMT_JPGL,
    se401 = cv4l2.V4L2_PIX_FMT_SE401,
    s5c_uyvy_jpg = cv4l2.V4L2_PIX_FMT_S5C_UYVY_JPG,
    y8i = cv4l2.V4L2_PIX_FMT_Y8I,
    y12i = cv4l2.V4L2_PIX_FMT_Y12I,
    z16 = cv4l2.V4L2_PIX_FMT_Z16,
    mt21c = cv4l2.V4L2_PIX_FMT_MT21C,
    mm21 = cv4l2.V4L2_PIX_FMT_MM21,
    mt2110t = cv4l2.V4L2_PIX_FMT_MT2110T,
    mt2110r = cv4l2.V4L2_PIX_FMT_MT2110R,
    inzi = cv4l2.V4L2_PIX_FMT_INZI,
    cnf4 = cv4l2.V4L2_PIX_FMT_CNF4,
    hi240 = cv4l2.V4L2_PIX_FMT_HI240,
    qc08c = cv4l2.V4L2_PIX_FMT_QC08C,
    qc10c = cv4l2.V4L2_PIX_FMT_QC10C,
    ajpg = cv4l2.V4L2_PIX_FMT_AJPG,
    hextile = cv4l2.V4L2_PIX_FMT_HEXTILE,
    ipu3_sbggr10 = cv4l2.V4L2_PIX_FMT_IPU3_SBGGR10,
    ipu3_sgbrg10 = cv4l2.V4L2_PIX_FMT_IPU3_SGBRG10,
    ipu3_sgrbg10 = cv4l2.V4L2_PIX_FMT_IPU3_SGRBG10,
    ipu3_srggb10 = cv4l2.V4L2_PIX_FMT_IPU3_SRGGB10,
    priv_magic = cv4l2.V4L2_PIX_FMT_PRIV_MAGIC,
    flag_premul_alpha = cv4l2.V4L2_PIX_FMT_FLAG_PREMUL_ALPHA,
    flag_set_csc = cv4l2.V4L2_PIX_FMT_FLAG_SET_CSC,

    pub fn format(self: PixelFmt, writer: anytype) !void {
        try writer.writeAll(@tagName(self));
    }
};

pub const SDRFmt = enum(u32) {
    cu8 = cv4l2.V4L2_SDR_FMT_CU8,
    cu16le = cv4l2.V4L2_SDR_FMT_CU16LE,
    cs8 = cv4l2.V4L2_SDR_FMT_CS8,
    cs14le = cv4l2.V4L2_SDR_FMT_CS14LE,
    ru12le = cv4l2.V4L2_SDR_FMT_RU12LE,
    pcu16be = cv4l2.V4L2_SDR_FMT_PCU16BE,
    pcu18be = cv4l2.V4L2_SDR_FMT_PCU18BE,
    pcu20be = cv4l2.V4L2_SDR_FMT_PCU20BE,
};

pub const TouchFmt = enum(u32) {
    delta_td16 = cv4l2.V4L2_TCH_FMT_DELTA_TD16,
    delta_td08 = cv4l2.V4L2_TCH_FMT_DELTA_TD08,
    tu16 = cv4l2.V4L2_TCH_FMT_TU16,
    tu08 = cv4l2.V4L2_TCH_FMT_TU08,
};

pub const MetaFmt = enum(u32) {
    vsp1_hgo = cv4l2.V4L2_META_FMT_VSP1_HGO,
    vsp1_hgt = cv4l2.V4L2_META_FMT_VSP1_HGT,
    uvc = cv4l2.V4L2_META_FMT_UVC,
    d4xx = cv4l2.V4L2_META_FMT_D4XX,
    vivid = cv4l2.V4L2_META_FMT_VIVID,
    rk_isp1_params = cv4l2.V4L2_META_FMT_RK_ISP1_PARAMS,
    rk_isp1_stat_3a = cv4l2.V4L2_META_FMT_RK_ISP1_STAT_3A,
};

pub const TimeCodeType = enum(u32) {
    _24fps = cv4l2.V4L2_TC_TYPE_24FPS,
    _25fps = cv4l2.V4L2_TC_TYPE_25FPS,
    _30fps = cv4l2.V4L2_TC_TYPE_30FPS,
    _50fps = cv4l2.V4L2_TC_TYPE_50FPS,
    _60fps = cv4l2.V4L2_TC_TYPE_60FPS,
};

pub const Interlaced = enum(u32) {
    v4l2_dv_progressive = cv4l2.V4L2_DV_PROGRESSIVE,
    v4l2_dv_interlaced = cv4l2.V4L2_DV_INTERLACED,
};

pub const InputType = enum(u32) {
    tuner = cv4l2.V4L2_INPUT_TYPE_TUNER,
    camera = cv4l2.V4L2_INPUT_TYPE_CAMERA,
    touch = cv4l2.V4L2_INPUT_TYPE_TOUCH,

    pub fn format(self: InputType, writer: anytype) !void {
        try writer.writeAll(@tagName(self));
    }
};

pub const OutputType = enum(u32) {
    modulator = cv4l2.V4L2_OUTPUT_TYPE_MODULATOR,
    analog = cv4l2.V4L2_OUTPUT_TYPE_ANALOG,
    analogvgaoverlay = cv4l2.V4L2_OUTPUT_TYPE_ANALOGVGAOVERLAY,
};

pub const ControlWhichValue = enum(u32) {
    cur_val = cv4l2.V4L2_CTRL_WHICH_CUR_VAL,
    def_val = cv4l2.V4L2_CTRL_WHICH_DEF_VAL,
    request_val = cv4l2.V4L2_CTRL_WHICH_REQUEST_VAL,
};

pub const EventType = enum(u32) {
    all = cv4l2.V4L2_EVENT_ALL,
    vsync = cv4l2.V4L2_EVENT_VSYNC,
    eos = cv4l2.V4L2_EVENT_EOS,
    ctrl = cv4l2.V4L2_EVENT_CTRL,
    frame_sync = cv4l2.V4L2_EVENT_FRAME_SYNC,
    source_change = cv4l2.V4L2_EVENT_SOURCE_CHANGE,
    motion_det = cv4l2.V4L2_EVENT_MOTION_DET,
    ctrl_ch_value = cv4l2.V4L2_EVENT_CTRL_CH_VALUE,
    ctrl_ch_flags = cv4l2.V4L2_EVENT_CTRL_CH_FLAGS,
    ctrl_ch_range = cv4l2.V4L2_EVENT_CTRL_CH_RANGE,
    ctrl_ch_dimensions = cv4l2.V4L2_EVENT_CTRL_CH_DIMENSIONS,
    src_ch_resolution = cv4l2.V4L2_EVENT_SRC_CH_RESOLUTION,
    md_fl_have_frame_seq = cv4l2.V4L2_EVENT_MD_FL_HAVE_FRAME_SEQ,
    sub_fl_send_initial = cv4l2.V4L2_EVENT_SUB_FL_SEND_INITIAL,
    sub_fl_allow_feedback = cv4l2.V4L2_EVENT_SUB_FL_ALLOW_FEEDBACK,
};

pub const IOC = enum(u32) {
    querycap = cv4l2.VIDIOC_QUERYCAP,
    enum_fmt = cv4l2.VIDIOC_ENUM_FMT,
    g_fmt = cv4l2.VIDIOC_G_FMT,
    s_fmt = cv4l2.VIDIOC_S_FMT,
    reqbufs = cv4l2.VIDIOC_REQBUFS,
    querybuf = cv4l2.VIDIOC_QUERYBUF,
    g_fbuf = cv4l2.VIDIOC_G_FBUF,
    s_fbuf = cv4l2.VIDIOC_S_FBUF,
    overlay = cv4l2.VIDIOC_OVERLAY,
    qbuf = cv4l2.VIDIOC_QBUF,
    expbuf = cv4l2.VIDIOC_EXPBUF,
    dqbuf = cv4l2.VIDIOC_DQBUF,
    streamon = cv4l2.VIDIOC_STREAMON,
    streamoff = cv4l2.VIDIOC_STREAMOFF,
    g_parm = cv4l2.VIDIOC_G_PARM,
    s_parm = cv4l2.VIDIOC_S_PARM,
    g_std = cv4l2.VIDIOC_G_STD,
    s_std = cv4l2.VIDIOC_S_STD,
    enumstd = cv4l2.VIDIOC_ENUMSTD,
    enuminput = cv4l2.VIDIOC_ENUMINPUT,
    g_ctrl = cv4l2.VIDIOC_G_CTRL,
    s_ctrl = cv4l2.VIDIOC_S_CTRL,
    g_tuner = cv4l2.VIDIOC_G_TUNER,
    s_tuner = cv4l2.VIDIOC_S_TUNER,
    g_audio = cv4l2.VIDIOC_G_AUDIO,
    s_audio = cv4l2.VIDIOC_S_AUDIO,
    queryctrl = cv4l2.VIDIOC_QUERYCTRL,
    querymenu = cv4l2.VIDIOC_QUERYMENU,
    g_input = cv4l2.VIDIOC_G_INPUT,
    s_input = cv4l2.VIDIOC_S_INPUT,
    g_edid = cv4l2.VIDIOC_G_EDID,
    s_edid = cv4l2.VIDIOC_S_EDID,
    g_output = cv4l2.VIDIOC_G_OUTPUT,
    s_output = cv4l2.VIDIOC_S_OUTPUT,
    enumoutput = cv4l2.VIDIOC_ENUMOUTPUT,
    g_audout = cv4l2.VIDIOC_G_AUDOUT,
    s_audout = cv4l2.VIDIOC_S_AUDOUT,
    g_modulator = cv4l2.VIDIOC_G_MODULATOR,
    s_modulator = cv4l2.VIDIOC_S_MODULATOR,
    g_frequency = cv4l2.VIDIOC_G_FREQUENCY,
    s_frequency = cv4l2.VIDIOC_S_FREQUENCY,
    cropcap = cv4l2.VIDIOC_CROPCAP,
    g_crop = cv4l2.VIDIOC_G_CROP,
    s_crop = cv4l2.VIDIOC_S_CROP,
    g_jpegcomp = cv4l2.VIDIOC_G_JPEGCOMP,
    s_jpegcomp = cv4l2.VIDIOC_S_JPEGCOMP,
    querystd = cv4l2.VIDIOC_QUERYSTD,
    try_fmt = cv4l2.VIDIOC_TRY_FMT,
    enumaudio = cv4l2.VIDIOC_ENUMAUDIO,
    enumaudout = cv4l2.VIDIOC_ENUMAUDOUT,
    g_priority = cv4l2.VIDIOC_G_PRIORITY,
    s_priority = cv4l2.VIDIOC_S_PRIORITY,
    g_sliced_vbi_cap = cv4l2.VIDIOC_G_SLICED_VBI_CAP,
    log_status = cv4l2.VIDIOC_LOG_STATUS,
    g_ext_ctrls = cv4l2.VIDIOC_G_EXT_CTRLS,
    s_ext_ctrls = cv4l2.VIDIOC_S_EXT_CTRLS,
    try_ext_ctrls = cv4l2.VIDIOC_TRY_EXT_CTRLS,
    enum_framesizes = cv4l2.VIDIOC_ENUM_FRAMESIZES,
    enum_frameintervals = cv4l2.VIDIOC_ENUM_FRAMEINTERVALS,
    g_enc_index = cv4l2.VIDIOC_G_ENC_INDEX,
    encoder_cmd = cv4l2.VIDIOC_ENCODER_CMD,
    try_encoder_cmd = cv4l2.VIDIOC_TRY_ENCODER_CMD,
    dbg_s_register = cv4l2.VIDIOC_DBG_S_REGISTER,
    dbg_g_register = cv4l2.VIDIOC_DBG_G_REGISTER,
    s_hw_freq_seek = cv4l2.VIDIOC_S_HW_FREQ_SEEK,
    s_dv_timings = cv4l2.VIDIOC_S_DV_TIMINGS,
    g_dv_timings = cv4l2.VIDIOC_G_DV_TIMINGS,
    dqevent = cv4l2.VIDIOC_DQEVENT,
    subscribe_event = cv4l2.VIDIOC_SUBSCRIBE_EVENT,
    unsubscribe_event = cv4l2.VIDIOC_UNSUBSCRIBE_EVENT,
    create_bufs = cv4l2.VIDIOC_CREATE_BUFS,
    prepare_buf = cv4l2.VIDIOC_PREPARE_BUF,
    g_selection = cv4l2.VIDIOC_G_SELECTION,
    s_selection = cv4l2.VIDIOC_S_SELECTION,
    decoder_cmd = cv4l2.VIDIOC_DECODER_CMD,
    try_decoder_cmd = cv4l2.VIDIOC_TRY_DECODER_CMD,
    enum_dv_timings = cv4l2.VIDIOC_ENUM_DV_TIMINGS,
    query_dv_timings = cv4l2.VIDIOC_QUERY_DV_TIMINGS,
    dv_timings_cap = cv4l2.VIDIOC_DV_TIMINGS_CAP,
    enum_freq_bands = cv4l2.VIDIOC_ENUM_FREQ_BANDS,
    dbg_g_chip_info = cv4l2.VIDIOC_DBG_G_CHIP_INFO,
    query_ext_ctrl = cv4l2.VIDIOC_QUERY_EXT_CTRL,
    subdev_querycap = cv4l2.VIDIOC_SUBDEV_QUERYCAP,
    subdev_g_fmt = cv4l2.VIDIOC_SUBDEV_G_FMT,
    subdev_s_fmt = cv4l2.VIDIOC_SUBDEV_S_FMT,
    subdev_g_frame_interval = cv4l2.VIDIOC_SUBDEV_G_FRAME_INTERVAL,
    subdev_s_frame_interval = cv4l2.VIDIOC_SUBDEV_S_FRAME_INTERVAL,
    subdev_enum_mbus_code = cv4l2.VIDIOC_SUBDEV_ENUM_MBUS_CODE,
    subdev_enum_frame_size = cv4l2.VIDIOC_SUBDEV_ENUM_FRAME_SIZE,
    subdev_enum_frame_interval = cv4l2.VIDIOC_SUBDEV_ENUM_FRAME_INTERVAL,
    subdev_g_crop = cv4l2.VIDIOC_SUBDEV_G_CROP,
    subdev_s_crop = cv4l2.VIDIOC_SUBDEV_S_CROP,
    subdev_g_selection = cv4l2.VIDIOC_SUBDEV_G_SELECTION,
    subdev_s_selection = cv4l2.VIDIOC_SUBDEV_S_SELECTION,
    subdev_g_routing = cv4l2.VIDIOC_SUBDEV_G_ROUTING,
    subdev_s_routing = cv4l2.VIDIOC_SUBDEV_S_ROUTING,
    subdev_g_client_cap = cv4l2.VIDIOC_SUBDEV_G_CLIENT_CAP,
    subdev_s_client_cap = cv4l2.VIDIOC_SUBDEV_S_CLIENT_CAP,
};

pub const PowerLineFrequency = enum(u32) {
    disabled = cv4l2.V4L2_CID_POWER_LINE_FREQUENCY_DISABLED,
    _50hz = cv4l2.V4L2_CID_POWER_LINE_FREQUENCY_50HZ,
    _60hz = cv4l2.V4L2_CID_POWER_LINE_FREQUENCY_60HZ,
    auto = cv4l2.V4L2_CID_POWER_LINE_FREQUENCY_AUTO,
};

pub const Colorfx = enum(u32) {
    none = cv4l2.V4L2_COLORFX_NONE,
    bw = cv4l2.V4L2_COLORFX_BW,
    sepia = cv4l2.V4L2_COLORFX_SEPIA,
    negative = cv4l2.V4L2_COLORFX_NEGATIVE,
    emboss = cv4l2.V4L2_COLORFX_EMBOSS,
    sketch = cv4l2.V4L2_COLORFX_SKETCH,
    sky_blue = cv4l2.V4L2_COLORFX_SKY_BLUE,
    grass_green = cv4l2.V4L2_COLORFX_GRASS_GREEN,
    skin_whiten = cv4l2.V4L2_COLORFX_SKIN_WHITEN,
    vivid = cv4l2.V4L2_COLORFX_VIVID,
    aqua = cv4l2.V4L2_COLORFX_AQUA,
    art_freeze = cv4l2.V4L2_COLORFX_ART_FREEZE,
    silhouette = cv4l2.V4L2_COLORFX_SILHOUETTE,
    solarization = cv4l2.V4L2_COLORFX_SOLARIZATION,
    antique = cv4l2.V4L2_COLORFX_ANTIQUE,
    set_cbcr = cv4l2.V4L2_COLORFX_SET_CBCR,
    set_rgb = cv4l2.V4L2_COLORFX_SET_RGB,
};

pub const MpegStreamType = enum(u32) {
    mpeg2_ps = cv4l2.V4L2_MPEG_STREAM_TYPE_MPEG2_PS,
    mpeg2_ts = cv4l2.V4L2_MPEG_STREAM_TYPE_MPEG2_TS,
    mpeg1_ss = cv4l2.V4L2_MPEG_STREAM_TYPE_MPEG1_SS,
    mpeg2_dvd = cv4l2.V4L2_MPEG_STREAM_TYPE_MPEG2_DVD,
    mpeg1_vcd = cv4l2.V4L2_MPEG_STREAM_TYPE_MPEG1_VCD,
    mpeg2_svcd = cv4l2.V4L2_MPEG_STREAM_TYPE_MPEG2_SVCD,
};

pub const MpegStreamVbiFmt = enum(u32) {
    none = cv4l2.V4L2_MPEG_STREAM_VBI_FMT_NONE,
    ivtv = cv4l2.V4L2_MPEG_STREAM_VBI_FMT_IVTV,
};

pub const MpegAudioSamplingFreq = enum(u32) {
    _44100 = cv4l2.V4L2_MPEG_AUDIO_SAMPLING_FREQ_44100,
    _48000 = cv4l2.V4L2_MPEG_AUDIO_SAMPLING_FREQ_48000,
    _32000 = cv4l2.V4L2_MPEG_AUDIO_SAMPLING_FREQ_32000,
};

pub const MpegAudioEncoding = enum(u32) {
    layer_1 = cv4l2.V4L2_MPEG_AUDIO_ENCODING_LAYER_1,
    layer_2 = cv4l2.V4L2_MPEG_AUDIO_ENCODING_LAYER_2,
    layer_3 = cv4l2.V4L2_MPEG_AUDIO_ENCODING_LAYER_3,
    aac = cv4l2.V4L2_MPEG_AUDIO_ENCODING_AAC,
    ac3 = cv4l2.V4L2_MPEG_AUDIO_ENCODING_AC3,
};

pub const MpegAudioL1Bitrate = enum(u32) {
    _32k = cv4l2.V4L2_MPEG_AUDIO_L1_BITRATE_32K,
    _64k = cv4l2.V4L2_MPEG_AUDIO_L1_BITRATE_64K,
    _96k = cv4l2.V4L2_MPEG_AUDIO_L1_BITRATE_96K,
    _128k = cv4l2.V4L2_MPEG_AUDIO_L1_BITRATE_128K,
    _160k = cv4l2.V4L2_MPEG_AUDIO_L1_BITRATE_160K,
    _192k = cv4l2.V4L2_MPEG_AUDIO_L1_BITRATE_192K,
    _224k = cv4l2.V4L2_MPEG_AUDIO_L1_BITRATE_224K,
    _256k = cv4l2.V4L2_MPEG_AUDIO_L1_BITRATE_256K,
    _288k = cv4l2.V4L2_MPEG_AUDIO_L1_BITRATE_288K,
    _320k = cv4l2.V4L2_MPEG_AUDIO_L1_BITRATE_320K,
    _352k = cv4l2.V4L2_MPEG_AUDIO_L1_BITRATE_352K,
    _384k = cv4l2.V4L2_MPEG_AUDIO_L1_BITRATE_384K,
    _416k = cv4l2.V4L2_MPEG_AUDIO_L1_BITRATE_416K,
    _448k = cv4l2.V4L2_MPEG_AUDIO_L1_BITRATE_448K,
};

pub const MpegAudioL2Bitrate = enum(u32) {
    _32k = cv4l2.V4L2_MPEG_AUDIO_L2_BITRATE_32K,
    _48k = cv4l2.V4L2_MPEG_AUDIO_L2_BITRATE_48K,
    _56k = cv4l2.V4L2_MPEG_AUDIO_L2_BITRATE_56K,
    _64k = cv4l2.V4L2_MPEG_AUDIO_L2_BITRATE_64K,
    _80k = cv4l2.V4L2_MPEG_AUDIO_L2_BITRATE_80K,
    _96k = cv4l2.V4L2_MPEG_AUDIO_L2_BITRATE_96K,
    _112k = cv4l2.V4L2_MPEG_AUDIO_L2_BITRATE_112K,
    _128k = cv4l2.V4L2_MPEG_AUDIO_L2_BITRATE_128K,
    _160k = cv4l2.V4L2_MPEG_AUDIO_L2_BITRATE_160K,
    _192k = cv4l2.V4L2_MPEG_AUDIO_L2_BITRATE_192K,
    _224k = cv4l2.V4L2_MPEG_AUDIO_L2_BITRATE_224K,
    _256k = cv4l2.V4L2_MPEG_AUDIO_L2_BITRATE_256K,
    _320k = cv4l2.V4L2_MPEG_AUDIO_L2_BITRATE_320K,
    _384k = cv4l2.V4L2_MPEG_AUDIO_L2_BITRATE_384K,
};

pub const MpegAudioL3Bitrate = enum(u32) {
    _32k = cv4l2.V4L2_MPEG_AUDIO_L3_BITRATE_32K,
    _40k = cv4l2.V4L2_MPEG_AUDIO_L3_BITRATE_40K,
    _48k = cv4l2.V4L2_MPEG_AUDIO_L3_BITRATE_48K,
    _56k = cv4l2.V4L2_MPEG_AUDIO_L3_BITRATE_56K,
    _64k = cv4l2.V4L2_MPEG_AUDIO_L3_BITRATE_64K,
    _80k = cv4l2.V4L2_MPEG_AUDIO_L3_BITRATE_80K,
    _96k = cv4l2.V4L2_MPEG_AUDIO_L3_BITRATE_96K,
    _112k = cv4l2.V4L2_MPEG_AUDIO_L3_BITRATE_112K,
    _128k = cv4l2.V4L2_MPEG_AUDIO_L3_BITRATE_128K,
    _160k = cv4l2.V4L2_MPEG_AUDIO_L3_BITRATE_160K,
    _192k = cv4l2.V4L2_MPEG_AUDIO_L3_BITRATE_192K,
    _224k = cv4l2.V4L2_MPEG_AUDIO_L3_BITRATE_224K,
    _256k = cv4l2.V4L2_MPEG_AUDIO_L3_BITRATE_256K,
    _320k = cv4l2.V4L2_MPEG_AUDIO_L3_BITRATE_320K,
};

pub const MpegAudioMode = enum(u32) {
    stereo = cv4l2.V4L2_MPEG_AUDIO_MODE_STEREO,
    joint_stereo = cv4l2.V4L2_MPEG_AUDIO_MODE_JOINT_STEREO,
    dual = cv4l2.V4L2_MPEG_AUDIO_MODE_DUAL,
    mono = cv4l2.V4L2_MPEG_AUDIO_MODE_MONO,
};

pub const MpegAudioModeExtension = enum(u32) {
    bound_4 = cv4l2.V4L2_MPEG_AUDIO_MODE_EXTENSION_BOUND_4,
    bound_8 = cv4l2.V4L2_MPEG_AUDIO_MODE_EXTENSION_BOUND_8,
    bound_12 = cv4l2.V4L2_MPEG_AUDIO_MODE_EXTENSION_BOUND_12,
    bound_16 = cv4l2.V4L2_MPEG_AUDIO_MODE_EXTENSION_BOUND_16,
};

pub const MpegAudioEmphasis = enum(u32) {
    none = cv4l2.V4L2_MPEG_AUDIO_EMPHASIS_NONE,
    _50_div_15_us = cv4l2.V4L2_MPEG_AUDIO_EMPHASIS_50_DIV_15_uS,
    ccitt_j17 = cv4l2.V4L2_MPEG_AUDIO_EMPHASIS_CCITT_J17,
};

pub const MpegAudioCrc = enum(u32) {
    none = cv4l2.V4L2_MPEG_AUDIO_CRC_NONE,
    crc16 = cv4l2.V4L2_MPEG_AUDIO_CRC_CRC16,
};

pub const MpegAudioAc3Bitrate = enum(u32) {
    _32k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_32K,
    _40k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_40K,
    _48k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_48K,
    _56k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_56K,
    _64k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_64K,
    _80k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_80K,
    _96k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_96K,
    _112k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_112K,
    _128k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_128K,
    _160k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_160K,
    _192k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_192K,
    _224k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_224K,
    _256k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_256K,
    _320k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_320K,
    _384k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_384K,
    _448k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_448K,
    _512k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_512K,
    _576k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_576K,
    _640k = cv4l2.V4L2_MPEG_AUDIO_AC3_BITRATE_640K,
};

pub const MpegAudioDecPlayback = enum(u32) {
    auto = cv4l2.V4L2_MPEG_AUDIO_DEC_PLAYBACK_AUTO,
    stereo = cv4l2.V4L2_MPEG_AUDIO_DEC_PLAYBACK_STEREO,
    left = cv4l2.V4L2_MPEG_AUDIO_DEC_PLAYBACK_LEFT,
    right = cv4l2.V4L2_MPEG_AUDIO_DEC_PLAYBACK_RIGHT,
    mono = cv4l2.V4L2_MPEG_AUDIO_DEC_PLAYBACK_MONO,
    swapped_stereo = cv4l2.V4L2_MPEG_AUDIO_DEC_PLAYBACK_SWAPPED_STEREO,
};

pub const MpegVideoEncoding = enum(u32) {
    mpeg_1 = cv4l2.V4L2_MPEG_VIDEO_ENCODING_MPEG_1,
    mpeg_2 = cv4l2.V4L2_MPEG_VIDEO_ENCODING_MPEG_2,
    mpeg_4_avc = cv4l2.V4L2_MPEG_VIDEO_ENCODING_MPEG_4_AVC,
};

pub const MpegVideoAspect = enum(u32) {
    _1x1 = cv4l2.V4L2_MPEG_VIDEO_ASPECT_1x1,
    _4x3 = cv4l2.V4L2_MPEG_VIDEO_ASPECT_4x3,
    _16x9 = cv4l2.V4L2_MPEG_VIDEO_ASPECT_16x9,
    _221x100 = cv4l2.V4L2_MPEG_VIDEO_ASPECT_221x100,
};

pub const MpegVideoBitrateMode = enum(u32) {
    vbr = cv4l2.V4L2_MPEG_VIDEO_BITRATE_MODE_VBR,
    cbr = cv4l2.V4L2_MPEG_VIDEO_BITRATE_MODE_CBR,
    cq = cv4l2.V4L2_MPEG_VIDEO_BITRATE_MODE_CQ,
};

pub const MpegVideoHeaderMode = enum(u32) {
    separate = cv4l2.V4L2_MPEG_VIDEO_HEADER_MODE_SEPARATE,
    joined_with_1st_frame = cv4l2.V4L2_MPEG_VIDEO_HEADER_MODE_JOINED_WITH_1ST_FRAME,
};

pub const MpegVideoMultiSliceMode = enum(u32) {
    single = cv4l2.V4L2_MPEG_VIDEO_MULTI_SLICE_MODE_SINGLE,
    max_mb = cv4l2.V4L2_MPEG_VIDEO_MULTI_SLICE_MODE_MAX_MB,
    max_bytes = cv4l2.V4L2_MPEG_VIDEO_MULTI_SLICE_MODE_MAX_BYTES,
    ice_mode_max_mb = cv4l2.V4L2_MPEG_VIDEO_MULTI_SICE_MODE_MAX_MB,
    ice_mode_max_bytes = cv4l2.V4L2_MPEG_VIDEO_MULTI_SICE_MODE_MAX_BYTES,
};

pub const MpegVideoIntraRefreshPeriodType = enum(u32) {
    random = cv4l2.V4L2_CID_MPEG_VIDEO_INTRA_REFRESH_PERIOD_TYPE_RANDOM,
    cyclic = cv4l2.V4L2_CID_MPEG_VIDEO_INTRA_REFRESH_PERIOD_TYPE_CYCLIC,
};

pub const MpegVideoMpeg2Level = enum(u32) {
    low = cv4l2.V4L2_MPEG_VIDEO_MPEG2_LEVEL_LOW,
    main = cv4l2.V4L2_MPEG_VIDEO_MPEG2_LEVEL_MAIN,
    high_1440 = cv4l2.V4L2_MPEG_VIDEO_MPEG2_LEVEL_HIGH_1440,
    high = cv4l2.V4L2_MPEG_VIDEO_MPEG2_LEVEL_HIGH,
};

pub const MpegVideoMpeg2Profile = enum(u32) {
    simple = cv4l2.V4L2_MPEG_VIDEO_MPEG2_PROFILE_SIMPLE,
    main = cv4l2.V4L2_MPEG_VIDEO_MPEG2_PROFILE_MAIN,
    snr_scalable = cv4l2.V4L2_MPEG_VIDEO_MPEG2_PROFILE_SNR_SCALABLE,
    spatially_scalable = cv4l2.V4L2_MPEG_VIDEO_MPEG2_PROFILE_SPATIALLY_SCALABLE,
    high = cv4l2.V4L2_MPEG_VIDEO_MPEG2_PROFILE_HIGH,
    multiview = cv4l2.V4L2_MPEG_VIDEO_MPEG2_PROFILE_MULTIVIEW,
};

pub const MpegVideoH264EntropyMode = enum(u32) {
    cavlc = cv4l2.V4L2_MPEG_VIDEO_H264_ENTROPY_MODE_CAVLC,
    cabac = cv4l2.V4L2_MPEG_VIDEO_H264_ENTROPY_MODE_CABAC,
};

pub const MpegVideoH264Level = enum(u32) {
    _1_0 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
    _1b = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_1B,
    _1_1 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_1_1,
    _1_2 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_1_2,
    _1_3 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_1_3,
    _2_0 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_2_0,
    _2_1 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_2_1,
    _2_2 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_2_2,
    _3_0 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_3_0,
    _3_1 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_3_1,
    _3_2 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_3_2,
    _4_0 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_4_0,
    _4_1 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_4_1,
    _4_2 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_4_2,
    _5_0 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_5_0,
    _5_1 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_5_1,
    _5_2 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_5_2,
    _6_0 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_6_0,
    _6_1 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_6_1,
    _6_2 = cv4l2.V4L2_MPEG_VIDEO_H264_LEVEL_6_2,
};

pub const MpegVideoH264LoopFilterMode = enum(u32) {
    enabled = cv4l2.V4L2_MPEG_VIDEO_H264_LOOP_FILTER_MODE_ENABLED,
    disabled = cv4l2.V4L2_MPEG_VIDEO_H264_LOOP_FILTER_MODE_DISABLED,
    disabled_at_slice_boundary = cv4l2.V4L2_MPEG_VIDEO_H264_LOOP_FILTER_MODE_DISABLED_AT_SLICE_BOUNDARY,
};

pub const MpegVideoH264Profile = enum(u32) {
    baseline = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE,
    constrained_baseline = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_BASELINE,
    main = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_MAIN,
    extended = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_EXTENDED,
    high = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_HIGH,
    high_10 = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_HIGH_10,
    high_422 = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_HIGH_422,
    high_444_predictive = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_HIGH_444_PREDICTIVE,
    high_10_intra = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_HIGH_10_INTRA,
    high_422_intra = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_HIGH_422_INTRA,
    high_444_intra = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_HIGH_444_INTRA,
    cavlc_444_intra = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_CAVLC_444_INTRA,
    scalable_baseline = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_SCALABLE_BASELINE,
    scalable_high = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_SCALABLE_HIGH,
    scalable_high_intra = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_SCALABLE_HIGH_INTRA,
    stereo_high = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_STEREO_HIGH,
    multiview_high = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_MULTIVIEW_HIGH,
    constrained_high = cv4l2.V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH,
};

pub const MpegVideoH264VuiSarIdc = enum(u32) {
    unspecified = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_UNSPECIFIED,
    _1x1 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_1x1,
    _12x11 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_12x11,
    _10x11 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_10x11,
    _16x11 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_16x11,
    _40x33 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_40x33,
    _24x11 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_24x11,
    _20x11 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_20x11,
    _32x11 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_32x11,
    _80x33 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_80x33,
    _18x11 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_18x11,
    _15x11 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_15x11,
    _64x33 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_64x33,
    _160x99 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_160x99,
    _4x3 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_4x3,
    _3x2 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_3x2,
    _2x1 = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_2x1,
    extended = cv4l2.V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_EXTENDED,
};

pub const MpegVideoH264SeiFpArrangementType = enum(u32) {
    checkerboard = cv4l2.V4L2_MPEG_VIDEO_H264_SEI_FP_ARRANGEMENT_TYPE_CHECKERBOARD,
    column = cv4l2.V4L2_MPEG_VIDEO_H264_SEI_FP_ARRANGEMENT_TYPE_COLUMN,
    row = cv4l2.V4L2_MPEG_VIDEO_H264_SEI_FP_ARRANGEMENT_TYPE_ROW,
    side_by_side = cv4l2.V4L2_MPEG_VIDEO_H264_SEI_FP_ARRANGEMENT_TYPE_SIDE_BY_SIDE,
    top_bottom = cv4l2.V4L2_MPEG_VIDEO_H264_SEI_FP_ARRANGEMENT_TYPE_TOP_BOTTOM,
    temporal = cv4l2.V4L2_MPEG_VIDEO_H264_SEI_FP_ARRANGEMENT_TYPE_TEMPORAL,
};

pub const MpegVideoH264FmoMapType = enum(u32) {
    interleaved_slices = cv4l2.V4L2_MPEG_VIDEO_H264_FMO_MAP_TYPE_INTERLEAVED_SLICES,
    scattered_slices = cv4l2.V4L2_MPEG_VIDEO_H264_FMO_MAP_TYPE_SCATTERED_SLICES,
    foreground_with_left_over = cv4l2.V4L2_MPEG_VIDEO_H264_FMO_MAP_TYPE_FOREGROUND_WITH_LEFT_OVER,
    box_out = cv4l2.V4L2_MPEG_VIDEO_H264_FMO_MAP_TYPE_BOX_OUT,
    raster_scan = cv4l2.V4L2_MPEG_VIDEO_H264_FMO_MAP_TYPE_RASTER_SCAN,
    wipe_scan = cv4l2.V4L2_MPEG_VIDEO_H264_FMO_MAP_TYPE_WIPE_SCAN,
    explicit = cv4l2.V4L2_MPEG_VIDEO_H264_FMO_MAP_TYPE_EXPLICIT,
};

pub const MpegVideoH264FmoChangeDir = enum(u32) {
    right = cv4l2.V4L2_MPEG_VIDEO_H264_FMO_CHANGE_DIR_RIGHT,
    left = cv4l2.V4L2_MPEG_VIDEO_H264_FMO_CHANGE_DIR_LEFT,
};

pub const MpegVideoH264HierarchicalCodingType = enum(u32) {
    b = cv4l2.V4L2_MPEG_VIDEO_H264_HIERARCHICAL_CODING_B,
    p = cv4l2.V4L2_MPEG_VIDEO_H264_HIERARCHICAL_CODING_P,
};

pub const MpegVideoMpeg4Level = enum(u32) {
    _0 = cv4l2.V4L2_MPEG_VIDEO_MPEG4_LEVEL_0,
    _0b = cv4l2.V4L2_MPEG_VIDEO_MPEG4_LEVEL_0B,
    _1 = cv4l2.V4L2_MPEG_VIDEO_MPEG4_LEVEL_1,
    _2 = cv4l2.V4L2_MPEG_VIDEO_MPEG4_LEVEL_2,
    _3 = cv4l2.V4L2_MPEG_VIDEO_MPEG4_LEVEL_3,
    _3b = cv4l2.V4L2_MPEG_VIDEO_MPEG4_LEVEL_3B,
    _4 = cv4l2.V4L2_MPEG_VIDEO_MPEG4_LEVEL_4,
    _5 = cv4l2.V4L2_MPEG_VIDEO_MPEG4_LEVEL_5,
};

pub const MpegVideoMpeg4Profile = enum(u32) {
    simple = cv4l2.V4L2_MPEG_VIDEO_MPEG4_PROFILE_SIMPLE,
    advanced_simple = cv4l2.V4L2_MPEG_VIDEO_MPEG4_PROFILE_ADVANCED_SIMPLE,
    core = cv4l2.V4L2_MPEG_VIDEO_MPEG4_PROFILE_CORE,
    simple_scalable = cv4l2.V4L2_MPEG_VIDEO_MPEG4_PROFILE_SIMPLE_SCALABLE,
    advanced_coding_efficiency = cv4l2.V4L2_MPEG_VIDEO_MPEG4_PROFILE_ADVANCED_CODING_EFFICIENCY,
};

pub const Vp8NumPartitions = enum(u32) {
    _1_partition = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_1_PARTITION,
    _2_partitions = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_2_PARTITIONS,
    _4_partitions = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_4_PARTITIONS,
    _8_partitions = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_8_PARTITIONS,
};

pub const Vp8NumRefFrames = enum(u32) {
    _1_ref_frame = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_1_REF_FRAME,
    _2_ref_frame = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_2_REF_FRAME,
    _3_ref_frame = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_3_REF_FRAME,
};

pub const Vp8GoldenFrameSel = enum(u32) {
    prev = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_GOLDEN_FRAME_USE_PREV,
    ref_period = cv4l2.V4L2_CID_MPEG_VIDEO_VPX_GOLDEN_FRAME_USE_REF_PERIOD,
};

pub const MpegVideoVp8Profile = enum(u32) {
    _0 = cv4l2.V4L2_MPEG_VIDEO_VP8_PROFILE_0,
    _1 = cv4l2.V4L2_MPEG_VIDEO_VP8_PROFILE_1,
    _2 = cv4l2.V4L2_MPEG_VIDEO_VP8_PROFILE_2,
    _3 = cv4l2.V4L2_MPEG_VIDEO_VP8_PROFILE_3,
};

pub const MpegVideoVp9Profile = enum(u32) {
    _0 = cv4l2.V4L2_MPEG_VIDEO_VP9_PROFILE_0,
    _1 = cv4l2.V4L2_MPEG_VIDEO_VP9_PROFILE_1,
    _2 = cv4l2.V4L2_MPEG_VIDEO_VP9_PROFILE_2,
    _3 = cv4l2.V4L2_MPEG_VIDEO_VP9_PROFILE_3,
};

pub const MpegVideoVp9Level = enum(u32) {
    _1_0 = cv4l2.V4L2_MPEG_VIDEO_VP9_LEVEL_1_0,
    _1_1 = cv4l2.V4L2_MPEG_VIDEO_VP9_LEVEL_1_1,
    _2_0 = cv4l2.V4L2_MPEG_VIDEO_VP9_LEVEL_2_0,
    _2_1 = cv4l2.V4L2_MPEG_VIDEO_VP9_LEVEL_2_1,
    _3_0 = cv4l2.V4L2_MPEG_VIDEO_VP9_LEVEL_3_0,
    _3_1 = cv4l2.V4L2_MPEG_VIDEO_VP9_LEVEL_3_1,
    _4_0 = cv4l2.V4L2_MPEG_VIDEO_VP9_LEVEL_4_0,
    _4_1 = cv4l2.V4L2_MPEG_VIDEO_VP9_LEVEL_4_1,
    _5_0 = cv4l2.V4L2_MPEG_VIDEO_VP9_LEVEL_5_0,
    _5_1 = cv4l2.V4L2_MPEG_VIDEO_VP9_LEVEL_5_1,
    _5_2 = cv4l2.V4L2_MPEG_VIDEO_VP9_LEVEL_5_2,
    _6_0 = cv4l2.V4L2_MPEG_VIDEO_VP9_LEVEL_6_0,
    _6_1 = cv4l2.V4L2_MPEG_VIDEO_VP9_LEVEL_6_1,
    _6_2 = cv4l2.V4L2_MPEG_VIDEO_VP9_LEVEL_6_2,
};

pub const MpegVideoHevcHierCodingType = enum(u32) {
    b = cv4l2.V4L2_MPEG_VIDEO_HEVC_HIERARCHICAL_CODING_B,
    p = cv4l2.V4L2_MPEG_VIDEO_HEVC_HIERARCHICAL_CODING_P,
};

pub const MpegVideoHevcProfile = enum(u32) {
    main = cv4l2.V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN,
    main_still_picture = cv4l2.V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_STILL_PICTURE,
    main_10 = cv4l2.V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_10,
};

pub const MpegVideoHevcLevel = enum(u32) {
    _1 = cv4l2.V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
    _2 = cv4l2.V4L2_MPEG_VIDEO_HEVC_LEVEL_2,
    _2_1 = cv4l2.V4L2_MPEG_VIDEO_HEVC_LEVEL_2_1,
    _3 = cv4l2.V4L2_MPEG_VIDEO_HEVC_LEVEL_3,
    _3_1 = cv4l2.V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1,
    _4 = cv4l2.V4L2_MPEG_VIDEO_HEVC_LEVEL_4,
    _4_1 = cv4l2.V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1,
    _5 = cv4l2.V4L2_MPEG_VIDEO_HEVC_LEVEL_5,
    _5_1 = cv4l2.V4L2_MPEG_VIDEO_HEVC_LEVEL_5_1,
    _5_2 = cv4l2.V4L2_MPEG_VIDEO_HEVC_LEVEL_5_2,
    _6 = cv4l2.V4L2_MPEG_VIDEO_HEVC_LEVEL_6,
    _6_1 = cv4l2.V4L2_MPEG_VIDEO_HEVC_LEVEL_6_1,
    _6_2 = cv4l2.V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2,
};

pub const MpegVideoHevcTier = enum(u32) {
    main = cv4l2.V4L2_MPEG_VIDEO_HEVC_TIER_MAIN,
    high = cv4l2.V4L2_MPEG_VIDEO_HEVC_TIER_HIGH,
};

pub const CidMpegVideoHevcLoopFilterMode = enum(u32) {
    disabled = cv4l2.V4L2_MPEG_VIDEO_HEVC_LOOP_FILTER_MODE_DISABLED,
    enabled = cv4l2.V4L2_MPEG_VIDEO_HEVC_LOOP_FILTER_MODE_ENABLED,
    disabled_at_slice_boundary = cv4l2.V4L2_MPEG_VIDEO_HEVC_LOOP_FILTER_MODE_DISABLED_AT_SLICE_BOUNDARY,
};

pub const CidMpegVideoHevcRefreshType = enum(u32) {
    none = cv4l2.V4L2_MPEG_VIDEO_HEVC_REFRESH_NONE,
    cra = cv4l2.V4L2_MPEG_VIDEO_HEVC_REFRESH_CRA,
    idr = cv4l2.V4L2_MPEG_VIDEO_HEVC_REFRESH_IDR,
};

pub const CidMpegVideoHevcSizeOfLengthField = enum(u32) {
    _0 = cv4l2.V4L2_MPEG_VIDEO_HEVC_SIZE_0,
    _1 = cv4l2.V4L2_MPEG_VIDEO_HEVC_SIZE_1,
    _2 = cv4l2.V4L2_MPEG_VIDEO_HEVC_SIZE_2,
    _4 = cv4l2.V4L2_MPEG_VIDEO_HEVC_SIZE_4,
};

pub const MpegVideoFrameSkipMode = enum(u32) {
    disabled = cv4l2.V4L2_MPEG_VIDEO_FRAME_SKIP_MODE_DISABLED,
    level_limit = cv4l2.V4L2_MPEG_VIDEO_FRAME_SKIP_MODE_LEVEL_LIMIT,
    buf_limit = cv4l2.V4L2_MPEG_VIDEO_FRAME_SKIP_MODE_BUF_LIMIT,
};

pub const MpegVideoAv1Profile = enum(u32) {
    main = cv4l2.V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN,
    high = cv4l2.V4L2_MPEG_VIDEO_AV1_PROFILE_HIGH,
    professional = cv4l2.V4L2_MPEG_VIDEO_AV1_PROFILE_PROFESSIONAL,
};

pub const MpegVideoAv1Level = enum(u32) {
    _2_0 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_2_0,
    _2_1 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_2_1,
    _2_2 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_2_2,
    _2_3 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_2_3,
    _3_0 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_3_0,
    _3_1 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_3_1,
    _3_2 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_3_2,
    _3_3 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_3_3,
    _4_0 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_4_0,
    _4_1 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_4_1,
    _4_2 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_4_2,
    _4_3 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_4_3,
    _5_0 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_5_0,
    _5_1 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_5_1,
    _5_2 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_5_2,
    _5_3 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_5_3,
    _6_0 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_6_0,
    _6_1 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_6_1,
    _6_2 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_6_2,
    _6_3 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_6_3,
    _7_0 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_7_0,
    _7_1 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_7_1,
    _7_2 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_7_2,
    _7_3 = cv4l2.V4L2_MPEG_VIDEO_AV1_LEVEL_7_3,
};

pub const MpegCx2341xVideoSpatialFilterMode = enum(u32) {
    manual = cv4l2.V4L2_MPEG_CX2341X_VIDEO_SPATIAL_FILTER_MODE_MANUAL,
    auto = cv4l2.V4L2_MPEG_CX2341X_VIDEO_SPATIAL_FILTER_MODE_AUTO,
};

pub const MpegCx2341xVideoLumaSpatialFilterType = enum(u32) {
    off = cv4l2.V4L2_MPEG_CX2341X_VIDEO_LUMA_SPATIAL_FILTER_TYPE_OFF,
    _1d_hor = cv4l2.V4L2_MPEG_CX2341X_VIDEO_LUMA_SPATIAL_FILTER_TYPE_1D_HOR,
    _1d_vert = cv4l2.V4L2_MPEG_CX2341X_VIDEO_LUMA_SPATIAL_FILTER_TYPE_1D_VERT,
    _2d_hv_separable = cv4l2.V4L2_MPEG_CX2341X_VIDEO_LUMA_SPATIAL_FILTER_TYPE_2D_HV_SEPARABLE,
    _2d_sym_non_separable = cv4l2.V4L2_MPEG_CX2341X_VIDEO_LUMA_SPATIAL_FILTER_TYPE_2D_SYM_NON_SEPARABLE,
};

pub const MpegCx2341xVideoChromaSpatialFilterType = enum(u32) {
    off = cv4l2.V4L2_MPEG_CX2341X_VIDEO_CHROMA_SPATIAL_FILTER_TYPE_OFF,
    _1d_hor = cv4l2.V4L2_MPEG_CX2341X_VIDEO_CHROMA_SPATIAL_FILTER_TYPE_1D_HOR,
};

pub const MpegCx2341xVideoTemporalFilterMode = enum(u32) {
    manual = cv4l2.V4L2_MPEG_CX2341X_VIDEO_TEMPORAL_FILTER_MODE_MANUAL,
    auto = cv4l2.V4L2_MPEG_CX2341X_VIDEO_TEMPORAL_FILTER_MODE_AUTO,
};

pub const MpegCx2341xVideoMedianFilterType = enum(u32) {
    off = cv4l2.V4L2_MPEG_CX2341X_VIDEO_MEDIAN_FILTER_TYPE_OFF,
    hor = cv4l2.V4L2_MPEG_CX2341X_VIDEO_MEDIAN_FILTER_TYPE_HOR,
    vert = cv4l2.V4L2_MPEG_CX2341X_VIDEO_MEDIAN_FILTER_TYPE_VERT,
    hor_vert = cv4l2.V4L2_MPEG_CX2341X_VIDEO_MEDIAN_FILTER_TYPE_HOR_VERT,
    diag = cv4l2.V4L2_MPEG_CX2341X_VIDEO_MEDIAN_FILTER_TYPE_DIAG,
};

pub const MpegMfc51VideoFrameSkipMode = enum(u32) {
    disabled = cv4l2.V4L2_MPEG_MFC51_VIDEO_FRAME_SKIP_MODE_DISABLED,
    level_limit = cv4l2.V4L2_MPEG_MFC51_VIDEO_FRAME_SKIP_MODE_LEVEL_LIMIT,
    buf_limit = cv4l2.V4L2_MPEG_MFC51_VIDEO_FRAME_SKIP_MODE_BUF_LIMIT,
};

pub const MpegMfc51VideoForceFrameType = enum(u32) {
    disabled = cv4l2.V4L2_MPEG_MFC51_VIDEO_FORCE_FRAME_TYPE_DISABLED,
    i_frame = cv4l2.V4L2_MPEG_MFC51_VIDEO_FORCE_FRAME_TYPE_I_FRAME,
    not_coded = cv4l2.V4L2_MPEG_MFC51_VIDEO_FORCE_FRAME_TYPE_NOT_CODED,
};

pub const ExposureAutoType = enum(u32) {
    auto = cv4l2.V4L2_EXPOSURE_AUTO,
    manual = cv4l2.V4L2_EXPOSURE_MANUAL,
    shutter_priority = cv4l2.V4L2_EXPOSURE_SHUTTER_PRIORITY,
    aperture_priority = cv4l2.V4L2_EXPOSURE_APERTURE_PRIORITY,
};

pub const AutoNPresetWhiteBalance = enum(u32) {
    manual = cv4l2.V4L2_WHITE_BALANCE_MANUAL,
    auto = cv4l2.V4L2_WHITE_BALANCE_AUTO,
    incandescent = cv4l2.V4L2_WHITE_BALANCE_INCANDESCENT,
    fluorescent = cv4l2.V4L2_WHITE_BALANCE_FLUORESCENT,
    fluorescent_h = cv4l2.V4L2_WHITE_BALANCE_FLUORESCENT_H,
    horizon = cv4l2.V4L2_WHITE_BALANCE_HORIZON,
    daylight = cv4l2.V4L2_WHITE_BALANCE_DAYLIGHT,
    flash = cv4l2.V4L2_WHITE_BALANCE_FLASH,
    cloudy = cv4l2.V4L2_WHITE_BALANCE_CLOUDY,
    shade = cv4l2.V4L2_WHITE_BALANCE_SHADE,
};

pub const IsoSensitivityAutoType = enum(u32) {
    manual = cv4l2.V4L2_ISO_SENSITIVITY_MANUAL,
    auto = cv4l2.V4L2_ISO_SENSITIVITY_AUTO,
};

pub const ExposureMetering = enum(u32) {
    average = cv4l2.V4L2_EXPOSURE_METERING_AVERAGE,
    center_weighted = cv4l2.V4L2_EXPOSURE_METERING_CENTER_WEIGHTED,
    spot = cv4l2.V4L2_EXPOSURE_METERING_SPOT,
    matrix = cv4l2.V4L2_EXPOSURE_METERING_MATRIX,
};

pub const SceneMode = enum(u32) {
    none = cv4l2.V4L2_SCENE_MODE_NONE,
    backlight = cv4l2.V4L2_SCENE_MODE_BACKLIGHT,
    beach_snow = cv4l2.V4L2_SCENE_MODE_BEACH_SNOW,
    candle_light = cv4l2.V4L2_SCENE_MODE_CANDLE_LIGHT,
    dawn_dusk = cv4l2.V4L2_SCENE_MODE_DAWN_DUSK,
    fall_colors = cv4l2.V4L2_SCENE_MODE_FALL_COLORS,
    fireworks = cv4l2.V4L2_SCENE_MODE_FIREWORKS,
    landscape = cv4l2.V4L2_SCENE_MODE_LANDSCAPE,
    night = cv4l2.V4L2_SCENE_MODE_NIGHT,
    party_indoor = cv4l2.V4L2_SCENE_MODE_PARTY_INDOOR,
    portrait = cv4l2.V4L2_SCENE_MODE_PORTRAIT,
    sports = cv4l2.V4L2_SCENE_MODE_SPORTS,
    sunset = cv4l2.V4L2_SCENE_MODE_SUNSET,
    text = cv4l2.V4L2_SCENE_MODE_TEXT,
};

pub const AutoFocusRange = enum(u32) {
    auto = cv4l2.V4L2_AUTO_FOCUS_RANGE_AUTO,
    normal = cv4l2.V4L2_AUTO_FOCUS_RANGE_NORMAL,
    macro = cv4l2.V4L2_AUTO_FOCUS_RANGE_MACRO,
    infinity = cv4l2.V4L2_AUTO_FOCUS_RANGE_INFINITY,
};

pub const Preemphasis = enum(u32) {
    disabled = cv4l2.V4L2_PREEMPHASIS_DISABLED,
    _50_us = cv4l2.V4L2_PREEMPHASIS_50_uS,
    _75_us = cv4l2.V4L2_PREEMPHASIS_75_uS,
};

pub const FlashLedMode = enum(u32) {
    none = cv4l2.V4L2_FLASH_LED_MODE_NONE,
    flash = cv4l2.V4L2_FLASH_LED_MODE_FLASH,
    torch = cv4l2.V4L2_FLASH_LED_MODE_TORCH,
};

pub const FlashStrobeSource = enum(u32) {
    software = cv4l2.V4L2_FLASH_STROBE_SOURCE_SOFTWARE,
    external = cv4l2.V4L2_FLASH_STROBE_SOURCE_EXTERNAL,
};

pub const JpegChromaSubsampling = enum(u32) {
    _444 = cv4l2.V4L2_JPEG_CHROMA_SUBSAMPLING_444,
    _422 = cv4l2.V4L2_JPEG_CHROMA_SUBSAMPLING_422,
    _420 = cv4l2.V4L2_JPEG_CHROMA_SUBSAMPLING_420,
    _411 = cv4l2.V4L2_JPEG_CHROMA_SUBSAMPLING_411,
    _410 = cv4l2.V4L2_JPEG_CHROMA_SUBSAMPLING_410,
    gray = cv4l2.V4L2_JPEG_CHROMA_SUBSAMPLING_GRAY,
};

pub const DvTxMode = enum(u32) {
    dvi_d = cv4l2.V4L2_DV_TX_MODE_DVI_D,
    hdmi = cv4l2.V4L2_DV_TX_MODE_HDMI,
};

pub const DvRgbRange = enum(u32) {
    auto = cv4l2.V4L2_DV_RGB_RANGE_AUTO,
    limited = cv4l2.V4L2_DV_RGB_RANGE_LIMITED,
    full = cv4l2.V4L2_DV_RGB_RANGE_FULL,
};

pub const DvItContentType = enum(u32) {
    graphics = cv4l2.V4L2_DV_IT_CONTENT_TYPE_GRAPHICS,
    photo = cv4l2.V4L2_DV_IT_CONTENT_TYPE_PHOTO,
    cinema = cv4l2.V4L2_DV_IT_CONTENT_TYPE_CINEMA,
    game = cv4l2.V4L2_DV_IT_CONTENT_TYPE_GAME,
    no_itc = cv4l2.V4L2_DV_IT_CONTENT_TYPE_NO_ITC,
};

pub const Deemphasis = enum(u32) {
    disabled = cv4l2.V4L2_DEEMPHASIS_DISABLED,
    _50_us = cv4l2.V4L2_DEEMPHASIS_50_uS,
    _75_us = cv4l2.V4L2_DEEMPHASIS_75_uS,
};

pub const DetectMdMode = enum(u32) {
    disabled = cv4l2.V4L2_DETECT_MD_MODE_DISABLED,
    global = cv4l2.V4L2_DETECT_MD_MODE_GLOBAL,
    threshold_grid = cv4l2.V4L2_DETECT_MD_MODE_THRESHOLD_GRID,
    region_grid = cv4l2.V4L2_DETECT_MD_MODE_REGION_GRID,
};

pub const StatelessH264DecodeMode = enum(u32) {
    slice_based = cv4l2.V4L2_STATELESS_H264_DECODE_MODE_SLICE_BASED,
    frame_based = cv4l2.V4L2_STATELESS_H264_DECODE_MODE_FRAME_BASED,
};

pub const StatelessH264StartCode = enum(u32) {
    none = cv4l2.V4L2_STATELESS_H264_START_CODE_NONE,
    annex_b = cv4l2.V4L2_STATELESS_H264_START_CODE_ANNEX_B,
};

pub const StatelessHevcDecodeMode = enum(u32) {
    slice_based = cv4l2.V4L2_STATELESS_HEVC_DECODE_MODE_SLICE_BASED,
    frame_based = cv4l2.V4L2_STATELESS_HEVC_DECODE_MODE_FRAME_BASED,
};

pub const StatelessHevcStartCode = enum(u32) {
    none = cv4l2.V4L2_STATELESS_HEVC_START_CODE_NONE,
    annex_b = cv4l2.V4L2_STATELESS_HEVC_START_CODE_ANNEX_B,
};

pub const Av1WarpModel = enum(u32) {
    identity = cv4l2.V4L2_AV1_WARP_MODEL_IDENTITY,
    translation = cv4l2.V4L2_AV1_WARP_MODEL_TRANSLATION,
    rotzoom = cv4l2.V4L2_AV1_WARP_MODEL_ROTZOOM,
    affine = cv4l2.V4L2_AV1_WARP_MODEL_AFFINE,
};

pub const Av1ReferenceFrame = enum(u32) {
    intra_frame = cv4l2.V4L2_AV1_REF_INTRA_FRAME,
    last_frame = cv4l2.V4L2_AV1_REF_LAST_FRAME,
    last2_frame = cv4l2.V4L2_AV1_REF_LAST2_FRAME,
    last3_frame = cv4l2.V4L2_AV1_REF_LAST3_FRAME,
    golden_frame = cv4l2.V4L2_AV1_REF_GOLDEN_FRAME,
    bwdref_frame = cv4l2.V4L2_AV1_REF_BWDREF_FRAME,
    altref2_frame = cv4l2.V4L2_AV1_REF_ALTREF2_FRAME,
    altref_frame = cv4l2.V4L2_AV1_REF_ALTREF_FRAME,
};

pub const Av1FrameRestorationType = enum(u32) {
    none = cv4l2.V4L2_AV1_FRAME_RESTORE_NONE,
    wiener = cv4l2.V4L2_AV1_FRAME_RESTORE_WIENER,
    sgrproj = cv4l2.V4L2_AV1_FRAME_RESTORE_SGRPROJ,
    switchable = cv4l2.V4L2_AV1_FRAME_RESTORE_SWITCHABLE,
};

pub const Av1SegmentFeature = enum(u32) {
    alt_q = cv4l2.V4L2_AV1_SEG_LVL_ALT_Q,
    alt_lf_y_v = cv4l2.V4L2_AV1_SEG_LVL_ALT_LF_Y_V,
    ref_frame = cv4l2.V4L2_AV1_SEG_LVL_REF_FRAME,
    ref_skip = cv4l2.V4L2_AV1_SEG_LVL_REF_SKIP,
    ref_globalmv = cv4l2.V4L2_AV1_SEG_LVL_REF_GLOBALMV,
    max = cv4l2.V4L2_AV1_SEG_LVL_MAX,
};

pub const Av1FrameType = enum(u32) {
    key_frame = cv4l2.V4L2_AV1_KEY_FRAME,
    inter_frame = cv4l2.V4L2_AV1_INTER_FRAME,
    intra_only_frame = cv4l2.V4L2_AV1_INTRA_ONLY_FRAME,
    switch_frame = cv4l2.V4L2_AV1_SWITCH_FRAME,
};

pub const Av1InterpolationFilter = enum(u32) {
    eighttap = cv4l2.V4L2_AV1_INTERPOLATION_FILTER_EIGHTTAP,
    eighttap_smooth = cv4l2.V4L2_AV1_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH,
    eighttap_sharp = cv4l2.V4L2_AV1_INTERPOLATION_FILTER_EIGHTTAP_SHARP,
    bilinear = cv4l2.V4L2_AV1_INTERPOLATION_FILTER_BILINEAR,
    switchable = cv4l2.V4L2_AV1_INTERPOLATION_FILTER_SWITCHABLE,
};

pub const Av1TxMode = enum(u32) {
    only_4x4 = cv4l2.V4L2_AV1_TX_MODE_ONLY_4X4,
    largest = cv4l2.V4L2_AV1_TX_MODE_LARGEST,
    select = cv4l2.V4L2_AV1_TX_MODE_SELECT,
};

pub const Field = enum(u32) {
    any = cv4l2.V4L2_FIELD_ANY,
    none = cv4l2.V4L2_FIELD_NONE,
    top = cv4l2.V4L2_FIELD_TOP,
    bottom = cv4l2.V4L2_FIELD_BOTTOM,
    interlaced = cv4l2.V4L2_FIELD_INTERLACED,
    seq_tb = cv4l2.V4L2_FIELD_SEQ_TB,
    seq_bt = cv4l2.V4L2_FIELD_SEQ_BT,
    alternate = cv4l2.V4L2_FIELD_ALTERNATE,
    interlaced_tb = cv4l2.V4L2_FIELD_INTERLACED_TB,
    interlaced_bt = cv4l2.V4L2_FIELD_INTERLACED_BT,
};

pub const BufType = enum(u32) {
    video_capture = cv4l2.V4L2_BUF_TYPE_VIDEO_CAPTURE,
    video_output = cv4l2.V4L2_BUF_TYPE_VIDEO_OUTPUT,
    video_overlay = cv4l2.V4L2_BUF_TYPE_VIDEO_OVERLAY,
    vbi_capture = cv4l2.V4L2_BUF_TYPE_VBI_CAPTURE,
    vbi_output = cv4l2.V4L2_BUF_TYPE_VBI_OUTPUT,
    sliced_vbi_capture = cv4l2.V4L2_BUF_TYPE_SLICED_VBI_CAPTURE,
    sliced_vbi_output = cv4l2.V4L2_BUF_TYPE_SLICED_VBI_OUTPUT,
    video_output_overlay = cv4l2.V4L2_BUF_TYPE_VIDEO_OUTPUT_OVERLAY,
    video_capture_mplane = cv4l2.V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE,
    video_output_mplane = cv4l2.V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE,
    sdr_capture = cv4l2.V4L2_BUF_TYPE_SDR_CAPTURE,
    sdr_output = cv4l2.V4L2_BUF_TYPE_SDR_OUTPUT,
    meta_capture = cv4l2.V4L2_BUF_TYPE_META_CAPTURE,
    meta_output = cv4l2.V4L2_BUF_TYPE_META_OUTPUT,
    private = cv4l2.V4L2_BUF_TYPE_PRIVATE,
};

pub const TunerType = enum(u32) {
    radio = cv4l2.V4L2_TUNER_RADIO,
    analog_tv = cv4l2.V4L2_TUNER_ANALOG_TV,
    digital_tv = cv4l2.V4L2_TUNER_DIGITAL_TV,
    sdr = cv4l2.V4L2_TUNER_SDR,
    rf = cv4l2.V4L2_TUNER_RF,
};

pub const Memory = enum(u32) {
    mmap = cv4l2.V4L2_MEMORY_MMAP,
    userptr = cv4l2.V4L2_MEMORY_USERPTR,
    overlay = cv4l2.V4L2_MEMORY_OVERLAY,
    dmabuf = cv4l2.V4L2_MEMORY_DMABUF,
};

pub const Colorspace = enum(u32) {
    default = cv4l2.V4L2_COLORSPACE_DEFAULT,
    smpte170m = cv4l2.V4L2_COLORSPACE_SMPTE170M,
    smpte240m = cv4l2.V4L2_COLORSPACE_SMPTE240M,
    rec709 = cv4l2.V4L2_COLORSPACE_REC709,
    bt878 = cv4l2.V4L2_COLORSPACE_BT878,
    _470_system_m = cv4l2.V4L2_COLORSPACE_470_SYSTEM_M,
    _470_system_bg = cv4l2.V4L2_COLORSPACE_470_SYSTEM_BG,
    jpeg = cv4l2.V4L2_COLORSPACE_JPEG,
    srgb = cv4l2.V4L2_COLORSPACE_SRGB,
    oprgb = cv4l2.V4L2_COLORSPACE_OPRGB,
    bt2020 = cv4l2.V4L2_COLORSPACE_BT2020,
    raw = cv4l2.V4L2_COLORSPACE_RAW,
    dci_p3 = cv4l2.V4L2_COLORSPACE_DCI_P3,
};

pub const XferFunc = enum(u32) {
    default = cv4l2.V4L2_XFER_FUNC_DEFAULT,
    _709 = cv4l2.V4L2_XFER_FUNC_709,
    srgb = cv4l2.V4L2_XFER_FUNC_SRGB,
    oprgb = cv4l2.V4L2_XFER_FUNC_OPRGB,
    smpte240m = cv4l2.V4L2_XFER_FUNC_SMPTE240M,
    none = cv4l2.V4L2_XFER_FUNC_NONE,
    dci_p3 = cv4l2.V4L2_XFER_FUNC_DCI_P3,
    smpte2084 = cv4l2.V4L2_XFER_FUNC_SMPTE2084,
};

pub const YcbcrEncoding = enum(u32) {
    default = cv4l2.V4L2_YCBCR_ENC_DEFAULT,
    _601 = cv4l2.V4L2_YCBCR_ENC_601,
    _709 = cv4l2.V4L2_YCBCR_ENC_709,
    xv601 = cv4l2.V4L2_YCBCR_ENC_XV601,
    xv709 = cv4l2.V4L2_YCBCR_ENC_XV709,
    sycc = cv4l2.V4L2_YCBCR_ENC_SYCC,
    bt2020 = cv4l2.V4L2_YCBCR_ENC_BT2020,
    bt2020_const_lum = cv4l2.V4L2_YCBCR_ENC_BT2020_CONST_LUM,
    smpte240m = cv4l2.V4L2_YCBCR_ENC_SMPTE240M,
};

pub const HsvEncoding = enum(u32) {
    _180 = cv4l2.V4L2_HSV_ENC_180,
    _256 = cv4l2.V4L2_HSV_ENC_256,
};

pub const Quantization = enum(u32) {
    default = cv4l2.V4L2_QUANTIZATION_DEFAULT,
    full_range = cv4l2.V4L2_QUANTIZATION_FULL_RANGE,
    lim_range = cv4l2.V4L2_QUANTIZATION_LIM_RANGE,
};

pub const Priority = enum(u32) {
    unset = cv4l2.V4L2_PRIORITY_UNSET,
    background = cv4l2.V4L2_PRIORITY_BACKGROUND,
    interactive = cv4l2.V4L2_PRIORITY_INTERACTIVE,
    record = cv4l2.V4L2_PRIORITY_RECORD,
    default = cv4l2.V4L2_PRIORITY_DEFAULT,
};

pub const Frmsizetypes = enum(u32) {
    discrete = cv4l2.V4L2_FRMSIZE_TYPE_DISCRETE,
    continuous = cv4l2.V4L2_FRMSIZE_TYPE_CONTINUOUS,
    stepwise = cv4l2.V4L2_FRMSIZE_TYPE_STEPWISE,
};

pub const Frmivaltypes = enum(u32) {
    discrete = cv4l2.V4L2_FRMIVAL_TYPE_DISCRETE,
    continuous = cv4l2.V4L2_FRMIVAL_TYPE_CONTINUOUS,
    stepwise = cv4l2.V4L2_FRMIVAL_TYPE_STEPWISE,
};

pub const CtrlType = enum(u32) {
    integer = cv4l2.V4L2_CTRL_TYPE_INTEGER,
    boolean = cv4l2.V4L2_CTRL_TYPE_BOOLEAN,
    menu = cv4l2.V4L2_CTRL_TYPE_MENU,
    button = cv4l2.V4L2_CTRL_TYPE_BUTTON,
    integer64 = cv4l2.V4L2_CTRL_TYPE_INTEGER64,
    ctrl_class = cv4l2.V4L2_CTRL_TYPE_CTRL_CLASS,
    string = cv4l2.V4L2_CTRL_TYPE_STRING,
    bitmask = cv4l2.V4L2_CTRL_TYPE_BITMASK,
    integer_menu = cv4l2.V4L2_CTRL_TYPE_INTEGER_MENU,
    U8 = cv4l2.V4L2_CTRL_TYPE_U8,
    U16 = cv4l2.V4L2_CTRL_TYPE_U16,
    U32 = cv4l2.V4L2_CTRL_TYPE_U32,
    area = cv4l2.V4L2_CTRL_TYPE_AREA,
    hdr10_cll_info = cv4l2.V4L2_CTRL_TYPE_HDR10_CLL_INFO,
    hdr10_mastering_display = cv4l2.V4L2_CTRL_TYPE_HDR10_MASTERING_DISPLAY,
    h264_sps = cv4l2.V4L2_CTRL_TYPE_H264_SPS,
    h264_pps = cv4l2.V4L2_CTRL_TYPE_H264_PPS,
    h264_scaling_matrix = cv4l2.V4L2_CTRL_TYPE_H264_SCALING_MATRIX,
    h264_slice_params = cv4l2.V4L2_CTRL_TYPE_H264_SLICE_PARAMS,
    h264_decode_params = cv4l2.V4L2_CTRL_TYPE_H264_DECODE_PARAMS,
    h264_pred_weights = cv4l2.V4L2_CTRL_TYPE_H264_PRED_WEIGHTS,
    fwht_params = cv4l2.V4L2_CTRL_TYPE_FWHT_PARAMS,
    vp8_frame = cv4l2.V4L2_CTRL_TYPE_VP8_FRAME,
    mpeg2_quantisation = cv4l2.V4L2_CTRL_TYPE_MPEG2_QUANTISATION,
    mpeg2_sequence = cv4l2.V4L2_CTRL_TYPE_MPEG2_SEQUENCE,
    mpeg2_picture = cv4l2.V4L2_CTRL_TYPE_MPEG2_PICTURE,
    vp9_compressed_hdr = cv4l2.V4L2_CTRL_TYPE_VP9_COMPRESSED_HDR,
    vp9_frame = cv4l2.V4L2_CTRL_TYPE_VP9_FRAME,
    hevc_sps = cv4l2.V4L2_CTRL_TYPE_HEVC_SPS,
    hevc_pps = cv4l2.V4L2_CTRL_TYPE_HEVC_PPS,
    hevc_slice_params = cv4l2.V4L2_CTRL_TYPE_HEVC_SLICE_PARAMS,
    hevc_scaling_matrix = cv4l2.V4L2_CTRL_TYPE_HEVC_SCALING_MATRIX,
    hevc_decode_params = cv4l2.V4L2_CTRL_TYPE_HEVC_DECODE_PARAMS,
    av1_sequence = cv4l2.V4L2_CTRL_TYPE_AV1_SEQUENCE,
    av1_tile_group_entry = cv4l2.V4L2_CTRL_TYPE_AV1_TILE_GROUP_ENTRY,
    av1_frame = cv4l2.V4L2_CTRL_TYPE_AV1_FRAME,
    av1_film_grain = cv4l2.V4L2_CTRL_TYPE_AV1_FILM_GRAIN,
};

pub const MbusPixelcode = enum(u32) {
    fixed = cv4l2.V4L2_MBUS_FMT_FIXED,
    rgb444_2x8_padhi_be = cv4l2.V4L2_MBUS_FMT_RGB444_2X8_PADHI_BE,
    rgb444_2x8_padhi_le = cv4l2.V4L2_MBUS_FMT_RGB444_2X8_PADHI_LE,
    rgb555_2x8_padhi_be = cv4l2.V4L2_MBUS_FMT_RGB555_2X8_PADHI_BE,
    rgb555_2x8_padhi_le = cv4l2.V4L2_MBUS_FMT_RGB555_2X8_PADHI_LE,
    bgr565_2x8_be = cv4l2.V4L2_MBUS_FMT_BGR565_2X8_BE,
    bgr565_2x8_le = cv4l2.V4L2_MBUS_FMT_BGR565_2X8_LE,
    rgb565_2x8_be = cv4l2.V4L2_MBUS_FMT_RGB565_2X8_BE,
    rgb565_2x8_le = cv4l2.V4L2_MBUS_FMT_RGB565_2X8_LE,
    rgb666_1x18 = cv4l2.V4L2_MBUS_FMT_RGB666_1X18,
    rgb888_1x24 = cv4l2.V4L2_MBUS_FMT_RGB888_1X24,
    rgb888_2x12_be = cv4l2.V4L2_MBUS_FMT_RGB888_2X12_BE,
    rgb888_2x12_le = cv4l2.V4L2_MBUS_FMT_RGB888_2X12_LE,
    argb8888_1x32 = cv4l2.V4L2_MBUS_FMT_ARGB8888_1X32,
    y8_1x8 = cv4l2.V4L2_MBUS_FMT_Y8_1X8,
    uv8_1x8 = cv4l2.V4L2_MBUS_FMT_UV8_1X8,
    uyvy8_1_5x8 = cv4l2.V4L2_MBUS_FMT_UYVY8_1_5X8,
    vyuy8_1_5x8 = cv4l2.V4L2_MBUS_FMT_VYUY8_1_5X8,
    yuyv8_1_5x8 = cv4l2.V4L2_MBUS_FMT_YUYV8_1_5X8,
    yvyu8_1_5x8 = cv4l2.V4L2_MBUS_FMT_YVYU8_1_5X8,
    uyvy8_2x8 = cv4l2.V4L2_MBUS_FMT_UYVY8_2X8,
    vyuy8_2x8 = cv4l2.V4L2_MBUS_FMT_VYUY8_2X8,
    yuyv8_2x8 = cv4l2.V4L2_MBUS_FMT_YUYV8_2X8,
    yvyu8_2x8 = cv4l2.V4L2_MBUS_FMT_YVYU8_2X8,
    y10_1x10 = cv4l2.V4L2_MBUS_FMT_Y10_1X10,
    uyvy10_2x10 = cv4l2.V4L2_MBUS_FMT_UYVY10_2X10,
    vyuy10_2x10 = cv4l2.V4L2_MBUS_FMT_VYUY10_2X10,
    yuyv10_2x10 = cv4l2.V4L2_MBUS_FMT_YUYV10_2X10,
    yvyu10_2x10 = cv4l2.V4L2_MBUS_FMT_YVYU10_2X10,
    y12_1x12 = cv4l2.V4L2_MBUS_FMT_Y12_1X12,
    uyvy8_1x16 = cv4l2.V4L2_MBUS_FMT_UYVY8_1X16,
    vyuy8_1x16 = cv4l2.V4L2_MBUS_FMT_VYUY8_1X16,
    yuyv8_1x16 = cv4l2.V4L2_MBUS_FMT_YUYV8_1X16,
    yvyu8_1x16 = cv4l2.V4L2_MBUS_FMT_YVYU8_1X16,
    ydyuydyv8_1x16 = cv4l2.V4L2_MBUS_FMT_YDYUYDYV8_1X16,
    uyvy10_1x20 = cv4l2.V4L2_MBUS_FMT_UYVY10_1X20,
    vyuy10_1x20 = cv4l2.V4L2_MBUS_FMT_VYUY10_1X20,
    yuyv10_1x20 = cv4l2.V4L2_MBUS_FMT_YUYV10_1X20,
    yvyu10_1x20 = cv4l2.V4L2_MBUS_FMT_YVYU10_1X20,
    yuv10_1x30 = cv4l2.V4L2_MBUS_FMT_YUV10_1X30,
    ayuv8_1x32 = cv4l2.V4L2_MBUS_FMT_AYUV8_1X32,
    uyvy12_2x12 = cv4l2.V4L2_MBUS_FMT_UYVY12_2X12,
    vyuy12_2x12 = cv4l2.V4L2_MBUS_FMT_VYUY12_2X12,
    yuyv12_2x12 = cv4l2.V4L2_MBUS_FMT_YUYV12_2X12,
    yvyu12_2x12 = cv4l2.V4L2_MBUS_FMT_YVYU12_2X12,
    uyvy12_1x24 = cv4l2.V4L2_MBUS_FMT_UYVY12_1X24,
    vyuy12_1x24 = cv4l2.V4L2_MBUS_FMT_VYUY12_1X24,
    yuyv12_1x24 = cv4l2.V4L2_MBUS_FMT_YUYV12_1X24,
    yvyu12_1x24 = cv4l2.V4L2_MBUS_FMT_YVYU12_1X24,
    sbggr8_1x8 = cv4l2.V4L2_MBUS_FMT_SBGGR8_1X8,
    sgbrg8_1x8 = cv4l2.V4L2_MBUS_FMT_SGBRG8_1X8,
    sgrbg8_1x8 = cv4l2.V4L2_MBUS_FMT_SGRBG8_1X8,
    srggb8_1x8 = cv4l2.V4L2_MBUS_FMT_SRGGB8_1X8,
    sbggr10_alaw8_1x8 = cv4l2.V4L2_MBUS_FMT_SBGGR10_ALAW8_1X8,
    sgbrg10_alaw8_1x8 = cv4l2.V4L2_MBUS_FMT_SGBRG10_ALAW8_1X8,
    sgrbg10_alaw8_1x8 = cv4l2.V4L2_MBUS_FMT_SGRBG10_ALAW8_1X8,
    srggb10_alaw8_1x8 = cv4l2.V4L2_MBUS_FMT_SRGGB10_ALAW8_1X8,
    sbggr10_dpcm8_1x8 = cv4l2.V4L2_MBUS_FMT_SBGGR10_DPCM8_1X8,
    sgbrg10_dpcm8_1x8 = cv4l2.V4L2_MBUS_FMT_SGBRG10_DPCM8_1X8,
    sgrbg10_dpcm8_1x8 = cv4l2.V4L2_MBUS_FMT_SGRBG10_DPCM8_1X8,
    srggb10_dpcm8_1x8 = cv4l2.V4L2_MBUS_FMT_SRGGB10_DPCM8_1X8,
    sbggr10_2x8_padhi_be = cv4l2.V4L2_MBUS_FMT_SBGGR10_2X8_PADHI_BE,
    sbggr10_2x8_padhi_le = cv4l2.V4L2_MBUS_FMT_SBGGR10_2X8_PADHI_LE,
    sbggr10_2x8_padlo_be = cv4l2.V4L2_MBUS_FMT_SBGGR10_2X8_PADLO_BE,
    sbggr10_2x8_padlo_le = cv4l2.V4L2_MBUS_FMT_SBGGR10_2X8_PADLO_LE,
    sbggr10_1x10 = cv4l2.V4L2_MBUS_FMT_SBGGR10_1X10,
    sgbrg10_1x10 = cv4l2.V4L2_MBUS_FMT_SGBRG10_1X10,
    sgrbg10_1x10 = cv4l2.V4L2_MBUS_FMT_SGRBG10_1X10,
    srggb10_1x10 = cv4l2.V4L2_MBUS_FMT_SRGGB10_1X10,
    sbggr12_1x12 = cv4l2.V4L2_MBUS_FMT_SBGGR12_1X12,
    sgbrg12_1x12 = cv4l2.V4L2_MBUS_FMT_SGBRG12_1X12,
    sgrbg12_1x12 = cv4l2.V4L2_MBUS_FMT_SGRBG12_1X12,
    srggb12_1x12 = cv4l2.V4L2_MBUS_FMT_SRGGB12_1X12,
    jpeg_1x8 = cv4l2.V4L2_MBUS_FMT_JPEG_1X8,
    s5c_uyvy_jpeg_1x8 = cv4l2.V4L2_MBUS_FMT_S5C_UYVY_JPEG_1X8,
    ahsv8888_1x32 = cv4l2.V4L2_MBUS_FMT_AHSV8888_1X32,
};

pub const SubdevFormatWhence = enum(u32) {
    try_ = cv4l2.V4L2_SUBDEV_FORMAT_TRY,
    active = cv4l2.V4L2_SUBDEV_FORMAT_ACTIVE,
};

fn format_bits(value: anytype, writer: anytype) !void {
    try writer.print("[", .{});
    var first = true;
    inline for (std.meta.fields(@TypeOf(value))) |field| {
        if ((field.type == bool) and @field(value, field.name)) {
            if (first) {
                try writer.print("{s}", .{field.name});
                first = false;
            } else {
                try writer.print(", {s}", .{field.name});
            }
        }
    }
    try writer.print("]", .{});
}

fn format_struct(struct_: anytype, writer: anytype) !void {
    var first: bool = true;
    inline for (std.meta.fields(@TypeOf(struct_))) |field| {
        if (!first) {
            try writer.writeAll(", ");
        }
        first = false;
        const value = @field(struct_, field.name);
        switch (@typeInfo(field.type)) {
            .@"enum" => try writer.print("{s}={s}", .{ field.name, @tagName(value) }),
            .pointer => try writer.print("{s}={s}", .{ field.name, value }),
            .int => try writer.print("{s}={}", .{ field.name, value }),
            .@"struct" => try writer.print("{s}={f}", .{ field.name, value }),
            .array => |arr_info| {
                if (arr_info.child == u8) {
                    try writer.print("{s}=\"{s}\"", .{ field.name, value });
                }
            },
            else => {},
        }
    }
}

pub const ControlFlags = packed struct(u32) {
    DISABLED: bool,
    GRABBED: bool,
    READ_ONLY: bool,
    UPDATE: bool,
    INACTIVE: bool,
    SLIDER: bool,
    WRITE_ONLY: bool,
    VOLATILE: bool,
    HAS_PAYLOAD: bool,
    EXECUTE_ON_WRITE: bool,
    MODIFY_LAYOUT: bool,
    DYNAMIC_ARRAY: bool,
    _reserved: u18,
    NEXT_COMPOUND: bool,
    NEXT_CTRL: bool,

    pub fn format(self: ControlFlags, writer: anytype) !void {
        try format_bits(self, writer);
    }
};

pub const Capabilities = packed struct(u32) {
    VIDEO_CAPTURE: bool, // Is a video capture device
    VIDEO_OUTPUT: bool, // Is a video output device
    VIDEO_OVERLAY: bool, // Can do video overlay
    _RESERVED1: bool,
    VBI_CAPTURE: bool, // Is a raw VBI capture device
    VBI_OUTPUT: bool, // Is a raw VBI output device
    SLICED_VBI_CAPTURE: bool, // Is a sliced VBI capture device
    SLICED_VBI_OUTPUT: bool, // Is a sliced VBI output device
    RDS_CAPTURE: bool, // RDS data capture
    VIDEO_OUTPUT_OVERLAY: bool, // Can do video output overlay
    HW_FREQ_SEEK: bool, // Can do hardware frequency seek
    RDS_OUTPUT: bool, // Is an RDS encoder
    VIDEO_CAPTURE_MPLANE: bool,
    VIDEO_OUTPUT_MPLANE: bool,
    VIDEO_M2M_MPLANE: bool,
    VIDEO_M2M: bool,
    TUNER: bool, // has a tuner
    AUDIO: bool, // has audio support
    RADIO: bool, // is a radio device
    MODULATOR: bool, // has a modulator
    SDR_CAPTURE: bool, // Is a SDR capture device
    EXT_PIX_FORMAT: bool, // Supports the extended pixel format
    SDR_OUTPUT: bool, // Is a SDR output device
    META_CAPTURE: bool, // Is a metadata capture device
    READWRITE: bool, // reawrite systemcalls */
    _RESERVED2: bool, // async O */
    STREAMING: bool, // streaming O ioctls */
    META_OUTPUT: bool, // Is a metadata output device
    TOUCH: bool, // Is a touch device
    IO_MC: bool, // Is input/output controlled by the media controller
    _RESERVED3: bool,
    DEVICE_CAPS: bool, // sets device capabilities field

    pub fn format(self: Capabilities, writer: anytype) !void {
        try format_bits(self, writer);
    }

    pub inline fn toInt(self: Capabilities) u32 {
        return @as(u32, @bitCast(self));
    }
};

pub const BufferCapabilities = packed struct(u32) {
    mmap: bool,
    userptr: bool,
    dmabuf: bool,
    requests: bool,
    orphaned_bufs: bool,
    m2m_hold_capture_buf: bool,
    mmap_cache_hints: bool,
    max_num_buffers: bool,
    remove_bufs: bool,
    _reserved1: bool,
    _reserved2: bool,
    _reserved3: bool,
    _reserved4: bool,
    _reserved5: bool,
    _reserved6: bool,
    _reserved7: bool,
    _reserved8: bool,
    _reserved9: bool,
    _reserved10: bool,
    _reserved11: bool,
    _reserved12: bool,
    _reserved13: bool,
    _reserved14: bool,
    _reserved15: bool,
    _reserved16: bool,
    _reserved17: bool,
    _reserved18: bool,
    _reserved19: bool,
    _reserved20: bool,
    _reserved21: bool,
    _reserved22: bool,
    _reserved23: bool,

    pub fn format(self: BufferCapabilities, writer: anytype) !void {
        try format_bits(self, writer);
    }
};

pub const BufferFlags = packed struct(u32) {
    mapped: bool,
    queued: bool,
    done: bool,
    @"error": bool,
    in_request: bool,
    keyframe: bool,
    pframe: bool,
    bframe: bool,
    timecode: bool,
    prepared: bool,
    no_cache_invalidate: bool,
    no_cache_clean: bool,
    m2m_hold_capture_buf: bool,
    timestamp_mask: bool,
    timestamp_monotonic: bool,
    timestamp_copy: bool,
    _reserved1: bool,
    _reserved2: bool,
    _reserved3: bool,
    _reserved4: bool,
    _reserved5: bool,
    _reserved6: bool,
    _reserved7: bool,
    _reserved8: bool,
    _reserved9: bool,
    _reserved10: bool,
    _reserved11: bool,
    _reserved12: bool,
    _reserved13: bool,
    _reserved14: bool,
    _reserved15: bool,
    request_fd: bool,

    pub fn format(self: BufferFlags, writer: anytype) !void {
        try format_bits(self, writer);
    }
};

pub const FmtFlags = packed struct(u32) {
    compressed: bool,
    emulated: bool,
    continuous_bytestream: bool,
    dyn_resolution: bool,
    enc_cap_frame_interval: bool,
    csc_colorspace: bool,
    csc_xfer_func: bool,
    csc_ycbcr_enc: bool, // == V4L2_FMT_FLAG_CSC_YCBCR_ENC == V4L2_FMT_FLAG_CSC_HSV_ENC
    csc_quantization: bool,
    _reserved: u23,

    pub fn format(self: FmtFlags, writer: anytype) !void {
        try format_bits(self, writer);
    }
};
pub const InputCapabilities = packed struct(u32) {
    _reserved0: bool,
    DV_TIMINGS: bool,
    STD: bool,
    NATIVE_SIZE: bool,
    _reserved: u28,

    pub fn format(self: InputCapabilities, writer: anytype) !void {
        try format_bits(self, writer);
    }
};

pub const InputStatusFlags = packed struct(u32) {
    no_power: bool,
    no_signal: bool,
    no_color: bool,
    _reserved: u29,

    pub fn format(self: InputStatusFlags, writer: anytype) !void {
        try format_bits(self, writer);
    }
};

pub const StandardID = packed struct(u64) {
    pal_b: bool,
    pal_b1: bool,
    pal_g: bool,
    pal_h: bool,
    pal_i: bool,
    pal_d: bool,
    pal_d1: bool,
    pal_k: bool,
    pal_m: bool,
    pal_n: bool,
    pal_nc: bool,
    pal_60: bool,
    ntsc_m: bool,
    ntsc_m_jp: bool,
    ntsc_443: bool,
    ntsc_m_kr: bool,
    secam_b: bool,
    secam_d: bool,
    secam_g: bool,
    secam_h: bool,
    secam_k: bool,
    secam_k1: bool,
    secam_l: bool,
    secam_lc: bool,
    atsc_8_vsb: bool,
    atsc_16_vsb: bool,
    reserved: u38,

    pub fn format(self: StandardID, writer: anytype) !void {
        try format_bits(self, writer);
    }
};

pub const PixelFormatFlags = extern struct {
    premul_alpha: bool,
    set_csc: bool,
};

pub const Edid = extern struct {
    pad: u32,
    start_block: u32,
    blocks: u32,
    reserved: [5]u32,
    edid: *u8,
};

pub const CtrlH264Sps = extern struct {
    profile_idc: u8,
    constraint_set_flags: u8,
    level_idc: u8,
    seq_parameter_set_id: u8,
    chroma_format_idc: u8,
    bit_depth_luma_minus8: u8,
    bit_depth_chroma_minus8: u8,
    log2_max_frame_num_minus4: u8,
    pic_order_cnt_type: u8,
    log2_max_pic_order_cnt_lsb_minus4: u8,
    max_num_ref_frames: u8,
    num_ref_frames_in_pic_order_cnt_cycle: u8,
    offset_for_ref_frame: [255]i32,
    offset_for_non_ref_pic: i32,
    offset_for_top_to_bottom_field: i32,
    pic_width_in_mbs_minus1: u16,
    pic_height_in_map_units_minus1: u16,
    flags: u32,
};

pub const CtrlH264Pps = extern struct {
    pic_parameter_set_id: u8,
    seq_parameter_set_id: u8,
    num_slice_groups_minus1: u8,
    num_ref_idx_l0_default_active_minus1: u8,
    num_ref_idx_l1_default_active_minus1: u8,
    weighted_bipred_idc: u8,
    pic_init_qp_minus26: i8,
    pic_init_qs_minus26: i8,
    chroma_qp_index_offset: i8,
    second_chroma_qp_index_offset: i8,
    flags: u16,
};

pub const CtrlH264ScalingMatrix = extern struct {
    scaling_list_4x4: [6][15:0]u8,
    scaling_list_8x8: [6][63:0]u8,
};

pub const H264WeightFactors = extern struct {
    luma_weight: [32]i16,
    luma_offset: [32]i16,
    chroma_weight: [32][2]i16,
    chroma_offset: [32][2]i16,
};

pub const CtrlH264PredWeights = extern struct {
    luma_log2_weight_denom: u16,
    chroma_log2_weight_denom: u16,
    weight_factors: [2]H264WeightFactors,
};

pub const H264Reference = extern struct {
    fields: u8,
    index: u8,
};

pub const CtrlH264SliceParams = extern struct {
    header_bit_size: u32,
    first_mb_in_slice: u32,
    slice_type: u8,
    colour_plane_id: u8,
    redundant_pic_cnt: u8,
    cabac_init_idc: u8,
    slice_qp_delta: i8,
    slice_qs_delta: i8,
    disable_deblocking_filter_idc: u8,
    slice_alpha_c0_offset_div2: i8,
    slice_beta_offset_div2: i8,
    num_ref_idx_l0_active_minus1: u8,
    num_ref_idx_l1_active_minus1: u8,
    reserved: u8,
    ref_pic_list0: [32]H264Reference,
    ref_pic_list1: [32]H264Reference,
    flags: u32,
};

pub const H264DpbEntry = extern struct {
    reference_ts: u64,
    pic_num: u32,
    frame_num: u16,
    fields: u8,
    reserved: [4:0]u8,
    top_field_order_cnt: i32,
    bottom_field_order_cnt: i32,
    flags: u32,
};

pub const CtrlH264DecodeParams = extern struct {
    dpb: [16]H264DpbEntry,
    nal_ref_idc: u16,
    frame_num: u16,
    top_field_order_cnt: i32,
    bottom_field_order_cnt: i32,
    idr_pic_id: u16,
    pic_order_cnt_lsb: u16,
    delta_pic_order_cnt_bottom: i32,
    delta_pic_order_cnt0: i32,
    delta_pic_order_cnt1: i32,
    dec_ref_pic_marking_bit_size: u32,
    pic_order_cnt_bit_size: u32,
    slice_group_change_cycle: u32,
    reserved: u32,
    flags: u32,
};

pub const CtrlFwhtParams = extern struct {
    backward_ref_ts: u64,
    version: u32,
    width: u32,
    height: u32,
    flags: u32,
    colorspace: u32,
    xfer_func: u32,
    ycbcr_enc: u32,
    quantization: u32,
};

pub const Vp8Segment = extern struct {
    quant_update: [4]i8,
    lf_update: [4]i8,
    segment_probs: [2:0]u8,
    padding: u8,
    flags: u32,
};

pub const Vp8LoopFilter = extern struct {
    ref_frm_delta: [4]i8,
    mb_mode_delta: [4]i8,
    sharpness_level: u8,
    level: u8,
    padding: u16,
    flags: u32,
};

pub const Vp8Quantization = extern struct {
    y_ac_qi: u8,
    y_dc_delta: i8,
    y2_dc_delta: i8,
    y2_ac_delta: i8,
    uv_dc_delta: i8,
    uv_ac_delta: i8,
    padding: u16,
};

pub const Vp8Entropy = extern struct {
    coeff_probs: [4][8][3][10:0]u8,
    y_mode_probs: [3:0]u8,
    uv_mode_probs: [2:0]u8,
    mv_probs: [2][18:0]u8,
    padding: [2:0]u8,
};

pub const Vp8EntropyCoderState = extern struct {
    range: u8,
    value: u8,
    bit_count: u8,
    padding: u8,
};

pub const CtrlVp8Frame = extern struct {
    segment: Vp8Segment,
    lf: Vp8LoopFilter,
    quant: Vp8Quantization,
    entropy: Vp8Entropy,
    coder_state: Vp8EntropyCoderState,
    width: u16,
    height: u16,
    horizontal_scale: u8,
    vertical_scale: u8,
    version: u8,
    prob_skip_false: u8,
    prob_intra: u8,
    prob_last: u8,
    prob_gf: u8,
    num_dct_parts: u8,
    first_part_size: u32,
    first_part_header_bits: u32,
    dct_part_sizes: [8]u32,
    last_frame_ts: u64,
    golden_frame_ts: u64,
    alt_frame_ts: u64,
    flags: u64,
};

pub const CtrlMpeg2Sequence = extern struct {
    horizontal_size: u16,
    vertical_size: u16,
    vbv_buffer_size: u32,
    profile_and_level_indication: u16,
    chroma_format: u8,
    flags: u8,
};

pub const CtrlMpeg2Picture = extern struct {
    backward_ref_ts: u64,
    forward_ref_ts: u64,
    flags: u32,
    f_code: [2][1:0]u8,
    picture_coding_type: u8,
    picture_structure: u8,
    intra_dc_precision: u8,
    reserved: [4:0]u8,
};

pub const CtrlMpeg2Quantisation = extern struct {
    intra_quantiser_matrix: [63:0]u8,
    non_intra_quantiser_matrix: [63:0]u8,
    chroma_intra_quantiser_matrix: [63:0]u8,
    chroma_non_intra_quantiser_matrix: [63:0]u8,
};

pub const CtrlHevcSps = extern struct {
    video_parameter_set_id: u8,
    seq_parameter_set_id: u8,
    pic_width_in_luma_samples: u16,
    pic_height_in_luma_samples: u16,
    bit_depth_luma_minus8: u8,
    bit_depth_chroma_minus8: u8,
    log2_max_pic_order_cnt_lsb_minus4: u8,
    sps_max_dec_pic_buffering_minus1: u8,
    sps_max_num_reorder_pics: u8,
    sps_max_latency_increase_plus1: u8,
    log2_min_luma_coding_block_size_minus3: u8,
    log2_diff_max_min_luma_coding_block_size: u8,
    log2_min_luma_transform_block_size_minus2: u8,
    log2_diff_max_min_luma_transform_block_size: u8,
    max_transform_hierarchy_depth_inter: u8,
    max_transform_hierarchy_depth_intra: u8,
    pcm_sample_bit_depth_luma_minus1: u8,
    pcm_sample_bit_depth_chroma_minus1: u8,
    log2_min_pcm_luma_coding_block_size_minus3: u8,
    log2_diff_max_min_pcm_luma_coding_block_size: u8,
    num_short_term_ref_pic_sets: u8,
    num_long_term_ref_pics_sps: u8,
    chroma_format_idc: u8,
    sps_max_sub_layers_minus1: u8,
    reserved: [5:0]u8,
    flags: u64,
};

pub const CtrlHevcPps = extern struct {
    pic_parameter_set_id: u8,
    num_extra_slice_header_bits: u8,
    num_ref_idx_l0_default_active_minus1: u8,
    num_ref_idx_l1_default_active_minus1: u8,
    init_qp_minus26: i8,
    diff_cu_qp_delta_depth: u8,
    pps_cb_qp_offset: i8,
    pps_cr_qp_offset: i8,
    num_tile_columns_minus1: u8,
    num_tile_rows_minus1: u8,
    column_width_minus1: [19:0]u8,
    row_height_minus1: [21:0]u8,
    pps_beta_offset_div2: i8,
    pps_tc_offset_div2: i8,
    log2_parallel_merge_level_minus2: u8,
    reserved: u8,
    flags: u64,
};

pub const HevcDpbEntry = extern struct {
    timestamp: u64,
    flags: u8,
    field_pic: u8,
    reserved: u16,
    pic_order_cnt_val: i32,
};

pub const HevcPredWeightTable = extern struct {
    delta_luma_weight_l0: [16]i8,
    luma_offset_l0: [16]i8,
    delta_chroma_weight_l0: [16][2]i8,
    chroma_offset_l0: [16][2]i8,
    delta_luma_weight_l1: [16]i8,
    luma_offset_l1: [16]i8,
    delta_chroma_weight_l1: [16][2]i8,
    chroma_offset_l1: [16][2]i8,
    luma_log2_weight_denom: u8,
    delta_chroma_log2_weight_denom: i8,
};

pub const CtrlHevcSliceParams = extern struct {
    bit_size: u32,
    data_byte_offset: u32,
    num_entry_point_offsets: u32,
    nal_unit_type: u8,
    nuh_temporal_id_plus1: u8,
    slice_type: u8,
    colour_plane_id: u8,
    slice_pic_order_cnt: i32,
    num_ref_idx_l0_active_minus1: u8,
    num_ref_idx_l1_active_minus1: u8,
    collocated_ref_idx: u8,
    five_minus_max_num_merge_cand: u8,
    slice_qp_delta: i8,
    slice_cb_qp_offset: i8,
    slice_cr_qp_offset: i8,
    slice_act_y_qp_offset: i8,
    slice_act_cb_qp_offset: i8,
    slice_act_cr_qp_offset: i8,
    slice_beta_offset_div2: i8,
    slice_tc_offset_div2: i8,
    pic_struct: u8,
    reserved0: [2:0]u8,
    slice_segment_addr: u32,
    ref_idx_l0: [15:0]u8,
    ref_idx_l1: [15:0]u8,
    short_term_ref_pic_set_size: u16,
    long_term_ref_pic_set_size: u16,
    pred_weight_table: HevcPredWeightTable,
    reserved1: [1:0]u8,
    flags: u64,
};

pub const CtrlHevcDecodeParams = extern struct {
    pic_order_cnt_val: i32,
    short_term_ref_pic_set_size: u16,
    long_term_ref_pic_set_size: u16,
    num_active_dpb_entries: u8,
    num_poc_st_curr_before: u8,
    num_poc_st_curr_after: u8,
    num_poc_lt_curr: u8,
    poc_st_curr_before: [15:0]u8,
    poc_st_curr_after: [15:0]u8,
    poc_lt_curr: [15:0]u8,
    num_delta_pocs_of_ref_rps_idx: u8,
    reserved: [2:0]u8,
    dpb: [16]HevcDpbEntry,
    flags: u64,
};

pub const CtrlHevcScalingMatrix = extern struct {
    scaling_list_4x4: [6][15:0]u8,
    scaling_list_8x8: [6][63:0]u8,
    scaling_list_16x16: [6][63:0]u8,
    scaling_list_32x32: [2][63:0]u8,
    scaling_list_dc_coef_16x16: [5:0]u8,
    scaling_list_dc_coef_32x32: [1:0]u8,
};

pub const CtrlHdr10CllInfo = extern struct {
    max_content_light_level: u16,
    max_pic_average_light_level: u16,
};

pub const CtrlHdr10MasteringDisplay = extern struct {
    display_primaries_x: [3]u16,
    display_primaries_y: [3]u16,
    white_point_x: u16,
    white_point_y: u16,
    max_display_mastering_luminance: u32,
    min_display_mastering_luminance: u32,
};

pub const Vp9LoopFilter = extern struct {
    ref_deltas: [4]i8,
    mode_deltas: [2]i8,
    level: u8,
    sharpness: u8,
    flags: u8,
    reserved: [6:0]u8,
};

pub const Vp9Quantization = extern struct {
    base_q_idx: u8,
    delta_q_y_dc: i8,
    delta_q_uv_dc: i8,
    delta_q_uv_ac: i8,
    reserved: [3:0]u8,
};

pub const Vp9Segmentation = extern struct {
    feature_data: [8][4]i16,
    feature_enabled: [7:0]u8,
    tree_probs: [6:0]u8,
    pred_probs: [2:0]u8,
    flags: u8,
    reserved: [4:0]u8,
};

pub const CtrlVp9Frame = extern struct {
    lf: Vp9LoopFilter,
    quant: Vp9Quantization,
    seg: Vp9Segmentation,
    flags: u32,
    compressed_header_size: u16,
    uncompressed_header_size: u16,
    frame_width_minus_1: u16,
    frame_height_minus_1: u16,
    render_width_minus_1: u16,
    render_height_minus_1: u16,
    last_frame_ts: u64,
    golden_frame_ts: u64,
    alt_frame_ts: u64,
    ref_frame_sign_bias: u8,
    reset_frame_context: u8,
    frame_context_idx: u8,
    profile: u8,
    bit_depth: u8,
    interpolation_filter: u8,
    tile_cols_log2: u8,
    tile_rows_log2: u8,
    reference_mode: u8,
    reserved: [6:0]u8,
};

pub const Vp9MvProbs = extern struct {
    joint: [2:0]u8,
    sign: [1:0]u8,
    classes: [2][9:0]u8,
    class0_bit: [1:0]u8,
    bits: [2][9:0]u8,
    class0_fr: [2][2][2:0]u8,
    fr: [2][2:0]u8,
    class0_hp: [1:0]u8,
    hp: [1:0]u8,
};

pub const CtrlVp9CompressedHdr = extern struct {
    tx_mode: u8,
    tx8: [2][0:0]u8,
    tx16: [2][1:0]u8,
    tx32: [2][2:0]u8,
    coef: [4][2][2][6][6][2:0]u8,
    skip: [2:0]u8,
    inter_mode: [7][2:0]u8,
    interp_filter: [4][1:0]u8,
    is_inter: [3:0]u8,
    comp_mode: [4:0]u8,
    single_ref: [5][1:0]u8,
    comp_ref: [4:0]u8,
    y_mode: [4][8:0]u8,
    uv_mode: [10][8:0]u8,
    partition: [16][2:0]u8,
    mv: Vp9MvProbs,
};

pub const CtrlAv1Sequence = extern struct {
    flags: u32,
    seq_profile: u8,
    order_hint_bits: u8,
    bit_depth: u8,
    reserved: u8,
    max_frame_width_minus_1: u16,
    max_frame_height_minus_1: u16,
};

pub const CtrlAv1TileGroupEntry = extern struct {
    tile_offset: u32,
    tile_size: u32,
    tile_row: u32,
    tile_col: u32,
};

pub const Av1GlobalMotion = extern struct {
    flags: [7:0]u8,
    type: [8]u32,
    params: [8][6]i32,
    invalid: u8,
    reserved: [2:0]u8,
};

pub const Av1LoopRestoration = extern struct {
    flags: u8,
    lr_unit_shift: u8,
    lr_uv_shift: u8,
    reserved: u8,
    frame_restoration_type: [3]u32,
    loop_restoration_size: [3]u32,
};

pub const Av1Cdef = extern struct {
    damping_minus_3: u8,
    bits: u8,
    y_pri_strength: [7:0]u8,
    y_sec_strength: [7:0]u8,
    uv_pri_strength: [7:0]u8,
    uv_sec_strength: [7:0]u8,
};

pub const Av1Segmentation = extern struct {
    flags: u8,
    last_active_seg_id: u8,
    feature_enabled: [7:0]u8,
    feature_data: [8][8]i16,
};

pub const Av1LoopFilter = extern struct {
    flags: u8,
    level: [3:0]u8,
    sharpness: u8,
    ref_deltas: [8]i8,
    mode_deltas: [2]i8,
    delta_lf_res: u8,
};

pub const Av1Quantization = extern struct {
    flags: u8,
    base_q_idx: u8,
    delta_q_y_dc: i8,
    delta_q_u_dc: i8,
    delta_q_u_ac: i8,
    delta_q_v_dc: i8,
    delta_q_v_ac: i8,
    qm_y: u8,
    qm_u: u8,
    qm_v: u8,
    delta_q_res: u8,
};

pub const Av1TileInfo = extern struct {
    flags: u8,
    context_update_tile_id: u8,
    tile_cols: u8,
    tile_rows: u8,
    mi_col_starts: [65]u32,
    mi_row_starts: [65]u32,
    width_in_sbs_minus_1: [64]u32,
    height_in_sbs_minus_1: [64]u32,
    tile_size_bytes: u8,
    reserved: [2:0]u8,
};

pub const CtrlAv1Frame = extern struct {
    tile_info: Av1TileInfo,
    quantization: Av1Quantization,
    superres_denom: u8,
    segmentation: Av1Segmentation,
    loop_filter: Av1LoopFilter,
    cdef: Av1Cdef,
    skip_mode_frame: [1:0]u8,
    primary_ref_frame: u8,
    loop_restoration: Av1LoopRestoration,
    global_motion: Av1GlobalMotion,
    flags: u32,
    frame_type: u32,
    order_hint: u32,
    upscaled_width: u32,
    interpolation_filter: u32,
    tx_mode: u32,
    frame_width_minus_1: u32,
    frame_height_minus_1: u32,
    render_width_minus_1: u16,
    render_height_minus_1: u16,
    current_frame_id: u32,
    buffer_removal_time: [32]u32,
    reserved: [3:0]u8,
    order_hints: [8]u32,
    reference_frame_ts: [8]u64,
    ref_frame_idx: [7]i8,
    refresh_frame_flags: u8,
};

pub const CtrlAv1FilmGrain = extern struct {
    flags: u8,
    cr_mult: u8,
    grain_seed: u16,
    film_grain_params_ref_idx: u8,
    num_y_points: u8,
    point_y_value: [15:0]u8,
    point_y_scaling: [15:0]u8,
    num_cb_points: u8,
    point_cb_value: [15:0]u8,
    point_cb_scaling: [15:0]u8,
    num_cr_points: u8,
    point_cr_value: [15:0]u8,
    point_cr_scaling: [15:0]u8,
    grain_scaling_minus_8: u8,
    ar_coeff_lag: u8,
    ar_coeffs_y_plus_128: [24:0]u8,
    ar_coeffs_cb_plus_128: [24:0]u8,
    ar_coeffs_cr_plus_128: [24:0]u8,
    ar_coeff_shift_minus_6: u8,
    grain_scale_shift: u8,
    cb_mult: u8,
    cb_luma_mult: u8,
    cr_luma_mult: u8,
    cb_offset: u16,
    cr_offset: u16,
    reserved: [3:0]u8,
};

pub const Rect = extern struct {
    left: i32,
    top: i32,
    width: u32,
    height: u32,
};

pub const Fract = extern struct {
    numerator: u32,
    denominator: u32,
};

pub const Area = extern struct {
    width: u32,
    height: u32,
};

pub const Version = extern struct {
    patch: u8,
    minor: u8,
    major: u16,

    pub fn toInt(self: Version) u32 {
        return @as(u32, @bitCast(self));
    }

    pub fn format(self: Version, writer: anytype) !void {
        try writer.print("{d}.{d}.{d}", .{ self.major, self.minor, self.patch });
    }

    pub fn formatNumber(self: Version, writer: anytype, _: std.fmt.Number) !void {
        try writer.print("{d}", .{self.toInt()});
    }
};

pub const Capability = extern struct {
    driver: [15:0]u8,
    card: [31:0]u8,
    bus_info: [31:0]u8,
    version: Version,
    capabilities: Capabilities,
    device_caps: Capabilities,
    reserved: [3]u32,
};

pub const PixFormat = extern struct {
    width: u32,
    height: u32,
    pixelformat: PixelFmt,
    field: Field,
    bytesperline: u32,
    sizeimage: u32,
    colorspace: Colorspace,
    priv: u32,
    flags: PixelFormatFlags,
    m: extern union {
        ycbcr_enc: YcbcrEncoding,
        hsv_enc: HsvEncoding,
    },
    quantization: Quantization,
    xfer_func: XferFunc,

    pub fn format(self: PixFormat, writer: anytype) !void {
        try writer.writeAll(".{ ");
        try writer.print(".width = {}, .height = {}, .pixelformat = {}, .field = {}, .bytesperline = {}, .sizeimage = {}, .colorspace = {}, .flags = {}, .quantization = {}, .xfer_func = {}", .{ self.width, self.height, self.pixelformat, self.field, self.bytesperline, self.sizeimage, self.colorspace, self.flags, self.quantization, self.xfer_func });
        try writer.writeAll(" }");
    }
};

pub const Fmtdesc = extern struct {
    index: u32,
    type: BufType,
    flags: FmtFlags,
    description: [31:0]u8,
    pixelformat: PixelFmt,
    mbus_code: u32,
    reserved: [3]u32,

    pub fn format(self: Fmtdesc, writer: anytype) !void {
        try writer.writeAll(".{ ");
        try writer.print(".index = {}, .type = {s}, .flags = {}, .description = {s}, .pixelformat = {s}, .mbus_code = {}", .{
            self.index,
            @tagName(self.type),
            self.flags,
            self.description,
            @tagName(self.pixelformat),
            self.mbus_code,
        });
        try writer.writeAll(" }");
    }
};

pub const FrmsizeDiscrete = extern struct {
    width: u32,
    height: u32,
};

pub const FrmsizeStepwise = extern struct {
    min_width: u32,
    max_width: u32,
    step_width: u32,
    min_height: u32,
    max_height: u32,
    step_height: u32,
};

pub const Frmsizeenum = extern struct {
    index: u32,
    pixel_format: PixelFmt,
    type: Frmsizetypes,
    m: extern union {
        discrete: FrmsizeDiscrete,
        stepwise: FrmsizeStepwise,
    },
    reserved: [2]u32,
};

pub const FrmivalStepwise = extern struct {
    min: Fract,
    max: Fract,
    step: Fract,
};

pub const Frmivalenum = extern struct {
    index: u32,
    pixel_format: PixelFmt,
    width: u32,
    height: u32,
    type: Frmivaltypes,
    m: extern union {
        discrete: Fract,
        stepwise: FrmivalStepwise,
    },
    reserved: [2]u32,
};

pub const Timecode = extern struct {
    type: u32,
    flags: u32,
    frames: u8,
    seconds: u8,
    minutes: u8,
    hours: u8,
    userbits: [4]u8,
};

pub const Jpegcompression = extern struct {
    quality: i32,
    APPn: i32,
    APP_len: i32,
    APP_data: [60]i8,
    COM_len: i32,
    COM_data: [60]i8,
    jpeg_markers: u32,
};

pub const Requestbuffers = extern struct {
    count: u32,
    type: BufType,
    memory: Memory,
    capabilities: BufferCapabilities,
    flags: u8,
    reserved: [3]u8,

    pub fn format(self: Requestbuffers, writer: anytype) !void {
        try format_struct(self, writer);
    }
};

pub const Plane = extern struct {
    bytesused: u32,
    length: u32,
    m: extern union {
        mem_offset: u32,
        userptr: u64,
        fd: i32,
    },
    data_offset: u32,
    reserved: [11]u32,
};

pub const Buffer = extern struct {
    index: u32,
    type: BufType,
    bytesused: u32,
    flags: BufferFlags,
    field: Field,
    timestamp: timeval,
    timecode: Timecode,
    sequence: u32,
    memory: Memory,
    m: extern union {
        offset: u32,
        userptr: u64,
        planes: *Plane,
        fd: i32,
    },
    length: u32,
    reserved2: u32,
    m2: extern union {
        request_fd: i32,
        reserved: u32,
    },

    pub fn format(self: Buffer, writer: anytype) !void {
        try writer.writeAll(".{ ");
        try writer.print(".index = {}, .type = {}, .bytesused = {},, .timestamp = {}, .timecode = {}, .sequence = {}, .memory = {}, .length = {}", .{ self.index, self.type, self.bytesused, self.timestamp, self.timecode, self.sequence, self.memory, self.length });
        try writer.writeAll(" }");
    }
};

pub const Exportbuffer = extern struct {
    type: u32,
    index: u32,
    plane: u32,
    flags: u32,
    fd: i32,
    reserved: [11]u32,
};

pub const Framebuffer = extern struct {
    capability: u32,
    flags: u32,
    base: *null,
    fmt: extern struct {
        width: u32,
        height: u32,
        pixelformat: PixelFmt,
        field: u32,
        bytesperline: u32,
        sizeimage: u32,
        colorspace: u32,
        priv: u32,
    },
};

pub const Clip = extern struct {
    c: Rect,
    next: *Clip,
};

pub const Window = extern struct {
    w: Rect,
    field: u32,
    chromakey: u32,
    clips: *Clip,
    clipcount: u32,
    bitmap: [*]u8,
    global_alpha: u8,
};

pub const Captureparm = extern struct {
    capability: u32,
    capturemode: u32,
    timeperframe: Fract,
    extendedmode: u32,
    readbuffers: u32,
    reserved: [4]u32,
};

pub const Outputparm = extern struct {
    capability: u32,
    outputmode: u32,
    timeperframe: Fract,
    extendedmode: u32,
    writebuffers: u32,
    reserved: [4]u32,
};

pub const Cropcap = extern struct {
    type: u32,
    bounds: Rect,
    defrect: Rect,
    pixelaspect: Fract,
};

pub const Crop = extern struct {
    type: u32,
    c: Rect,
};

pub const Selection = extern struct {
    type: u32,
    target: u32,
    flags: u32,
    r: Rect,
    reserved: [9]u32,
};

pub const Standard = extern struct {
    index: u32,
    id: u64,
    name: [23:0]u8,
    frameperiod: Fract,
    framelines: u32,
    reserved: [4]u32,
};

pub const BtTimings = extern struct {
    width: u32,
    height: u32,
    interlaced: u32,
    polarities: u32,
    pixelclock: u64,
    hfrontporch: u32,
    hsync: u32,
    hbackporch: u32,
    vfrontporch: u32,
    vsync: u32,
    vbackporch: u32,
    il_vfrontporch: u32,
    il_vsync: u32,
    il_vbackporch: u32,
    standards: u32,
    flags: u32,
    picture_aspect: Fract,
    cea861_vic: u8,
    hdmi_vic: u8,
    reserved: [46]u8,
};

pub const DvTimings = extern struct {
    type: u32,
    m: extern union {
        bt: BtTimings,
        reserved: [32]u32,
    },
};

pub const EnumDvTimings = extern struct {
    index: u32,
    pad: u32,
    reserved: [2]u32,
    timings: DvTimings,
};

pub const BtTimingsCap = extern struct {
    min_width: u32,
    max_width: u32,
    min_height: u32,
    max_height: u32,
    min_pixelclock: u64,
    max_pixelclock: u64,
    standards: u32,
    capabilities: u32,
    reserved: [16]u32,
};

pub const DvTimingsCap = extern struct {
    type: u32,
    pad: u32,
    reserved: [2]u32,
    m: extern union {
        bt: BtTimingsCap,
        raw_data: [32]u32,
    },
};

pub const Input = extern struct {
    index: u32,
    name: [31:0]u8,
    type: InputType,
    audioset: u32,
    tuner: u32,
    std: StandardID,
    status: InputStatusFlags,
    capabilities: InputCapabilities,
    reserved: [3]u32,

    pub fn format(self: Input, writer: anytype) !void {
        try format_struct(self, writer);
    }
};

pub const Output = extern struct {
    index: u32,
    name: [31:0]u8,
    type: u32,
    audioset: u32,
    modulator: u32,
    std: u64,
    capabilities: u32,
    reserved: [3]u32,
};

pub const Control = extern struct {
    id: u32,
    value: i32,
};

pub const ExtControl = extern struct {
    id: u32,
    size: u32,
    reserved2: [1]u32,
    m: extern union {
        value: i32,
        value64: i64,
        string: *i8,
        p_u8: *u8,
        p_u16: *u16,
        p_u32: *u32,
        p_s32: *i32,
        p_s64: *i64,
        p_area: *Area,
        p_h264_sps: *CtrlH264Sps,
        p_h264_pps: *CtrlH264Pps,
        p_h264_scaling_matrix: *CtrlH264ScalingMatrix,
        p_h264_pred_weights: *CtrlH264PredWeights,
        p_h264_slice_params: *CtrlH264SliceParams,
        p_h264_decode_params: *CtrlH264DecodeParams,
        p_fwht_params: *CtrlFwhtParams,
        p_vp8_frame: *CtrlVp8Frame,
        p_mpeg2_sequence: *CtrlMpeg2Sequence,
        p_mpeg2_picture: *CtrlMpeg2Picture,
        p_mpeg2_quantisation: *CtrlMpeg2Quantisation,
        p_vp9_compressed_hdr_probs: *CtrlVp9CompressedHdr,
        p_vp9_frame: *CtrlVp9Frame,
        p_hevc_sps: *CtrlHevcSps,
        p_hevc_pps: *CtrlHevcPps,
        p_hevc_slice_params: *CtrlHevcSliceParams,
        p_hevc_scaling_matrix: *CtrlHevcScalingMatrix,
        p_hevc_decode_params: *CtrlHevcDecodeParams,
        p_av1_sequence: *CtrlAv1Sequence,
        p_av1_tile_group_entry: *CtrlAv1TileGroupEntry,
        p_av1_frame: *CtrlAv1Frame,
        p_av1_film_grain: *CtrlAv1FilmGrain,
        p_hdr10_cll_info: *CtrlHdr10CllInfo,
        p_hdr10_mastering_display: *CtrlHdr10MasteringDisplay,
    },
};

pub const ExtControls = extern struct {
    m: extern union {
        ctrl_class: u32,
        which: ControlWhichValue,
    },
    count: u32,
    error_idx: u32,
    request_fd: i32,
    reserved: [1]u32,
    controls: *ExtControl,
};

pub const Queryctrl = extern struct {
    id: u32,
    type: u32,
    name: [31:0]u8,
    minimum: i32,
    maximum: i32,
    step: i32,
    default_value: i32,
    flags: u32,
    reserved: [2]u32,
};

pub const QueryExtCtrl = extern struct {
    id: u32,
    type: CtrlType,
    name: [31:0]u8,
    minimum: i64,
    maximum: i64,
    step: u64,
    default_value: i64,
    flags: ControlFlags,
    elem_size: u32,
    elems: u32,
    nr_of_dims: u32,
    dims: [4]u32,
    reserved: [32]u32,

    pub fn format(self: QueryExtCtrl, writer: anytype) !void {
        try format_struct(self, writer);
    }

    pub fn canGetValue(self: QueryExtCtrl) bool {
        const flags = self.flags;
        if (flags.DISABLED or flags.WRITE_ONLY or flags.INACTIVE or flags.HAS_PAYLOAD or self.type == .ctrl_class) {
            return false;
        }
        return true;
    }

    pub fn canSetValue(self: QueryExtCtrl) bool {
        const flags = self.flags;
        if (flags.DISABLED or flags.READ_ONLY or flags.INACTIVE or flags.HAS_PAYLOAD or self.type == .ctrl_class) {
            return false;
        }
        return true;
    }
};

pub const QueryMenu = extern struct {
    id: u32,
    index: u32,
    m: extern union {
        name: [31:0]u8,
        value: i64,
    },
    reserved: u32,
};

pub const Tuner = extern struct {
    index: u32,
    name: [31:0]u8,
    type: u32,
    capability: u32,
    rangelow: u32,
    rangehigh: u32,
    rxsubchans: u32,
    audmode: u32,
    signal: i32,
    afc: i32,
    reserved: [4]u32,
};

pub const Modulator = extern struct {
    index: u32,
    name: [31:0]u8,
    capability: u32,
    rangelow: u32,
    rangehigh: u32,
    txsubchans: u32,
    type: u32,
    reserved: [3]u32,
};

pub const Frequency = extern struct {
    tuner: u32,
    type: u32,
    frequency: u32,
    reserved: [8]u32,
};

pub const FrequencyBand = extern struct {
    tuner: u32,
    type: u32,
    index: u32,
    capability: u32,
    rangelow: u32,
    rangehigh: u32,
    modulation: u32,
    reserved: [9]u32,
};

pub const HwFreqSeek = extern struct {
    tuner: u32,
    type: u32,
    seek_upward: u32,
    wrap_around: u32,
    spacing: u32,
    rangelow: u32,
    rangehigh: u32,
    reserved: [5]u32,
};

pub const RdsData = extern struct {
    lsb: u8,
    msb: u8,
    block: u8,
};

pub const Audio = extern struct {
    index: u32,
    name: [31:0]u8,
    capability: u32,
    mode: u32,
    reserved: [2]u32,
};

pub const Audioout = extern struct {
    index: u32,
    name: [31:0]u8,
    capability: u32,
    mode: u32,
    reserved: [2]u32,
};

pub const EncIdxEntry = extern struct {
    offset: u64,
    pts: u64,
    length: u32,
    flags: u32,
    reserved: [2]u32,
};

pub const EncIdx = extern struct {
    entries: u32,
    entries_cap: u32,
    reserved: [4]u32,
    entry: [64]EncIdxEntry,
};

pub const EncoderCmd = extern struct {
    cmd: u32,
    flags: u32,
    m: extern union {
        raw: extern struct {
            data: [8]u32,
        },
    },
};

pub const DecoderCmd = extern struct {
    cmd: u32,
    flags: u32,
    m: extern union {
        stop: extern struct {
            pts: u64,
        },
        start: extern struct {
            speed: i32,
            format: u32,
        },
        raw: extern struct { data: [16]u32 },
    },
};

pub const VbiFormat = extern struct {
    sampling_rate: u32,
    offset: u32,
    samples_per_line: u32,
    sample_format: u32,
    start: [2]i32,
    count: [2]u32,
    flags: u32,
    reserved: [2]u32,
};

pub const SlicedVbiFormat = extern struct {
    service_set: u16,
    service_lines: [2][24]u16,
    io_size: u32,
    reserved: [2]u32,
};

pub const SlicedVbiCap = extern struct {
    service_set: u16,
    service_lines: [2][24]u16,
    type: u32,
    reserved: [3]u32,
};

pub const SlicedVbiData = extern struct {
    id: u32,
    field: u32,
    line: u32,
    reserved: u32,
    data: [47:0]u8,
};

pub const MpegVbiItv0Line = extern struct {
    id: u8,
    data: [41:0]u8,
};

pub const MpegVbiItv0 = extern struct {
    linemask: [2]u32,
    line: [35]MpegVbiItv0Line,
};

pub const Mpegvbiitv0 = extern struct {
    line: [36]MpegVbiItv0Line,
};

pub const MpegVbiFmtIvtv = extern struct {
    magic: [4]u8,
    m: extern union {
        itv0: MpegVbiItv0,
        ITV0: Mpegvbiitv0,
    },
};

pub const PlanePixFormat = extern struct {
    sizeimage: u32,
    bytesperline: u32,
    reserved: [6]u16,
};

pub const PixFormatMplane = extern struct {
    width: u32,
    height: u32,
    pixelformat: PixelFmt,
    field: u32,
    colorspace: u32,
    plane_fmt: [8]PlanePixFormat,
    num_planes: u8,
    flags: u8,
    m: extern union {
        ycbcr_enc: u8,
        hsv_enc: u8,
    },
    quantization: u8,
    xfer_func: u8,
    reserved: [7]u8,
};

pub const SdrFormat = extern struct {
    pixelformat: PixelFmt,
    buffersize: u32,
    reserved: [24]u8,
};

pub const MetaFormat = extern struct {
    dataformat: u32,
    buffersize: u32,
};

pub const Format = extern struct {
    type: BufType,
    fmt: extern union {
        pix: PixFormat,
        pix_mp: PixFormatMplane,
        win: Window,
        vbi: VbiFormat,
        sliced: SlicedVbiFormat,
        sdr: SdrFormat,
        meta: MetaFormat,
        raw_data: [200]u8,
    },
};

pub const Streamparm = extern struct {
    type: BufType,
    parm: extern union {
        capture: Captureparm,
        output: Outputparm,
        raw_data: [200]u8,
    },
};

pub const EventVsync = extern struct {
    field: u8,
};

pub const EventCtrl = extern struct {
    changes: u32,
    type: u32,
    m: extern union {
        value: i32,
        value64: i64,
    },
    flags: u32,
    minimum: i32,
    maximum: i32,
    step: i32,
    default_value: i32,
};

pub const EventFrameSync = extern struct {
    frame_sequence: u32,
};

pub const EventSrcChange = extern struct {
    changes: u32,
};

pub const EventMotionDet = extern struct {
    flags: u32,
    frame_sequence: u32,
    region_mask: u32,
};

pub const Event = extern struct {
    type: u32,
    u: extern union {
        vsync: EventVsync,
        ctrl: EventCtrl,
        frame_sync: EventFrameSync,
        src_change: EventSrcChange,
        motion_det: EventMotionDet,
        data: [63:0]u8,
    },
    pending: u32,
    sequence: u32,
    timestamp: timespec,
    id: u32,
    reserved: [8]u32,
};

pub const EventSubscription = extern struct {
    type: u32,
    id: u32,
    flags: u32,
    reserved: [5]u32,
};

pub const DbgMatch = extern struct {
    type: u32,
    m20: extern union {
        addr: u32,
        name: [32]i8,
    },
};

pub const DbgRegister = extern struct {
    match: DbgMatch,
    size: u32,
    reg: u64,
    val: u64,
};

pub const DbgChipInfo = extern struct {
    match: DbgMatch,
    name: [32]i8,
    flags: u32,
    reserved: [32]u32,
};

pub const CreateBuffers = extern struct {
    index: u32,
    count: u32,
    memory: u32,
    format: Format,
    capabilities: u32,
    flags: u32,
    max_num_buffers: u32,
    reserved: [5]u32,
};

pub const MbusFramefmt = extern struct {
    width: u32,
    height: u32,
    code: u32,
    field: u32,
    colorspace: u32,
    m: extern union {
        ycbcr_enc: u16,
        hsv_enc: u16,
    },
    quantization: u16,
    xfer_func: u16,
    flags: u16,
    reserved: [10]u16,
};

pub const SubdevFormat = extern struct {
    which: u32,
    pad: u32,
    format: MbusFramefmt,
    stream: u32,
    reserved: [7]u32,
};

pub const SubdevCrop = extern struct {
    which: u32,
    pad: u32,
    rect: Rect,
    stream: u32,
    reserved: [7]u32,
};

pub const SubdevMbusCodeEnum = extern struct {
    pad: u32,
    index: u32,
    code: u32,
    which: u32,
    flags: u32,
    stream: u32,
    reserved: [6]u32,
};

pub const SubdevFrameSizeEnum = extern struct {
    index: u32,
    pad: u32,
    code: u32,
    min_width: u32,
    max_width: u32,
    min_height: u32,
    max_height: u32,
    which: u32,
    stream: u32,
    reserved: [7]u32,
};

pub const SubdevFrameInterval = extern struct {
    pad: u32,
    interval: Fract,
    stream: u32,
    which: u32,
    reserved: [7]u32,
};

pub const SubdevFrameIntervalEnum = extern struct {
    index: u32,
    pad: u32,
    code: u32,
    width: u32,
    height: u32,
    interval: Fract,
    which: u32,
    stream: u32,
    reserved: [7]u32,
};

pub const SubdevSelection = extern struct {
    which: u32,
    pad: u32,
    target: u32,
    flags: u32,
    r: Rect,
    stream: u32,
    reserved: [7]u32,
};

pub const SubdevCapability = extern struct {
    version: u32,
    capabilities: u32,
    reserved: [14]u32,
};

pub const SubdevRoute = extern struct {
    sink_pad: u32,
    sink_stream: u32,
    source_pad: u32,
    source_stream: u32,
    flags: u32,
    reserved: [5]u32,
};

pub const SubdevRouting = extern struct {
    which: u32,
    num_routes: u32,
    routes: u64,
    reserved: [6]u32,
};

pub const SubdevClientCapability = extern struct {
    capabilities: u64,
};
