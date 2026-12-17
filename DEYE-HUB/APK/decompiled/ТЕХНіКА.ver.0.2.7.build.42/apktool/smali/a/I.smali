.class public final La/I;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La/J0;


# instance fields
.field public final a:Ljava/lang/Object;

.field public b:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, La/I;->a:Ljava/lang/Object;

    .line 3
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss.SSS"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, La/I;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(La/F0;La/a;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/I;->a:Ljava/lang/Object;

    iput-object p2, p0, La/I;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(La/a;[Ljava/lang/String;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/I;->a:Ljava/lang/Object;

    invoke-virtual {p2}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, La/I;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;La/a;)V
    .locals 5

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, La/I;->a:Ljava/lang/Object;

    .line 6
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    if-lt v1, v0, :cond_2

    if-eqz p2, :cond_1

    .line 7
    invoke-virtual {p2}, La/a;->b()Ljava/lang/String;

    move-result-object p1

    .line 8
    iget-object v0, p0, La/I;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashMap;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p2, p0, La/I;->b:Ljava/lang/Object;

    :cond_1
    return-void

    .line 9
    :cond_2
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, La/a;

    if-eqz v2, :cond_0

    iget-object v3, p0, La/I;->a:Ljava/lang/Object;

    check-cast v3, Ljava/util/LinkedHashMap;

    .line 10
    invoke-virtual {v2}, La/a;->b()Ljava/lang/String;

    move-result-object v4

    .line 11
    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public static g(Ljava/lang/Exception;)I
    .locals 3

    instance-of v0, p0, La/W0;

    if-eqz v0, :cond_0

    const/16 p0, 0xb

    return p0

    :cond_0
    instance-of v0, p0, La/U0;

    if-eqz v0, :cond_1

    const/16 p0, 0xe

    return p0

    :cond_1
    instance-of v0, p0, La/S0;

    if-eqz v0, :cond_2

    const/16 p0, 0xd

    return p0

    :cond_2
    instance-of v0, p0, La/c1;

    const/4 v1, 0x6

    if-eqz v0, :cond_4

    check-cast p0, La/c1;

    iget p0, p0, La/c1;->a:I

    if-ne p0, v1, :cond_3

    const/16 p0, 0xf

    return p0

    :cond_3
    const/16 p0, 0x10

    return p0

    :cond_4
    instance-of v0, p0, Ljava/lang/SecurityException;

    if-eqz v0, :cond_5

    const/16 p0, 0xc

    return p0

    :cond_5
    instance-of v0, p0, Ljava/net/SocketTimeoutException;

    if-eqz v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    instance-of v0, p0, Ljava/net/NoRouteToHostException;

    if-eqz v0, :cond_7

    const/4 p0, 0x2

    return p0

    :cond_7
    instance-of v0, p0, Ljava/net/ConnectException;

    if-eqz v0, :cond_8

    const/4 p0, 0x3

    return p0

    :cond_8
    instance-of v0, p0, Ljava/net/SocketException;

    if-eqz v0, :cond_9

    const/4 p0, 0x4

    return p0

    :cond_9
    instance-of v0, p0, Ljava/io/EOFException;

    const/4 v2, 0x5

    if-eqz v0, :cond_a

    return v2

    :cond_a
    instance-of v0, p0, Ljava/io/IOException;

    if-nez v0, :cond_b

    const/16 p0, 0x15

    return p0

    :cond_b
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_c

    goto/16 :goto_0

    :cond_c
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "Wrong Modbus device address"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "Unexpected Modbus register count"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "Invalid Modbus exception CRC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_10

    goto/16 :goto_0

    :sswitch_3
    const-string v0, "Unexpected logger response"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_13

    goto/16 :goto_0

    :sswitch_4
    const-string v0, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d

    goto/16 :goto_0

    :cond_d
    const/16 p0, 0x13

    return p0

    :sswitch_5
    const-string v0, "No matching Modbus TCP response"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_13

    goto/16 :goto_0

    :sswitch_6
    const-string v0, "Modbus CRC mismatch"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_10

    goto/16 :goto_0

    :sswitch_7
    const-string v0, "Wrong Modbus unit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    goto/16 :goto_0

    :cond_e
    const/16 p0, 0xa

    return p0

    :sswitch_8
    const-string v0, "V5 frame start not found"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    goto/16 :goto_0

    :sswitch_9
    const-string v0, "Truncated V5 frame"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_14

    goto/16 :goto_0

    :sswitch_a
    const-string v0, "IP \u043f\u043e\u0437\u0430 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u044e \u043f\u0456\u0434\u043c\u0435\u0440\u0435\u0436\u0435\u044e Wi-Fi"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f

    goto/16 :goto_0

    :cond_f
    const/16 p0, 0x12

    return p0

    :sswitch_b
    const-string v0, "Invalid V5 payload length"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    goto :goto_0

    :sswitch_c
    const-string v0, "V5 checksum mismatch"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_10

    goto :goto_0

    :cond_10
    const/4 p0, 0x7

    return p0

    :sswitch_d
    const-string v0, "Logger closed connection"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_11

    goto :goto_0

    :cond_11
    return v2

    :sswitch_e
    const-string v0, "Wi-Fi \u043d\u0435 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043e. \u041f\u0456\u0434\u043a\u043b\u044e\u0447\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0434\u043e \u043c\u0435\u0440\u0435\u0436\u0456 \u043b\u043e\u0433\u0435\u0440\u0430"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    goto :goto_0

    :cond_12
    const/16 p0, 0x11

    return p0

    :sswitch_f
    const-string v0, "No matching V5 response"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_13

    goto :goto_0

    :cond_13
    const/16 p0, 0x9

    return p0

    :sswitch_10
    const-string v0, "Invalid Modbus TCP header"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    goto :goto_0

    :sswitch_11
    const-string v0, "Invalid V5 frame"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    goto :goto_0

    :sswitch_12
    const-string v0, "Invalid Modbus frame length"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    goto :goto_0

    :sswitch_13
    const-string v0, "Truncated V5 header"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_14

    goto :goto_0

    :cond_14
    return v1

    :sswitch_14
    const-string v0, "Invalid FC03 response"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    :goto_0
    const/16 p0, 0x14

    return p0

    :cond_15
    const/16 p0, 0x8

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7201b5a8 -> :sswitch_14
        -0x685cead4 -> :sswitch_13
        -0x65a5fa4e -> :sswitch_12
        -0x3985732b -> :sswitch_11
        -0x29bd993b -> :sswitch_10
        -0x27bf0222 -> :sswitch_f
        -0x181b8a5d -> :sswitch_e
        0x9b633a2 -> :sswitch_d
        0xdccb5ca -> :sswitch_c
        0x150ef750 -> :sswitch_b
        0x1a42a26e -> :sswitch_a
        0x1d9426ee -> :sswitch_9
        0x1ddbfa43 -> :sswitch_8
        0x240bc5f3 -> :sswitch_7
        0x303ba33c -> :sswitch_6
        0x4135fb7e -> :sswitch_5
        0x5389375e -> :sswitch_4
        0x59b08322 -> :sswitch_3
        0x5f1ba8ca -> :sswitch_2
        0x6c3642e5 -> :sswitch_1
        0x6fef0dd9 -> :sswitch_0
    .end sparse-switch
.end method

.method public static h(Ljava/util/ArrayList;)Ljava/lang/String;
    .locals 5

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x64

    if-gt v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TEHNIKA Android 0.2.7\nLog v2 | local time | ms = stage duration"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, La/H;

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v4, v3, La/H;->a:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, v3, La/H;->b:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method


# virtual methods
.method public declared-synchronized a(JLjava/lang/String;)V
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/I;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/16 v1, 0x64

    if-ne v0, v1, :cond_0

    iget-object v0, p0, La/I;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    iget-object v0, p0, La/I;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayDeque;

    new-instance v1, La/H;

    iget-object v2, p0, La/I;->b:Ljava/lang/Object;

    check-cast v2, Ljava/text/SimpleDateFormat;

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, p3}, La/H;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public d(IZLa/G;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 v1, 0x3

    if-ne p1, v1, :cond_0

    const-string p1, "GROUP_2"

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    throw p1

    :cond_1
    const-string p1, "GROUP_1"

    goto :goto_0

    :cond_2
    const-string p1, "SINGLE"

    :goto_0
    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p2, :cond_3

    const-string p1, " TCP "

    goto :goto_1

    :cond_3
    const-string p1, " V5 "

    :goto_1
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p3, La/G;->a:I

    packed-switch p1, :pswitch_data_0

    const-string p2, "null"

    goto/16 :goto_2

    :pswitch_0
    const-string p2, "HALTED"

    goto/16 :goto_2

    :pswitch_1
    const-string p2, "RETRY_NEXT_CYCLE"

    goto/16 :goto_2

    :pswitch_2
    const-string p2, "RETRY_FAST"

    goto/16 :goto_2

    :pswitch_3
    const-string p2, "INCOMPLETE_PV"

    goto/16 :goto_2

    :pswitch_4
    const-string p2, "OPTIONAL_FAILED"

    goto/16 :goto_2

    :pswitch_5
    const-string p2, "FALLBACK"

    goto/16 :goto_2

    :pswitch_6
    const-string p2, "RESTORED"

    goto/16 :goto_2

    :pswitch_7
    const-string p2, "FIRST_DATA_AFTER_RETRY"

    goto/16 :goto_2

    :pswitch_8
    const-string p2, "FIRST_DATA"

    goto/16 :goto_2

    :pswitch_9
    const-string p2, "CONNECTING"

    goto/16 :goto_2

    :pswitch_a
    const-string p2, "RECOVERY_CANDIDATE"

    goto/16 :goto_2

    :pswitch_b
    const-string p2, "RECOVERY_NO_NEW_ADDRESS"

    goto/16 :goto_2

    :pswitch_c
    const-string p2, "RECOVERY_FAILED"

    goto/16 :goto_2

    :pswitch_d
    const-string p2, "RECOVERY_CANCELLED"

    goto/16 :goto_2

    :pswitch_e
    const-string p2, "RECOVERY_UNAVAILABLE"

    goto/16 :goto_2

    :pswitch_f
    const-string p2, "RECOVERY_OUTSIDE_LAN"

    goto/16 :goto_2

    :pswitch_10
    const-string p2, "RECOVERY_START"

    goto/16 :goto_2

    :pswitch_11
    const-string p2, "RECOVERY_ATTEMPT"

    goto/16 :goto_2

    :pswitch_12
    const-string p2, "SEARCH_PARTIAL_CANDIDATES"

    goto/16 :goto_2

    :pswitch_13
    const-string p2, "SEARCH_PARTIAL_EMPTY"

    goto/16 :goto_2

    :pswitch_14
    const-string p2, "SEARCH_CANDIDATES"

    goto/16 :goto_2

    :pswitch_15
    const-string p2, "SEARCH_EMPTY"

    goto/16 :goto_2

    :pswitch_16
    const-string p2, "SEARCH_CANCELLED"

    goto/16 :goto_2

    :pswitch_17
    const-string p2, "SEARCH_FAILED"

    goto/16 :goto_2

    :pswitch_18
    const-string p2, "SEARCH_MODBUS"

    goto :goto_2

    :pswitch_19
    const-string p2, "SEARCH_V5"

    goto :goto_2

    :pswitch_1a
    const-string p2, "DEFAULT_OTHER"

    goto :goto_2

    :pswitch_1b
    const-string p2, "DEFAULT_VPN"

    goto :goto_2

    :pswitch_1c
    const-string p2, "DEFAULT_CELLULAR"

    goto :goto_2

    :pswitch_1d
    const-string p2, "DEFAULT_WIFI"

    goto :goto_2

    :pswitch_1e
    const-string p2, "ROUTE_CHANGED"

    goto :goto_2

    :pswitch_1f
    const-string p2, "DEFAULT_LOST"

    goto :goto_2

    :pswitch_20
    const-string p2, "DEFAULT_AVAILABLE"

    goto :goto_2

    :pswitch_21
    const-string p2, "PHONE_VPN_OFF"

    goto :goto_2

    :pswitch_22
    const-string p2, "PHONE_VPN_ON"

    goto :goto_2

    :pswitch_23
    const-string p2, "WIFI_OFF"

    goto :goto_2

    :pswitch_24
    const-string p2, "WIFI_LOST"

    goto :goto_2

    :pswitch_25
    const-string p2, "WIFI_AVAILABLE"

    goto :goto_2

    :pswitch_26
    const-string p2, "PROFILE_REQUIRED"

    goto :goto_2

    :pswitch_27
    const-string p2, "ERROR"

    goto :goto_2

    :pswitch_28
    const-string p2, "PERMISSION"

    goto :goto_2

    :pswitch_29
    const-string p2, "GROUP"

    goto :goto_2

    :pswitch_2a
    const-string p2, "FROM_SEARCH"

    goto :goto_2

    :pswitch_2b
    const-string p2, "MANUAL"

    goto :goto_2

    :pswitch_2c
    const-string p2, "SAVED"

    goto :goto_2

    :pswitch_2d
    const-string p2, "DEMO_EXIT"

    goto :goto_2

    :pswitch_2e
    const-string p2, "DEMO_ENTER"

    goto :goto_2

    :pswitch_2f
    const-string p2, "STOP"

    goto :goto_2

    :pswitch_30
    const-string p2, "RESUME"

    goto :goto_2

    :pswitch_31
    const-string p2, "OPEN"

    :goto_2
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p2, 0x29

    if-eq p1, p2, :cond_5

    const/16 p1, 0x20

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget p2, p3, La/G;->b:I

    packed-switch p2, :pswitch_data_1

    const-string p2, "null"

    goto :goto_3

    :pswitch_32
    const-string p2, "WIFI_LOCAL"

    goto :goto_3

    :pswitch_33
    const-string p2, "WIFI_FALLBACK"

    goto :goto_3

    :pswitch_34
    const-string p2, "WIFI_PREFERRED"

    goto :goto_3

    :pswitch_35
    const-string p2, "PHONE_VPN_SYSTEM"

    goto :goto_3

    :pswitch_36
    const-string p2, "VPN_PIN"

    goto :goto_3

    :pswitch_37
    const-string p2, "WIFI_PIN"

    goto :goto_3

    :pswitch_38
    const-string p2, "WIFI_DEFAULT"

    goto :goto_3

    :pswitch_39
    const-string p2, "WIFI_SPECIFIC"

    goto :goto_3

    :pswitch_3a
    const-string p2, "UNSELECTED"

    :goto_3
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget p2, p3, La/G;->c:I

    packed-switch p2, :pswitch_data_2

    const-string p2, "null"

    goto :goto_4

    :pswitch_3b
    const-string p2, "TILES"

    goto :goto_4

    :pswitch_3c
    const-string p2, "EXTRA_PV"

    goto :goto_4

    :pswitch_3d
    const-string p2, "POLL"

    goto :goto_4

    :pswitch_3e
    const-string p2, "FIRST_READ"

    goto :goto_4

    :pswitch_3f
    const-string p2, "IDENTIFY"

    goto :goto_4

    :pswitch_40
    const-string p2, "TCP_CONNECT"

    goto :goto_4

    :pswitch_41
    const-string p2, "ROUTE"

    :goto_4
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p3, La/G;->d:I

    if-eqz p2, :cond_4

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    packed-switch p2, :pswitch_data_3

    const-string p2, "null"

    goto :goto_5

    :pswitch_42
    const-string p2, "OTHER"

    goto :goto_5

    :pswitch_43
    const-string p2, "IO"

    goto :goto_5

    :pswitch_44
    const-string p2, "NETWORK_CHANGED"

    goto :goto_5

    :pswitch_45
    const-string p2, "OUTSIDE_LAN"

    goto :goto_5

    :pswitch_46
    const-string p2, "WIFI_UNAVAILABLE"

    goto :goto_5

    :pswitch_47
    const-string p2, "MODBUS_REJECTED"

    goto :goto_5

    :pswitch_48
    const-string p2, "MODBUS_BUSY"

    goto :goto_5

    :pswitch_49
    const-string p2, "PROFILE"

    goto :goto_5

    :pswitch_4a
    const-string p2, "INVALID_SAMPLE"

    goto :goto_5

    :pswitch_4b
    const-string p2, "ACCESS_DENIED"

    goto :goto_5

    :pswitch_4c
    const-string p2, "SN_MISMATCH"

    goto :goto_5

    :pswitch_4d
    const-string p2, "WRONG_UNIT"

    goto :goto_5

    :pswitch_4e
    const-string p2, "UNMATCHED_RESPONSE"

    goto :goto_5

    :pswitch_4f
    const-string p2, "INVALID_FRAME"

    goto :goto_5

    :pswitch_50
    const-string p2, "CHECKSUM"

    goto :goto_5

    :pswitch_51
    const-string p2, "TRUNCATED"

    goto :goto_5

    :pswitch_52
    const-string p2, "PEER_CLOSED"

    goto :goto_5

    :pswitch_53
    const-string p2, "SOCKET_ERROR"

    goto :goto_5

    :pswitch_54
    const-string p2, "CONNECT_FAILED"

    goto :goto_5

    :pswitch_55
    const-string p2, "NO_ROUTE"

    goto :goto_5

    :pswitch_56
    const-string p2, "TIMEOUT"

    :goto_5
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-wide p1, p3, La/G;->e:J

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "ms"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    iget-wide p1, p3, La/G;->f:J

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, La/I;->a(JLjava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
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

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
    .end packed-switch
.end method

.method public e(Ljava/lang/String;I)La/a;
    .locals 2

    iget-object v0, p0, La/I;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, ":"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, La/a;

    return-object p1
.end method

.method public f(I)V
    .locals 2

    if-eqz p1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    throw p1

    :pswitch_0
    const-string p1, "HALTED"

    goto/16 :goto_0

    :pswitch_1
    const-string p1, "RETRY_NEXT_CYCLE"

    goto/16 :goto_0

    :pswitch_2
    const-string p1, "RETRY_FAST"

    goto/16 :goto_0

    :pswitch_3
    const-string p1, "INCOMPLETE_PV"

    goto/16 :goto_0

    :pswitch_4
    const-string p1, "OPTIONAL_FAILED"

    goto/16 :goto_0

    :pswitch_5
    const-string p1, "FALLBACK"

    goto/16 :goto_0

    :pswitch_6
    const-string p1, "RESTORED"

    goto/16 :goto_0

    :pswitch_7
    const-string p1, "FIRST_DATA_AFTER_RETRY"

    goto/16 :goto_0

    :pswitch_8
    const-string p1, "FIRST_DATA"

    goto/16 :goto_0

    :pswitch_9
    const-string p1, "CONNECTING"

    goto/16 :goto_0

    :pswitch_a
    const-string p1, "RECOVERY_CANDIDATE"

    goto/16 :goto_0

    :pswitch_b
    const-string p1, "RECOVERY_NO_NEW_ADDRESS"

    goto/16 :goto_0

    :pswitch_c
    const-string p1, "RECOVERY_FAILED"

    goto/16 :goto_0

    :pswitch_d
    const-string p1, "RECOVERY_CANCELLED"

    goto/16 :goto_0

    :pswitch_e
    const-string p1, "RECOVERY_UNAVAILABLE"

    goto/16 :goto_0

    :pswitch_f
    const-string p1, "RECOVERY_OUTSIDE_LAN"

    goto/16 :goto_0

    :pswitch_10
    const-string p1, "RECOVERY_START"

    goto/16 :goto_0

    :pswitch_11
    const-string p1, "RECOVERY_ATTEMPT"

    goto/16 :goto_0

    :pswitch_12
    const-string p1, "SEARCH_PARTIAL_CANDIDATES"

    goto/16 :goto_0

    :pswitch_13
    const-string p1, "SEARCH_PARTIAL_EMPTY"

    goto/16 :goto_0

    :pswitch_14
    const-string p1, "SEARCH_CANDIDATES"

    goto/16 :goto_0

    :pswitch_15
    const-string p1, "SEARCH_EMPTY"

    goto/16 :goto_0

    :pswitch_16
    const-string p1, "SEARCH_CANCELLED"

    goto/16 :goto_0

    :pswitch_17
    const-string p1, "SEARCH_FAILED"

    goto/16 :goto_0

    :pswitch_18
    const-string p1, "SEARCH_MODBUS"

    goto :goto_0

    :pswitch_19
    const-string p1, "SEARCH_V5"

    goto :goto_0

    :pswitch_1a
    const-string p1, "DEFAULT_OTHER"

    goto :goto_0

    :pswitch_1b
    const-string p1, "DEFAULT_VPN"

    goto :goto_0

    :pswitch_1c
    const-string p1, "DEFAULT_CELLULAR"

    goto :goto_0

    :pswitch_1d
    const-string p1, "DEFAULT_WIFI"

    goto :goto_0

    :pswitch_1e
    const-string p1, "ROUTE_CHANGED"

    goto :goto_0

    :pswitch_1f
    const-string p1, "DEFAULT_LOST"

    goto :goto_0

    :pswitch_20
    const-string p1, "DEFAULT_AVAILABLE"

    goto :goto_0

    :pswitch_21
    const-string p1, "PHONE_VPN_OFF"

    goto :goto_0

    :pswitch_22
    const-string p1, "PHONE_VPN_ON"

    goto :goto_0

    :pswitch_23
    const-string p1, "WIFI_OFF"

    goto :goto_0

    :pswitch_24
    const-string p1, "WIFI_LOST"

    goto :goto_0

    :pswitch_25
    const-string p1, "WIFI_AVAILABLE"

    goto :goto_0

    :pswitch_26
    const-string p1, "PROFILE_REQUIRED"

    goto :goto_0

    :pswitch_27
    const-string p1, "ERROR"

    goto :goto_0

    :pswitch_28
    const-string p1, "PERMISSION"

    goto :goto_0

    :pswitch_29
    const-string p1, "GROUP"

    goto :goto_0

    :pswitch_2a
    const-string p1, "FROM_SEARCH"

    goto :goto_0

    :pswitch_2b
    const-string p1, "MANUAL"

    goto :goto_0

    :pswitch_2c
    const-string p1, "SAVED"

    goto :goto_0

    :pswitch_2d
    const-string p1, "DEMO_EXIT"

    goto :goto_0

    :pswitch_2e
    const-string p1, "DEMO_ENTER"

    goto :goto_0

    :pswitch_2f
    const-string p1, "STOP"

    goto :goto_0

    :pswitch_30
    const-string p1, "RESUME"

    goto :goto_0

    :pswitch_31
    const-string p1, "OPEN"

    :goto_0
    invoke-virtual {p0, v0, v1, p1}, La/I;->a(JLjava/lang/String;)V

    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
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

.method public i(La/F;)Ljava/net/Socket;
    .locals 3

    iget-object v0, p0, La/I;->a:Ljava/lang/Object;

    check-cast v0, La/F0;

    iget-object v0, v0, La/F0;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v1, p0, La/I;->b:Ljava/lang/Object;

    check-cast v1, La/a;

    const/4 v2, 0x0

    invoke-static {v0, v1, v1, v2, p1}, Lua/tehnika/monitor/MainActivity;->a(Lua/tehnika/monitor/MainActivity;La/a;La/a;La/h1;La/F;)Ljava/net/Socket;

    move-result-object p1

    return-object p1
.end method

.method public j()Ljava/util/ArrayList;
    .locals 2

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, La/I;->a:Ljava/lang/Object;

    check-cast v1, Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public k(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "permission-settings"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :sswitch_1
    const-string v0, "error"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/16 p1, 0xb

    invoke-virtual {p0, p1}, La/I;->f(I)V

    return-void

    :sswitch_2
    const-string v0, "profile-required"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/16 p1, 0xc

    invoke-virtual {p0, p1}, La/I;->f(I)V

    return-void

    :sswitch_3
    const-string v0, "permission"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :sswitch_4
    const-string v0, "permission-denied"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    :goto_0
    return-void

    :cond_2
    const/16 p1, 0xa

    invoke-virtual {p0, p1}, La/I;->f(I)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x414a36a7 -> :sswitch_4
        -0x1eda3a31 -> :sswitch_3
        -0x3300cbd -> :sswitch_2
        0x5c4d208 -> :sswitch_1
        0x9749261 -> :sswitch_0
    .end sparse-switch
.end method
