.class public final La/k0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final c:Ljava/util/regex/Pattern;


# instance fields
.field public final a:Ljava/util/ArrayDeque;

.field public final b:Ljava/text/SimpleDateFormat;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "\\b(ECONNREFUSED|ECONNRESET|ECONNABORTED|ENETUNREACH|EHOSTUNREACH|ETIMEDOUT|EACCES|EPERM)\\b"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, La/k0;->c:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, La/k0;->a:Ljava/util/ArrayDeque;

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss.SSS"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, La/k0;->b:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method public static d(Ljava/lang/Exception;)I
    .locals 14

    instance-of v0, p0, La/w1;

    if-eqz v0, :cond_0

    const/16 p0, 0xe

    return p0

    :cond_0
    instance-of v0, p0, La/t1;

    if-eqz v0, :cond_1

    const/16 p0, 0x11

    return p0

    :cond_1
    instance-of v0, p0, La/r1;

    if-eqz v0, :cond_2

    const/16 p0, 0x10

    return p0

    :cond_2
    instance-of v0, p0, La/M1;

    const/4 v1, 0x6

    if-eqz v0, :cond_4

    check-cast p0, La/M1;

    iget p0, p0, La/M1;->a:I

    if-ne p0, v1, :cond_3

    const/16 p0, 0x12

    return p0

    :cond_3
    const/16 p0, 0x13

    return p0

    :cond_4
    instance-of v0, p0, Ljava/lang/SecurityException;

    const/16 v2, 0xf

    if-eqz v0, :cond_5

    return v2

    :cond_5
    instance-of v0, p0, Ljava/io/IOException;

    const/16 v3, 0x8

    const/4 v4, 0x2

    if-eqz v0, :cond_17

    const/4 v5, 0x0

    move-object v6, p0

    move v7, v5

    :goto_0
    if-eqz v6, :cond_15

    if-lt v7, v3, :cond_6

    goto/16 :goto_7

    :cond_6
    instance-of v8, v6, Ljava/net/NoRouteToHostException;

    if-eqz v8, :cond_8

    :cond_7
    :goto_1
    move v1, v4

    goto/16 :goto_8

    :cond_8
    instance-of v8, v6, Ljava/net/SocketTimeoutException;

    const/4 v9, 0x1

    if-eqz v8, :cond_a

    :cond_9
    :goto_2
    move v1, v9

    goto/16 :goto_8

    :cond_a
    invoke-virtual {v6}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_b

    goto/16 :goto_6

    :cond_b
    sget-object v10, La/k0;->c:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->find()Z

    move-result v11

    const/4 v12, 0x3

    const/4 v13, 0x5

    if-eqz v11, :cond_f

    invoke-virtual {v10, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v11

    sparse-switch v11, :sswitch_data_0

    goto :goto_5

    :sswitch_0
    const-string v11, "EACCES"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_d

    goto :goto_5

    :sswitch_1
    const-string v11, "ECONNRESET"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_16

    goto :goto_5

    :sswitch_2
    const-string v11, "ECONNABORTED"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_c

    goto :goto_5

    :cond_c
    :goto_3
    move v1, v13

    goto/16 :goto_8

    :sswitch_3
    const-string v11, "EPERM"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_d

    goto :goto_5

    :cond_d
    move v1, v2

    goto/16 :goto_8

    :sswitch_4
    const-string v11, "ENETUNREACH"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_7

    goto :goto_5

    :sswitch_5
    const-string v11, "ECONNREFUSED"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_e

    goto :goto_5

    :cond_e
    :goto_4
    move v1, v12

    goto :goto_8

    :sswitch_6
    const-string v11, "ETIMEDOUT"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_9

    goto :goto_5

    :sswitch_7
    const-string v11, "EHOSTUNREACH"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_7

    :cond_f
    :goto_5
    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    const-string v10, "connection reset"

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_10

    goto :goto_8

    :cond_10
    const-string v10, "connection aborted"

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_11

    goto :goto_3

    :cond_11
    const-string v10, "connection refused"

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_12

    goto :goto_4

    :cond_12
    const-string v10, "no route to host"

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_7

    const-string v10, "network is unreachable"

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_13

    goto/16 :goto_1

    :cond_13
    const-string v10, "connection timed out"

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_14

    goto/16 :goto_2

    :cond_14
    :goto_6
    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v6

    goto/16 :goto_0

    :cond_15
    :goto_7
    move v1, v5

    :cond_16
    :goto_8
    if-eqz v1, :cond_17

    return v1

    :cond_17
    instance-of v1, p0, Ljava/net/ConnectException;

    if-eqz v1, :cond_18

    const/4 p0, 0x4

    return p0

    :cond_18
    instance-of v1, p0, Ljava/net/SocketException;

    if-eqz v1, :cond_19

    const/4 p0, 0x7

    return p0

    :cond_19
    instance-of v1, p0, Ljava/io/EOFException;

    if-eqz v1, :cond_1a

    return v3

    :cond_1a
    if-nez v0, :cond_1b

    const/16 p0, 0x18

    return p0

    :cond_1b
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1c

    goto/16 :goto_9

    :cond_1c
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1

    goto/16 :goto_9

    :sswitch_8
    const-string v0, "Wrong Modbus device address"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1e

    goto/16 :goto_9

    :sswitch_9
    const-string v0, "Unexpected Modbus register count"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_26

    goto/16 :goto_9

    :sswitch_a
    const-string v0, "Invalid Modbus exception CRC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_20

    goto/16 :goto_9

    :sswitch_b
    const-string v0, "Unexpected logger response"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23

    goto/16 :goto_9

    :sswitch_c
    const-string v0, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1d

    goto/16 :goto_9

    :cond_1d
    const/16 p0, 0x16

    return p0

    :sswitch_d
    const-string v0, "No matching Modbus TCP response"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23

    goto/16 :goto_9

    :sswitch_e
    const-string v0, "Modbus CRC mismatch"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_20

    goto/16 :goto_9

    :sswitch_f
    const-string v0, "Wrong Modbus unit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1e

    goto/16 :goto_9

    :cond_1e
    const/16 p0, 0xd

    return p0

    :sswitch_10
    const-string v0, "V5 frame start not found"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_26

    goto/16 :goto_9

    :sswitch_11
    const-string v0, "Truncated V5 frame"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25

    goto/16 :goto_9

    :sswitch_12
    const-string v0, "IP \u043f\u043e\u0437\u0430 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u044e \u043f\u0456\u0434\u043c\u0435\u0440\u0435\u0436\u0435\u044e Wi-Fi"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1f

    goto/16 :goto_9

    :cond_1f
    const/16 p0, 0x15

    return p0

    :sswitch_13
    const-string v0, "Invalid V5 payload length"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_26

    goto/16 :goto_9

    :sswitch_14
    const-string v0, "V5 checksum mismatch"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_20

    goto/16 :goto_9

    :cond_20
    const/16 p0, 0xa

    return p0

    :sswitch_15
    const-string v0, "Logger closed connection"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_21

    goto :goto_9

    :cond_21
    return v3

    :sswitch_16
    const-string v0, "Wi-Fi \u043d\u0435 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043e. \u041f\u0456\u0434\u043a\u043b\u044e\u0447\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0434\u043e \u043c\u0435\u0440\u0435\u0436\u0456 \u043b\u043e\u0433\u0435\u0440\u0430"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_24

    goto :goto_9

    :sswitch_17
    const-string v0, "VPN \u043d\u0435 \u043f\u0456\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0432 \u043c\u0430\u0440\u0448\u0440\u0443\u0442 \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 Wi-Fi \u043c\u0435\u0440\u0435\u0436\u0456. \u041f\u0435\u0440\u0435\u0432\u0456\u0440 \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043e \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0457 \u043c\u0435\u0440\u0435\u0436\u0456 \u0443 VPN"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_22

    goto :goto_9

    :cond_22
    return v4

    :sswitch_18
    const-string v0, "No matching V5 response"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23

    goto :goto_9

    :cond_23
    const/16 p0, 0xc

    return p0

    :sswitch_19
    const-string v0, "Invalid Modbus TCP header"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_26

    goto :goto_9

    :sswitch_1a
    const-string v0, "Invalid V5 frame"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_26

    goto :goto_9

    :sswitch_1b
    const-string v0, "Wi-Fi \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043e. \u041d\u0435 \u0432\u0434\u0430\u043b\u043e\u0441\u044f \u0432\u0438\u0437\u043d\u0430\u0447\u0438\u0442\u0438 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u0443 \u043f\u0456\u0434\u043c\u0435\u0440\u0435\u0436\u0443. \u0412\u0432\u0435\u0434\u0438 IP \u0432\u0440\u0443\u0447\u043d\u0443"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_24

    goto :goto_9

    :cond_24
    const/16 p0, 0x14

    return p0

    :sswitch_1c
    const-string v0, "Invalid Modbus frame length"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_26

    goto :goto_9

    :sswitch_1d
    const-string v0, "Truncated V5 header"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25

    goto :goto_9

    :cond_25
    const/16 p0, 0x9

    return p0

    :sswitch_1e
    const-string v0, "Invalid FC03 response"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_26

    :goto_9
    const/16 p0, 0x17

    return p0

    :cond_26
    const/16 p0, 0xb

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x67dff9b3 -> :sswitch_7
        -0x56b2dc04 -> :sswitch_6
        -0x53a48f61 -> :sswitch_5
        -0x497727be -> :sswitch_4
        0x3f1c0b5 -> :sswitch_3
        0x2470719e -> :sswitch_2
        0x5c1596de -> :sswitch_1
        0x7971d3aa -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        -0x7201b5a8 -> :sswitch_1e
        -0x685cead4 -> :sswitch_1d
        -0x65a5fa4e -> :sswitch_1c
        -0x5684eb3b -> :sswitch_1b
        -0x3985732b -> :sswitch_1a
        -0x29bd993b -> :sswitch_19
        -0x27bf0222 -> :sswitch_18
        -0x18b5c15a -> :sswitch_17
        -0x181b8a5d -> :sswitch_16
        0x9b633a2 -> :sswitch_15
        0xdccb5ca -> :sswitch_14
        0x150ef750 -> :sswitch_13
        0x1a42a26e -> :sswitch_12
        0x1d9426ee -> :sswitch_11
        0x1ddbfa43 -> :sswitch_10
        0x240bc5f3 -> :sswitch_f
        0x303ba33c -> :sswitch_e
        0x4135fb7e -> :sswitch_d
        0x5389375e -> :sswitch_c
        0x59b08322 -> :sswitch_b
        0x5f1ba8ca -> :sswitch_a
        0x6c3642e5 -> :sswitch_9
        0x6fef0dd9 -> :sswitch_8
    .end sparse-switch
.end method

.method public static e(Ljava/util/ArrayList;)Ljava/lang/String;
    .locals 5

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x64

    if-gt v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TEHNIKA Android 0.3.2\nLog v3 | local time | ms = stage duration"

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

    check-cast v3, La/j0;

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v4, v3, La/j0;->a:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, v3, La/j0;->b:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method


# virtual methods
.method public final declared-synchronized a(JLjava/lang/String;)V
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/k0;->a:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/16 v1, 0x64

    if-ne v0, v1, :cond_0

    iget-object v0, p0, La/k0;->a:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    iget-object v0, p0, La/k0;->a:Ljava/util/ArrayDeque;

    new-instance v1, La/j0;

    iget-object v2, p0, La/k0;->b:Ljava/text/SimpleDateFormat;

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, p3}, La/j0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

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

