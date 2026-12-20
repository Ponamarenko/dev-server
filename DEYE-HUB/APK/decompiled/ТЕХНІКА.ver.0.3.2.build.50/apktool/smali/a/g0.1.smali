.class public abstract synthetic La/g0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final synthetic a:[I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    const/16 v0, 0x18

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, La/g0;->a:[I

    return-void

    :array_0
    .array-data 4
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
    .end array-data
.end method

.method public static a([Ljava/lang/Object;Ljava/util/ArrayList;D)Ljava/lang/Double;
    .locals 0

    invoke-static {p0}, La/A;->b([Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic b(I)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    throw p0

    :pswitch_0
    const-string p0, "OTHER"

    return-object p0

    :pswitch_1
    const-string p0, "IO"

    return-object p0

    :pswitch_2
    const-string p0, "NETWORK_CHANGED"

    return-object p0

    :pswitch_3
    const-string p0, "OUTSIDE_LAN"

    return-object p0

    :pswitch_4
    const-string p0, "WIFI_UNAVAILABLE"

    return-object p0

    :pswitch_5
    const-string p0, "MODBUS_REJECTED"

    return-object p0

    :pswitch_6
    const-string p0, "MODBUS_BUSY"

    return-object p0

    :pswitch_7
    const-string p0, "PROFILE"

    return-object p0

    :pswitch_8
    const-string p0, "INVALID_SAMPLE"

    return-object p0

    :pswitch_9
    const-string p0, "ACCESS_DENIED"

    return-object p0

    :pswitch_a
    const-string p0, "SN_MISMATCH"

    return-object p0

    :pswitch_b
    const-string p0, "WRONG_UNIT"

    return-object p0

    :pswitch_c
    const-string p0, "UNMATCHED_RESPONSE"

    return-object p0

    :pswitch_d
    const-string p0, "INVALID_FRAME"

    return-object p0

    :pswitch_e
    const-string p0, "CHECKSUM"

    return-object p0

    :pswitch_f
    const-string p0, "TRUNCATED"

    return-object p0

    :pswitch_10
    const-string p0, "PEER_CLOSED"

    return-object p0

    :pswitch_11
    const-string p0, "SOCKET_ERROR"

    return-object p0

    :pswitch_12
    const-string p0, "CONNECTION_RESET"

    return-object p0

    :pswitch_13
    const-string p0, "CONNECTION_ABORTED"

    return-object p0

    :pswitch_14
    const-string p0, "CONNECT_FAILED"

    return-object p0

    :pswitch_15
    const-string p0, "CONNECT_REFUSED"

    return-object p0

    :pswitch_16
    const-string p0, "NO_ROUTE"

    return-object p0

    :pswitch_17
    const-string p0, "TIMEOUT"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