.method public final b(IZLa/i0;)V
    .locals 8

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

    iget p1, p3, La/i0;->a:I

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
    const-string p2, "PV_COUNTERS_CONSISTENT"

    goto/16 :goto_2

    :pswitch_4
    const-string p2, "PV_DAY_ABOVE_TOTAL"

    goto/16 :goto_2

    :pswitch_5
    const-string p2, "BATTERY_CONSISTENT"

    goto/16 :goto_2

    :pswitch_6
    const-string p2, "BATTERY_POWER_MISMATCH"

    goto/16 :goto_2

    :pswitch_7
    const-string p2, "BATTERY_CURRENT_HIGH_X10"

    goto/16 :goto_2

    :pswitch_8
    const-string p2, "BATTERY_CURRENT_LOW_X10"

    goto/16 :goto_2

    :pswitch_9
    const-string p2, "INCOMPLETE_PV"

    goto/16 :goto_2

    :pswitch_a
    const-string p2, "OPTIONAL_FAILED"

    goto/16 :goto_2

    :pswitch_b
    const-string p2, "FALLBACK"

    goto/16 :goto_2

    :pswitch_c
    const-string p2, "RESTORED"

    goto/16 :goto_2

    :pswitch_d
    const-string p2, "FIRST_DATA_AFTER_RETRY"

    goto/16 :goto_2

    :pswitch_e
    const-string p2, "FIRST_DATA"

    goto/16 :goto_2

    :pswitch_f
    const-string p2, "CONNECTING"

    goto/16 :goto_2

    :pswitch_10
    const-string p2, "SEARCH_SAVED_AMBIGUOUS"

    goto/16 :goto_2

    :pswitch_11
    const-string p2, "SEARCH_SAVED_NO_MATCH"

    goto/16 :goto_2

    :pswitch_12
    const-string p2, "SEARCH_SAVED_NEW_IP"

    goto/16 :goto_2

    :pswitch_13
    const-string p2, "SEARCH_SAVED_SAME_IP"

    goto/16 :goto_2

    :pswitch_14
    const-string p2, "RETRY_SAVED_IP_2S"

    goto/16 :goto_2

    :pswitch_15
    const-string p2, "SAVED_RETRY"

    goto/16 :goto_2

    :pswitch_16
    const-string p2, "RECOVERY_IP_RETRY"

    goto/16 :goto_2

    :pswitch_17
    const-string p2, "RECOVERY_BUSY"

    goto/16 :goto_2

    :pswitch_18
    const-string p2, "RECOVERY_VPN"

    goto/16 :goto_2

    :pswitch_19
    const-string p2, "RECOVERY_COOLDOWN"

    goto/16 :goto_2

    :pswitch_1a
    const-string p2, "RECOVERY_WAIT_SECOND"

    goto/16 :goto_2

    :pswitch_1b
    const-string p2, "RECOVERY_WAIT_FIRST"

    goto/16 :goto_2

    :pswitch_1c
    const-string p2, "RECOVERY_REJECTED"

    goto/16 :goto_2

    :pswitch_1d
    const-string p2, "RECOVERY_CONFIRMED"

    goto/16 :goto_2

    :pswitch_1e
    const-string p2, "RECOVERY_CANDIDATE"

    goto/16 :goto_2

    :pswitch_1f
    const-string p2, "RECOVERY_OTHER_AT_IP"

    goto/16 :goto_2

    :pswitch_20
    const-string p2, "RECOVERY_AMBIGUOUS"

    goto/16 :goto_2

    :pswitch_21
    const-string p2, "RECOVERY_SAME_IP"

    goto/16 :goto_2

    :pswitch_22
    const-string p2, "RECOVERY_NO_REPLY"

    goto/16 :goto_2

    :pswitch_23
    const-string p2, "RECOVERY_FAILED"

    goto/16 :goto_2

    :pswitch_24
    const-string p2, "RECOVERY_CANCELLED"

    goto/16 :goto_2

    :pswitch_25
    const-string p2, "RECOVERY_UNAVAILABLE"

    goto/16 :goto_2

    :pswitch_26
    const-string p2, "RECOVERY_OUTSIDE_LAN"

    goto/16 :goto_2

    :pswitch_27
    const-string p2, "RECOVERY_START"

    goto/16 :goto_2

    :pswitch_28
    const-string p2, "RECOVERY_ATTEMPT"

    goto/16 :goto_2

    :pswitch_29
    const-string p2, "SEARCH_PARTIAL_CANDIDATES"

    goto/16 :goto_2

    :pswitch_2a
    const-string p2, "SEARCH_PARTIAL_EMPTY"

    goto/16 :goto_2

    :pswitch_2b
    const-string p2, "SEARCH_CANDIDATES"

    goto/16 :goto_2

    :pswitch_2c
    const-string p2, "SEARCH_EMPTY"

    goto/16 :goto_2

    :pswitch_2d
    const-string p2, "SEARCH_CANCELLED"

    goto/16 :goto_2

    :pswitch_2e
    const-string p2, "SEARCH_FAILED"

    goto/16 :goto_2

    :pswitch_2f
    const-string p2, "SEARCH_MODBUS"

    goto/16 :goto_2

    :pswitch_30
    const-string p2, "SEARCH_V5"

    goto/16 :goto_2

    :pswitch_31
    const-string p2, "DEFAULT_OTHER"

    goto :goto_2

    :pswitch_32
    const-string p2, "DEFAULT_VPN"

    goto :goto_2

    :pswitch_33
    const-string p2, "DEFAULT_CELLULAR"

    goto :goto_2

    :pswitch_34
    const-string p2, "DEFAULT_WIFI"

    goto :goto_2

    :pswitch_35
    const-string p2, "ROUTE_CHANGED"

    goto :goto_2

    :pswitch_36
    const-string p2, "DEFAULT_LOST"

    goto :goto_2

    :pswitch_37
    const-string p2, "DEFAULT_AVAILABLE"

    goto :goto_2

    :pswitch_38
    const-string p2, "PHONE_VPN_OFF"

    goto :goto_2

    :pswitch_39
    const-string p2, "PHONE_VPN_ON"

    goto :goto_2

    :pswitch_3a
    const-string p2, "WIFI_OFF"

    goto :goto_2

    :pswitch_3b
    const-string p2, "WIFI_LOST"

    goto :goto_2

    :pswitch_3c
    const-string p2, "WIFI_AVAILABLE"

    goto :goto_2

    :pswitch_3d
    const-string p2, "PROFILE_REQUIRED"

    goto :goto_2

    :pswitch_3e
    const-string p2, "ERROR"

    goto :goto_2

    :pswitch_3f
    const-string p2, "PERMISSION"

    goto :goto_2

    :pswitch_40
    const-string p2, "GROUP"

    goto :goto_2

    :pswitch_41
    const-string p2, "FROM_SEARCH"

    goto :goto_2

    :pswitch_42
    const-string p2, "MANUAL"

    goto :goto_2

    :pswitch_43
    const-string p2, "SAVED"

    goto :goto_2

    :pswitch_44
    const-string p2, "DEMO_EXIT"

    goto :goto_2

    :pswitch_45
    const-string p2, "DEMO_ENTER"

    goto :goto_2

    :pswitch_46
    const-string p2, "STOP"

    goto :goto_2

    :pswitch_47
    const-string p2, "ROUTE_READY_RETRY"

    goto :goto_2

    :pswitch_48
    const-string p2, "RESUME_STALE"

    goto :goto_2

    :pswitch_49
    const-string p2, "RESUME"

    goto :goto_2

    :pswitch_4a
    const-string p2, "OPEN"

    :goto_2
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p2, 0x3c

    const/16 v1, 0x20

    if-eq p1, p2, :cond_7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v2, p3, La/i0;->b:I

    packed-switch v2, :pswitch_data_1

    const-string v2, "null"

    goto :goto_3

    :pswitch_4b
    const-string v2, "WIFI_LOCAL"

    goto :goto_3

    :pswitch_4c
    const-string v2, "WIFI_FALLBACK"

    goto :goto_3

    :pswitch_4d
    const-string v2, "WIFI_PREFERRED"

    goto :goto_3

    :pswitch_4e
    const-string v2, "PHONE_VPN_SYSTEM"

    goto :goto_3

    :pswitch_4f
    const-string v2, "VPN_PIN"

    goto :goto_3

    :pswitch_50
    const-string v2, "WIFI_PIN"

    goto :goto_3

    :pswitch_51
    const-string v2, "WIFI_DEFAULT"

    goto :goto_3

    :pswitch_52
    const-string v2, "WIFI_SPECIFIC"

    goto :goto_3

    :pswitch_53
    const-string v2, "UNSELECTED"

    :goto_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v2, p3, La/i0;->d:I

    packed-switch v2, :pswitch_data_2

    const-string v2, "null"

    goto :goto_4

    :pswitch_54
    const-string v2, "TILES"

    goto :goto_4

    :pswitch_55
    const-string v2, "EXTRA_PV"

    goto :goto_4

    :pswitch_56
    const-string v2, "POLL"

    goto :goto_4

    :pswitch_57
    const-string v2, "FIRST_READ"

    goto :goto_4

    :pswitch_58
    const-string v2, "IDENTIFY"

    goto :goto_4

    :pswitch_59
    const-string v2, "TCP_CONNECT"

    goto :goto_4

    :pswitch_5a
    const-string v2, "ROUTE"

    :goto_4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p3, La/i0;->e:I

    if-eqz v2, :cond_4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    packed-switch v2, :pswitch_data_3

    const-string v2, "null"

    goto :goto_5

    :pswitch_5b
    const-string v2, "OTHER"

    goto :goto_5

    :pswitch_5c
    const-string v2, "IO"

    goto :goto_5

    :pswitch_5d
    const-string v2, "NETWORK_CHANGED"

    goto :goto_5

    :pswitch_5e
    const-string v2, "OUTSIDE_LAN"

    goto :goto_5

    :pswitch_5f
    const-string v2, "WIFI_UNAVAILABLE"

    goto :goto_5

    :pswitch_60
    const-string v2, "MODBUS_REJECTED"

    goto :goto_5

    :pswitch_61
    const-string v2, "MODBUS_BUSY"

    goto :goto_5

    :pswitch_62
    const-string v2, "PROFILE"

    goto :goto_5

    :pswitch_63
    const-string v2, "INVALID_SAMPLE"

    goto :goto_5

    :pswitch_64
    const-string v2, "ACCESS_DENIED"

    goto :goto_5

    :pswitch_65
    const-string v2, "SN_MISMATCH"

    goto :goto_5

    :pswitch_66
    const-string v2, "WRONG_UNIT"

    goto :goto_5

    :pswitch_67
    const-string v2, "UNMATCHED_RESPONSE"

    goto :goto_5

    :pswitch_68
    const-string v2, "INVALID_FRAME"

    goto :goto_5

    :pswitch_69
    const-string v2, "CHECKSUM"

    goto :goto_5

    :pswitch_6a
    const-string v2, "TRUNCATED"

    goto :goto_5

    :pswitch_6b
    const-string v2, "PEER_CLOSED"

    goto :goto_5

    :pswitch_6c
    const-string v2, "SOCKET_ERROR"

    goto :goto_5

    :pswitch_6d
    const-string v2, "CONNECTION_RESET"

    goto :goto_5

    :pswitch_6e
    const-string v2, "CONNECTION_ABORTED"

    goto :goto_5

    :pswitch_6f
    const-string v2, "CONNECT_FAILED"

    goto :goto_5

    :pswitch_70
    const-string v2, "CONNECT_REFUSED"

    goto :goto_5

    :pswitch_71
    const-string v2, "NO_ROUTE"

    goto :goto_5

    :pswitch_72
    const-string v2, "TIMEOUT"

    :goto_5
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-wide v2, p3, La/i0;->g:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "ms"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p3, La/i0;->i:J

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-ltz v7, :cond_5

    const-string v7, " route="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    iget-wide v3, p3, La/i0;->j:J

    cmp-long v7, v3, v5

    if-ltz v7, :cond_6

    const-string v7, " tcp="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    iget-wide v3, p3, La/i0;->k:J

    cmp-long v5, v3, v5

    if-ltz v5, :cond_7

    const-string v5, " identify="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    iget v2, p3, La/i0;->f:I

    if-eqz v2, :cond_b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    if-eq v2, v3, :cond_a

    const/4 v3, 0x2

    if-eq v2, v3, :cond_9

    const/4 v3, 0x3

    if-eq v2, v3, :cond_8

    const-string v2, "null"

    goto :goto_6

    :cond_8
    const-string v2, "CUSTOM_PORT"

    goto :goto_6

    :cond_9
    const-string v2, "PORT_502"

    goto :goto_6

    :cond_a
    const-string v2, "PORT_8899"

    :goto_6
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b
    iget v2, p3, La/i0;->c:I

    if-eqz v2, :cond_10

    if-eq p1, p2, :cond_10

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 p1, 0x1

    if-eq v2, p1, :cond_f

    const/4 p1, 0x2

    if-eq v2, p1, :cond_e

    const/4 p1, 0x3

    if-eq v2, p1, :cond_d

    const/4 p1, 0x4

    if-eq v2, p1, :cond_c

    const-string p1, "null"

    goto :goto_7

    :cond_c
    const-string p1, "SAVED_IP_SELF"

    goto :goto_7

    :cond_d
    const-string p1, "SAVED_IP_UNKNOWN"

    goto :goto_7

    :cond_e
    const-string p1, "SAVED_IP_ROUTED"

    goto :goto_7

    :cond_f
    const-string p1, "SAVED_IP_LOCAL"

    :goto_7
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_10
    iget-wide p1, p3, La/i0;->h:J

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, La/k0;->a(JLjava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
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
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_5a
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1
        :pswitch_72
        :pswitch_71
        :pswitch_70
        :pswitch_6f
        :pswitch_6e
        :pswitch_6d
        :pswitch_6c
        :pswitch_6b
        :pswitch_6a
        :pswitch_69
        :pswitch_68
        :pswitch_67
        :pswitch_66
        :pswitch_65
        :pswitch_64
        :pswitch_63
        :pswitch_62
        :pswitch_61
        :pswitch_60
        :pswitch_5f
        :pswitch_5e
        :pswitch_5d
        :pswitch_5c
        :pswitch_5b
    .end packed-switch
.end method

.method public final c(I)V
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
    const-string p1, "PV_COUNTERS_CONSISTENT"

    goto/16 :goto_0

    :pswitch_4
    const-string p1, "PV_DAY_ABOVE_TOTAL"

    goto/16 :goto_0

    :pswitch_5
    const-string p1, "BATTERY_CONSISTENT"

    goto/16 :goto_0

    :pswitch_6
    const-string p1, "BATTERY_POWER_MISMATCH"

    goto/16 :goto_0

    :pswitch_7
    const-string p1, "BATTERY_CURRENT_HIGH_X10"

    goto/16 :goto_0

    :pswitch_8
    const-string p1, "BATTERY_CURRENT_LOW_X10"

    goto/16 :goto_0

    :pswitch_9
    const-string p1, "INCOMPLETE_PV"

    goto/16 :goto_0

    :pswitch_a
    const-string p1, "OPTIONAL_FAILED"

    goto/16 :goto_0

    :pswitch_b
    const-string p1, "FALLBACK"

    goto/16 :goto_0

    :pswitch_c
    const-string p1, "RESTORED"

    goto/16 :goto_0

    :pswitch_d
    const-string p1, "FIRST_DATA_AFTER_RETRY"

    goto/16 :goto_0

    :pswitch_e
    const-string p1, "FIRST_DATA"

    goto/16 :goto_0

    :pswitch_f
    const-string p1, "CONNECTING"

    goto/16 :goto_0

    :pswitch_10
    const-string p1, "SEARCH_SAVED_AMBIGUOUS"

    goto/16 :goto_0

    :pswitch_11
    const-string p1, "SEARCH_SAVED_NO_MATCH"

    goto/16 :goto_0

    :pswitch_12
    const-string p1, "SEARCH_SAVED_NEW_IP"

    goto/16 :goto_0

    :pswitch_13
    const-string p1, "SEARCH_SAVED_SAME_IP"

    goto/16 :goto_0

    :pswitch_14
    const-string p1, "RETRY_SAVED_IP_2S"

    goto/16 :goto_0

    :pswitch_15
    const-string p1, "SAVED_RETRY"

    goto/16 :goto_0

    :pswitch_16
    const-string p1, "RECOVERY_IP_RETRY"

    goto/16 :goto_0

    :pswitch_17
    const-string p1, "RECOVERY_BUSY"

    goto/16 :goto_0

    :pswitch_18
    const-string p1, "RECOVERY_VPN"

    goto/16 :goto_0

    :pswitch_19
    const-string p1, "RECOVERY_COOLDOWN"

    goto/16 :goto_0

    :pswitch_1a
    const-string p1, "RECOVERY_WAIT_SECOND"

    goto/16 :goto_0

    :pswitch_1b
    const-string p1, "RECOVERY_WAIT_FIRST"

    goto/16 :goto_0

    :pswitch_1c
    const-string p1, "RECOVERY_REJECTED"

    goto/16 :goto_0

    :pswitch_1d
    const-string p1, "RECOVERY_CONFIRMED"

    goto/16 :goto_0

    :pswitch_1e
    const-string p1, "RECOVERY_CANDIDATE"

    goto/16 :goto_0

    :pswitch_1f
    const-string p1, "RECOVERY_OTHER_AT_IP"

    goto/16 :goto_0

    :pswitch_20
    const-string p1, "RECOVERY_AMBIGUOUS"

    goto/16 :goto_0

    :pswitch_21
    const-string p1, "RECOVERY_SAME_IP"

    goto/16 :goto_0

    :pswitch_22
    const-string p1, "RECOVERY_NO_REPLY"

    goto/16 :goto_0

    :pswitch_23
    const-string p1, "RECOVERY_FAILED"

    goto/16 :goto_0

    :pswitch_24
    const-string p1, "RECOVERY_CANCELLED"

    goto/16 :goto_0

    :pswitch_25
    const-string p1, "RECOVERY_UNAVAILABLE"

    goto/16 :goto_0

    :pswitch_26
    const-string p1, "RECOVERY_OUTSIDE_LAN"

    goto/16 :goto_0

    :pswitch_27
    const-string p1, "RECOVERY_START"

    goto/16 :goto_0

    :pswitch_28
    const-string p1, "RECOVERY_ATTEMPT"

    goto/16 :goto_0

    :pswitch_29
    const-string p1, "SEARCH_PARTIAL_CANDIDATES"

    goto/16 :goto_0

    :pswitch_2a
    const-string p1, "SEARCH_PARTIAL_EMPTY"

    goto/16 :goto_0

    :pswitch_2b
    const-string p1, "SEARCH_CANDIDATES"

    goto/16 :goto_0

    :pswitch_2c
    const-string p1, "SEARCH_EMPTY"

    goto/16 :goto_0

    :pswitch_2d
    const-string p1, "SEARCH_CANCELLED"

    goto/16 :goto_0

    :pswitch_2e
    const-string p1, "SEARCH_FAILED"

    goto/16 :goto_0

    :pswitch_2f
    const-string p1, "SEARCH_MODBUS"

    goto/16 :goto_0

    :pswitch_30
    const-string p1, "SEARCH_V5"

    goto/16 :goto_0

    :pswitch_31
    const-string p1, "DEFAULT_OTHER"

    goto :goto_0

    :pswitch_32
    const-string p1, "DEFAULT_VPN"

    goto :goto_0

    :pswitch_33
    const-string p1, "DEFAULT_CELLULAR"

    goto :goto_0

    :pswitch_34
    const-string p1, "DEFAULT_WIFI"

    goto :goto_0

    :pswitch_35
    const-string p1, "ROUTE_CHANGED"

    goto :goto_0

    :pswitch_36
    const-string p1, "DEFAULT_LOST"

    goto :goto_0

    :pswitch_37
    const-string p1, "DEFAULT_AVAILABLE"

    goto :goto_0

    :pswitch_38
    const-string p1, "PHONE_VPN_OFF"

    goto :goto_0

    :pswitch_39
    const-string p1, "PHONE_VPN_ON"

    goto :goto_0

    :pswitch_3a
    const-string p1, "WIFI_OFF"

    goto :goto_0

    :pswitch_3b
    const-string p1, "WIFI_LOST"

    goto :goto_0

    :pswitch_3c
    const-string p1, "WIFI_AVAILABLE"

    goto :goto_0

    :pswitch_3d
    const-string p1, "PROFILE_REQUIRED"

    goto :goto_0

    :pswitch_3e
    const-string p1, "ERROR"

    goto :goto_0

    :pswitch_3f
    const-string p1, "PERMISSION"

    goto :goto_0

    :pswitch_40
    const-string p1, "GROUP"

    goto :goto_0

    :pswitch_41
    const-string p1, "FROM_SEARCH"

    goto :goto_0

    :pswitch_42
    const-string p1, "MANUAL"

    goto :goto_0

    :pswitch_43
    const-string p1, "SAVED"

    goto :goto_0

    :pswitch_44
    const-string p1, "DEMO_EXIT"

    goto :goto_0

    :pswitch_45
    const-string p1, "DEMO_ENTER"

    goto :goto_0

    :pswitch_46
    const-string p1, "STOP"

    goto :goto_0

    :pswitch_47
    const-string p1, "ROUTE_READY_RETRY"

    goto :goto_0

    :pswitch_48
    const-string p1, "RESUME_STALE"

    goto :goto_0

    :pswitch_49
    const-string p1, "RESUME"

    goto :goto_0

    :pswitch_4a
    const-string p1, "OPEN"

    :goto_0
    invoke-virtual {p0, v0, v1, p1}, La/k0;->a(JLjava/lang/String;)V

    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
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

.method public final f(La/y;Ljava/util/ArrayList;)Z
    .locals 7

    const/4 v0, 0x0

    if-eqz p1, :cond_7

    iget-boolean v1, p1, La/y;->c:Z

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v0

    :cond_1
    :goto_0
    if-lt v3, v1, :cond_4

    if-nez v2, :cond_2

    const/16 p1, 0x3a

    goto :goto_1

    :cond_2
    iget-object p1, p1, La/y;->a:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/16 p1, 0x38

    goto :goto_1

    :cond_3
    const/16 p1, 0x39

    :goto_1
    invoke-virtual {p0, p1}, La/k0;->c(I)V

    return v0

    :cond_4
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, La/b0;

    invoke-virtual {v4}, La/b0;->a()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {p1}, La/y;->d()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v4, La/b0;->b:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    goto :goto_0

    :cond_5
    iget-object v4, v4, La/b0;->a:Ljava/lang/String;

    if-eqz v2, :cond_6

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    const/16 p1, 0x3b

    invoke-virtual {p0, p1}, La/k0;->c(I)V

    const/4 p1, 0x1

    return p1

    :cond_6
    move-object v2, v4

    goto :goto_0

    :cond_7
    :goto_2
    return v0
.end method

.method public final g(Ljava/lang/String;)V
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
    const/16 p1, 0xd

    invoke-virtual {p0, p1}, La/k0;->c(I)V

    return-void

    :sswitch_2
    const-string v0, "profile-required"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/16 p1, 0xe

    invoke-virtual {p0, p1}, La/k0;->c(I)V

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
    const/16 p1, 0xc

    invoke-virtual {p0, p1}, La/k0;->c(I)V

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
