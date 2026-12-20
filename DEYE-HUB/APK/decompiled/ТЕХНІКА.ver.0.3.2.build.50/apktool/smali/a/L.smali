.class public abstract La/L;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[Ljava/lang/String;

.field public static final b:[Ljava/lang/String;

.field public static final c:[Ljava/lang/String;

.field public static volatile d:I

.field public static volatile e:Z

.field public static final f:[[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 33

    const-string v31, "program_6_soc_number"

    const-string v32, "program_6_charging_select"

    const-string v1, "io_mode_select"

    const-string v2, "generator_power_sensor"

    const-string v3, "generator_binary_sensor"

    const-string v4, "generator_grid_side_switch"

    const-string v5, "battery_capacity_number"

    const-string v6, "battery_shutdown_soc_number"

    const-string v7, "battery_control_mode_select"

    const-string v8, "battery_operation_mode_select"

    const-string v9, "battery_current_sensor"

    const-string v10, "battery_voltage_sensor"

    const-string v11, "battery_power_sensor"

    const-string v12, "battery_sensor"

    const-string v13, "date_time_datetime"

    const-string v14, "time_of_use_select"

    const-string v15, "program_1_time_time"

    const-string v16, "program_1_soc_number"

    const-string v17, "program_1_charging_select"

    const-string v18, "program_2_time_time"

    const-string v19, "program_2_soc_number"

    const-string v20, "program_2_charging_select"

    const-string v21, "program_3_time_time"

    const-string v22, "program_3_soc_number"

    const-string v23, "program_3_charging_select"

    const-string v24, "program_4_time_time"

    const-string v25, "program_4_soc_number"

    const-string v26, "program_4_charging_select"

    const-string v27, "program_5_time_time"

    const-string v28, "program_5_soc_number"

    const-string v29, "program_5_charging_select"

    const-string v30, "program_6_time_time"

    filled-new-array/range {v1 .. v32}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/L;->a:[Ljava/lang/String;

    const-string v7, "battery_power_sensor"

    const-string v8, "battery_sensor"

    const-string v1, "battery_capacity_number"

    const-string v2, "battery_shutdown_soc_number"

    const-string v3, "battery_control_mode_select"

    const-string v4, "battery_operation_mode_select"

    const-string v5, "battery_current_sensor"

    const-string v6, "battery_voltage_sensor"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/L;->b:[Ljava/lang/String;

    const-string v0, "Generator"

    const-string v1, "Both"

    const-string v2, "Disabled"

    const-string v3, "Grid"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/L;->c:[Ljava/lang/String;

    const/4 v0, 0x1

    sput-boolean v0, La/L;->e:Z

    const-string v16, "pv8_voltage_sensor"

    const-string v17, "pv8_current_sensor"

    const-string v1, "today_production_sensor"

    const-string v2, "pv1_voltage_sensor"

    const-string v3, "pv1_current_sensor"

    const-string v4, "pv2_voltage_sensor"

    const-string v5, "pv2_current_sensor"

    const-string v6, "pv3_voltage_sensor"

    const-string v7, "pv3_current_sensor"

    const-string v8, "pv4_voltage_sensor"

    const-string v9, "pv4_current_sensor"

    const-string v10, "pv5_voltage_sensor"

    const-string v11, "pv5_current_sensor"

    const-string v12, "pv6_voltage_sensor"

    const-string v13, "pv6_current_sensor"

    const-string v14, "pv7_voltage_sensor"

    const-string v15, "pv7_current_sensor"

    filled-new-array/range {v1 .. v17}, [Ljava/lang/String;

    move-result-object v0

    const-string v8, "grid_l3_voltage_sensor"

    const-string v9, "grid_l3_current_sensor"

    const-string v1, "grid_frequency_sensor"

    const-string v2, "grid_voltage_sensor"

    const-string v3, "grid_current_sensor"

    const-string v4, "grid_l1_voltage_sensor"

    const-string v5, "grid_l1_current_sensor"

    const-string v6, "grid_l2_voltage_sensor"

    const-string v7, "grid_l2_current_sensor"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "battery_temperature_sensor"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v10, "load_l3_voltage_sensor"

    const-string v11, "load_l3_current_sensor"

    const-string v3, "today_load_consumption_sensor"

    const-string v4, "load_voltage_sensor"

    const-string v5, "load_current_sensor"

    const-string v6, "load_l1_voltage_sensor"

    const-string v7, "load_l1_current_sensor"

    const-string v8, "load_l2_voltage_sensor"

    const-string v9, "load_l2_current_sensor"

    filled-new-array/range {v3 .. v11}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/L;->f:[[Ljava/lang/String;

    return-void
.end method

.method public static A(Ljava/net/Socket;JLjava/util/function/BooleanSupplier;)Ljava/lang/String;
    .locals 13

    new-instance v0, La/n0;

    invoke-virtual {p0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    move-object v5, p0

    move-wide v2, p1

    move-object/from16 v4, p3

    invoke-direct/range {v0 .. v5}, La/n0;-><init>(Ljava/io/InputStream;JLjava/util/function/BooleanSupplier;Ljava/net/Socket;)V

    const/4 p0, 0x0

    move v1, p0

    :goto_0
    const/16 v2, 0x8

    const-string v3, ""

    if-ge v1, v2, :cond_6

    invoke-interface/range {p3 .. p3}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v4

    if-nez v4, :cond_6

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    cmp-long v4, v4, p1

    if-ltz v4, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {v0}, La/L;->x(Ljava/io/InputStream;)[B

    move-result-object v4

    array-length v5, v4

    const/16 v6, 0x1b

    if-lt v5, v6, :cond_4

    array-length v5, v4

    const/16 v6, 0x40d

    if-gt v5, v6, :cond_4

    aget-byte v5, v4, p0

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0xa5

    if-ne v5, v6, :cond_4

    array-length v5, v4

    const/4 v6, 0x1

    aget-byte v7, v4, v6

    and-int/lit16 v7, v7, 0xff

    const/4 v8, 0x2

    aget-byte v9, v4, v8

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v2, v9, 0x8

    or-int/2addr v2, v7

    add-int/lit8 v2, v2, 0xd

    if-ne v5, v2, :cond_4

    const/4 v2, 0x3

    aget-byte v2, v4, v2

    and-int/lit16 v2, v2, 0xff

    const/16 v5, 0x10

    if-ne v2, v5, :cond_4

    const/4 v2, 0x4

    aget-byte v5, v4, v2

    and-int/lit16 v5, v5, 0xff

    const/16 v7, 0x15

    if-ne v5, v7, :cond_4

    const/16 v5, 0xb

    aget-byte v5, v4, v5

    if-ne v5, v8, :cond_4

    array-length v5, v4

    sub-int/2addr v5, v6

    aget-byte v5, v4, v5

    if-ne v5, v7, :cond_4

    array-length v5, v4

    sub-int/2addr v5, v8

    aget-byte v5, v4, v5

    and-int/lit16 v5, v5, 0xff

    invoke-static {v4}, La/L;->d([B)I

    move-result v6

    if-eq v5, v6, :cond_1

    goto :goto_2

    :cond_1
    const-wide/16 v5, 0x0

    move v7, p0

    move-wide v8, v5

    :goto_1
    if-lt v7, v2, :cond_3

    cmp-long v2, v8, v5

    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {v8, v9}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_3
    add-int/lit8 v10, v7, 0x7

    aget-byte v10, v4, v10

    and-int/lit16 v10, v10, 0xff

    int-to-long v10, v10

    mul-int/lit8 v12, v7, 0x8

    shl-long/2addr v10, v12

    or-long/2addr v8, v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    return-object v3

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_6
    :goto_3
    return-object v3
.end method

.method public static B(Ljava/util/Map;)Ljava/util/ArrayList;
    .locals 2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "registers"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, La/L;->c(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public static C(Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/DatagramSocket;

    invoke-direct {v1}, Ljava/net/DatagramSocket;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    new-instance v2, Ljava/net/InetSocketAddress;

    invoke-direct {v2, p0, p1}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1, v2}, Ljava/net/DatagramSocket;->connect(Ljava/net/SocketAddress;)V

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->getLocalAddress()Ljava/net/InetAddress;

    move-result-object p0

    instance-of p1, p0, Ljava/net/Inet4Address;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catchall_1
    move-exception p0

    move-object v0, p0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    goto :goto_2

    :goto_0
    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_1
    if-eqz v0, :cond_2

    if-eq v0, p0, :cond_1

    :try_start_3
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    move-object p0, v0

    :cond_2
    throw p0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    :goto_2
    const-string p0, ""

    return-object p0
.end method

.method public static D(La/Q1;La/Q1;II)La/Q1;
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    const/4 v4, 0x0

    const/4 v5, -0x1

    if-lt v2, v5, :cond_a

    const/4 v6, 0x1

    if-gt v2, v6, :cond_a

    if-lt v3, v5, :cond_a

    if-le v3, v6, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-virtual {v0}, La/Q1;->h()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-virtual {v1}, La/Q1;->h()Z

    move-result v7

    if-eqz v7, :cond_a

    iget-wide v7, v0, La/Q1;->d:J

    iget-wide v9, v1, La/Q1;->d:J

    sub-long v11, v7, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->abs(J)J

    move-result-wide v11

    const-wide/16 v13, 0xbb8

    cmp-long v11, v11, v13

    if-lez v11, :cond_1

    goto/16 :goto_5

    :cond_1
    iget-boolean v11, v0, La/Q1;->b:Z

    if-nez v11, :cond_3

    iget-boolean v11, v1, La/Q1;->b:Z

    if-eqz v11, :cond_2

    goto :goto_0

    :cond_2
    iget-object v11, v0, La/Q1;->j:Ljava/lang/Double;

    iget-object v12, v1, La/Q1;->j:Ljava/lang/Double;

    invoke-static {v11, v12, v5}, La/L;->e(Ljava/lang/Double;Ljava/lang/Double;I)Ljava/lang/Double;

    move-result-object v11

    goto :goto_1

    :cond_3
    :goto_0
    move-object v11, v4

    :goto_1
    if-eqz v11, :cond_4

    invoke-virtual {v11}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v11

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    div-double/2addr v11, v13

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    :cond_4
    move-object/from16 v22, v11

    iget-object v11, v0, La/Q1;->k:Ljava/lang/Double;

    if-nez v2, :cond_5

    move-object/from16 v24, v11

    goto :goto_4

    :cond_5
    iget-object v12, v1, La/Q1;->k:Ljava/lang/Double;

    if-ne v2, v6, :cond_6

    move-object/from16 v24, v12

    goto :goto_4

    :cond_6
    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/Double;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/Double;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_3

    :cond_7
    const-wide/16 v13, 0x0

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/Double;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/Double;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    :cond_8
    :goto_2
    move-object/from16 v24, v4

    goto :goto_4

    :cond_9
    :goto_3
    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    goto :goto_2

    :goto_4
    new-instance v12, La/Q1;

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v14

    iget-object v4, v0, La/Q1;->e:Ljava/lang/Double;

    iget-object v6, v1, La/Q1;->e:Ljava/lang/Double;

    invoke-static {v4, v6, v5}, La/L;->e(Ljava/lang/Double;Ljava/lang/Double;I)Ljava/lang/Double;

    move-result-object v17

    iget-object v4, v0, La/Q1;->f:Ljava/lang/Double;

    iget-object v6, v1, La/Q1;->f:Ljava/lang/Double;

    invoke-static {v4, v6, v5}, La/L;->e(Ljava/lang/Double;Ljava/lang/Double;I)Ljava/lang/Double;

    move-result-object v18

    iget-object v4, v0, La/Q1;->g:Ljava/lang/Double;

    iget-object v6, v1, La/Q1;->g:Ljava/lang/Double;

    invoke-static {v4, v6, v2}, La/L;->e(Ljava/lang/Double;Ljava/lang/Double;I)Ljava/lang/Double;

    move-result-object v19

    iget-object v2, v0, La/Q1;->h:Ljava/lang/Double;

    iget-object v4, v1, La/Q1;->h:Ljava/lang/Double;

    invoke-static {v2, v4, v5}, La/L;->e(Ljava/lang/Double;Ljava/lang/Double;I)Ljava/lang/Double;

    move-result-object v20

    iget-object v2, v0, La/Q1;->i:Ljava/lang/Double;

    iget-object v1, v1, La/Q1;->i:Ljava/lang/Double;

    invoke-static {v2, v1, v3}, La/L;->e(Ljava/lang/Double;Ljava/lang/Double;I)Ljava/lang/Double;

    move-result-object v21

    iget-boolean v13, v0, La/Q1;->a:Z

    const-string v16, "sum"

    const/16 v23, 0x0

    invoke-direct/range {v12 .. v24}, La/Q1;-><init>(ZJLjava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;ZLjava/lang/Double;)V

    return-object v12

    :cond_a
    :goto_5
    return-object v4
.end method

.method public static E(Ljava/lang/Object;)Z
    .locals 4

    if-eqz p0, :cond_1

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double p0, v0, v2

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static F([BI)I
    .locals 1

    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method public static G(Ljava/util/Map;Ljava/lang/Double;Ljava/util/HashMap;Ljava/util/HashMap;)Ljava/lang/Double;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const-string v3, "validation"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, La/L;->s(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_6

    :cond_0
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v3}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    const-string v5, "lookup"

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_1

    const-string v5, ""

    :goto_0
    move-object/from16 v6, p2

    goto :goto_1

    :cond_1
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :goto_1
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Ljava/lang/Number;

    const-string v7, "min"

    const-string v8, "max"

    const-wide/16 v9, 0x0

    if-eqz v6, :cond_3

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    cmpl-double v6, v11, v9

    if-lez v6, :cond_3

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    invoke-interface {v4, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2

    neg-double v11, v5

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    invoke-interface {v4, v7, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    invoke-interface {v4, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    invoke-interface {v4, v8, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v5

    const/4 v11, 0x0

    :goto_2
    const/4 v12, 0x2

    if-lt v11, v12, :cond_9

    invoke-static {v0}, La/L;->B(Ljava/util/Map;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v11, "key"

    invoke-interface {v0, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_3

    :cond_4
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    :goto_3
    invoke-virtual {v2, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v11

    const-wide v13, -0x10000000000001L

    invoke-static {v4, v7, v13, v14}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v13

    cmpl-double v7, v11, v13

    if-ltz v7, :cond_5

    const-wide v13, 0x7fefffffffffffffL    # Double.MAX_VALUE

    invoke-static {v4, v8, v13, v14}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v7

    cmpg-double v4, v11, v7

    if-gtz v4, :cond_5

    const/4 v4, 0x1

    goto :goto_4

    :cond_5
    const/4 v4, 0x0

    :goto_4
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    cmpl-double v7, v7, v9

    const-string v8, "dev"

    if-eqz v7, :cond_6

    if-eqz v0, :cond_6

    invoke-static {v3, v8, v9, v10}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v11

    cmpl-double v7, v11, v9

    if-eqz v7, :cond_6

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v11

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    sub-double/2addr v11, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    invoke-static {v3, v8, v9, v10}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v13

    cmpl-double v0, v11, v13

    if-lez v0, :cond_6

    const/4 v6, 0x0

    goto :goto_5

    :cond_6
    if-eqz v4, :cond_7

    invoke-static {v3, v8, v9, v10}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v6

    cmpl-double v0, v6, v9

    if-eqz v0, :cond_7

    invoke-virtual {v2, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    move v6, v4

    :goto_5
    if-eqz v6, :cond_8

    :goto_6
    return-object v1

    :cond_8
    const/4 v0, 0x0

    return-object v0

    :cond_9
    aget-object v12, v5, v11

    invoke-virtual {v4, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    instance-of v13, v13, Ljava/lang/Number;

    if-eqz v13, :cond_a

    invoke-static {v4, v12, v9, v10}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v13

    const-string v15, "scale"

    move-object/from16 p2, v7

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-static {v3, v15, v6, v7}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v6

    mul-double/2addr v6, v13

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-interface {v4, v12, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    :cond_a
    move-object/from16 p2, v7

    :goto_7
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v7, p2

    goto/16 :goto_2
.end method

.method public static H([I)Z
    .locals 10

    array-length v0, p0

    const/16 v1, 0x13

    const/4 v2, 0x0

    if-lt v0, v1, :cond_4

    aget v0, p0, v2

    const/4 v1, 0x3

    if-ne v0, v1, :cond_4

    const/16 v0, 0x10

    aget v1, p0, v0

    const/16 v3, 0x3880

    if-ne v1, v3, :cond_4

    const/16 v1, 0x11

    aget v1, p0, v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_4

    const/16 v1, 0xc

    aget v1, p0, v1

    if-nez v1, :cond_4

    const/16 v1, 0xa

    aget v1, p0, v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    aget v1, p0, v1

    const/16 v4, 0xe

    const/16 v5, 0xb

    const/16 v6, 0xd

    const/16 v7, 0x12

    if-nez v1, :cond_1

    aget v8, p0, v7

    const/16 v9, 0x203

    if-ne v8, v9, :cond_1

    aget v8, p0, v6

    const/16 v9, 0x6025

    if-ne v8, v9, :cond_1

    aget v8, p0, v5

    const/16 v9, 0x1724

    if-ne v8, v9, :cond_1

    aget v8, p0, v4

    const v9, 0xc36d

    if-eq v8, v9, :cond_3

    :cond_1
    if-eqz v1, :cond_2

    if-ne v1, v0, :cond_4

    :cond_2
    aget v0, p0, v7

    const/16 v1, 0x201

    if-ne v0, v1, :cond_4

    aget v0, p0, v6

    const/16 v1, 0x5388

    if-ne v0, v1, :cond_4

    aget v0, p0, v5

    const/16 v1, 0x1516

    if-ne v0, v1, :cond_4

    aget p0, p0, v4

    const v0, 0xc381

    if-eq p0, v0, :cond_3

    goto :goto_0

    :cond_3
    return v3

    :cond_4
    :goto_0
    return v2
.end method

.method public static a(DLjava/lang/Double;Ljava/lang/Double;)Z
    .locals 2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    cmpg-double p2, p0, v0

    if-ltz p2, :cond_1

    :cond_0
    if-eqz p3, :cond_2

    invoke-virtual {p3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p2

    cmpl-double p0, p0, p2

    if-gtz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static b(Ljava/util/Map;Ljava/util/HashMap;)Z
    .locals 2

    const-string v0, "enabled_lookup"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, La/L;->s(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, La/L;->c(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static c(Ljava/lang/Object;)Ljava/util/List;
    .locals 1

    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/util/List;

    return-object p0

    :cond_0
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method

.method public static d([B)I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    :goto_0
    array-length v2, p0

    add-int/lit8 v2, v2, -0x2

    if-lt v1, v2, :cond_0

    and-int/lit16 p0, v0, 0xff

    return p0

    :cond_0
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public static e(Ljava/lang/Double;Ljava/lang/Double;I)Ljava/lang/Double;
    .locals 2

    if-nez p2, :cond_0

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    return-object p1

    :cond_1
    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    const/4 v0, -0x1

    if-eq p2, v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    add-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static f([BJIJ)[B
    .locals 13

    array-length v2, p0

    const/16 v3, 0xe

    if-lt v2, v3, :cond_2

    const/4 v2, 0x0

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0xa5

    if-ne v3, v4, :cond_2

    array-length v3, p0

    const/4 v4, 0x1

    aget-byte v5, p0, v4

    and-int/lit16 v5, v5, 0xff

    const/4 v6, 0x2

    aget-byte v7, p0, v6

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v5, v7

    const/16 v7, 0xd

    add-int/2addr v5, v7

    if-ne v3, v5, :cond_2

    array-length v3, p0

    sub-int/2addr v3, v4

    aget-byte v3, p0, v3

    const/16 v5, 0x15

    if-ne v3, v5, :cond_2

    array-length v3, p0

    sub-int/2addr v3, v6

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    invoke-static {p0}, La/L;->d([B)I

    move-result v6

    if-ne v3, v6, :cond_2

    const/4 v3, 0x4

    aget-byte v6, p0, v3

    and-int/lit16 v6, v6, 0xff

    const/4 v8, 0x3

    aget-byte v9, p0, v8

    and-int/lit16 v9, v9, 0xff

    const/16 v10, 0x10

    if-ne v9, v10, :cond_1

    const/4 v9, 0x5

    aget-byte v11, p0, v9

    and-int/lit16 v11, v11, 0xff

    move/from16 v12, p3

    and-int/lit16 v12, v12, 0xff

    if-ne v11, v12, :cond_1

    invoke-static {p0}, La/L;->n([B)J

    move-result-wide v11

    cmp-long v11, v11, p1

    if-nez v11, :cond_1

    const/16 v11, 0x41

    if-eq v6, v11, :cond_0

    const/16 v11, 0x42

    if-eq v6, v11, :cond_0

    const/16 v11, 0x43

    if-eq v6, v11, :cond_0

    const/16 v11, 0x47

    if-eq v6, v11, :cond_0

    const/16 v11, 0x48

    if-eq v6, v11, :cond_0

    goto :goto_0

    :cond_0
    const/16 v11, 0x17

    new-array v11, v11, [B

    const/16 v12, -0x5b

    aput-byte v12, v11, v2

    const/16 v2, 0xa

    aput-byte v2, v11, v4

    aput-byte v10, v11, v8

    add-int/lit8 v6, v6, -0x30

    int-to-byte v2, v6

    aput-byte v2, v11, v3

    aget-byte v2, p0, v9

    add-int/2addr v2, v4

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v11, v9

    const/4 v2, 0x6

    aget-byte p0, p0, v2

    aput-byte p0, v11, v2

    const/4 p0, 0x7

    invoke-static {p0, p1, p2, v11}, La/L;->o(IJ[B)V

    const/16 p0, 0xc

    aput-byte v4, v11, p0

    move-wide/from16 v0, p4

    invoke-static {v7, v0, v1, v11}, La/L;->o(IJ[B)V

    invoke-static {v11}, La/L;->d([B)I

    move-result p0

    int-to-byte p0, p0

    aput-byte p0, v11, v5

    const/16 p0, 0x16

    aput-byte v5, v11, p0

    return-object v11

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0

    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid V5 frame"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static g([BII)I
    .locals 4

    const v0, 0xffff

    move v1, p1

    :goto_0
    add-int v2, p1, p2

    if-lt v1, v2, :cond_0

    return v0

    :cond_0
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    xor-int/2addr v0, v2

    const/4 v2, 0x0

    :goto_1
    const/16 v3, 0x8

    if-lt v2, v3, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    and-int/lit8 v3, v0, 0x1

    ushr-int/lit8 v0, v0, 0x1

    if-eqz v3, :cond_2

    const v3, 0xa001

    xor-int/2addr v0, v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method public static h(Ljava/lang/String;)La/s1;
    .locals 74

    move-object/from16 v0, p0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, 0x8ca0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v2, 0x65

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    const/16 v2, 0x64

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v33

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v32

    const/16 v4, 0x2b2

    const/16 v5, 0x271

    const/16 v15, 0x1f4

    const/16 v16, 0x2da

    const/4 v6, 0x1

    const/16 v38, 0xc2

    const/16 v39, 0x96

    const/16 v17, 0xb8

    const/16 v18, 0xbe

    const/16 v19, 0xb2

    const/16 v20, 0xa9

    const/16 v21, 0xbd

    const/16 v23, 0xbc

    const/16 v40, 0xbb

    const/16 v41, 0xba

    const/16 v25, 0x3b

    const/16 v42, 0x2d9

    const-string v7, "gridConnected"

    const/16 v43, 0x2d8

    const-string v8, "gridVoltage"

    const/16 v44, 0x2d7

    const-string v9, "soc"

    const/16 v45, 0x2a3

    const-string v10, "battery"

    const/16 v46, 0x2a2

    const-string v11, "load"

    const/16 v47, 0x2a0

    const-string v14, "grid"

    const-string v3, "pv"

    const/16 v49, 0x2a1

    const-string v12, "stateCode"

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "p3-1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, La/s1;

    const-string v13, "3 \u0444\u0430\u0437\u0438 \u00b7 HV"

    invoke-direct {v0, v1, v13, v6}, La/s1;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v1, v0, La/s1;->d:Ljava/util/HashMap;

    check-cast v1, Ljava/util/LinkedHashMap;

    new-instance v25, La/p1;

    filled-new-array {v15}, [I

    move-result-object v26

    new-array v6, v2, [La/p1;

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v27, 0x0

    const-wide/high16 v28, 0x3ff0000000000000L    # 1.0

    const/16 v30, -0x1

    const/16 v31, 0x0

    move-object/from16 v37, v6

    invoke-direct/range {v25 .. v37}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v6, v25

    invoke-interface {v1, v12, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v34, La/p1;

    new-array v6, v2, [I

    const v12, 0x27100

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v50, La/p1;

    filled-new-array/range {v47 .. v47}, [I

    move-result-object v51

    new-array v13, v2, [La/p1;

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v52, 0x0

    const-wide/high16 v53, 0x4024000000000000L    # 10.0

    const/16 v55, -0x1

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    move-object/from16 v62, v13

    invoke-direct/range {v50 .. v62}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    new-instance v51, La/p1;

    filled-new-array/range {v49 .. v49}, [I

    move-result-object v52

    new-array v13, v2, [La/p1;

    const/16 v61, 0x0

    const/16 v62, 0x0

    const/16 v53, 0x0

    const-wide/high16 v54, 0x4024000000000000L    # 10.0

    const/16 v56, -0x1

    const/16 v57, 0x0

    move-object/from16 v63, v13

    invoke-direct/range {v51 .. v63}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    new-instance v52, La/p1;

    filled-new-array/range {v46 .. v46}, [I

    move-result-object v53

    new-array v13, v2, [La/p1;

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v54, 0x0

    const-wide/high16 v55, 0x4024000000000000L    # 10.0

    const/16 v57, -0x1

    const/16 v58, 0x0

    move-object/from16 v64, v13

    invoke-direct/range {v52 .. v64}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    new-instance v53, La/p1;

    filled-new-array/range {v45 .. v45}, [I

    move-result-object v54

    new-array v13, v2, [La/p1;

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v55, 0x0

    const-wide/high16 v56, 0x4024000000000000L    # 10.0

    const/16 v58, -0x1

    const/16 v59, 0x0

    move-object/from16 v65, v13

    invoke-direct/range {v53 .. v65}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    new-instance v54, La/p1;

    filled-new-array/range {v44 .. v44}, [I

    move-result-object v55

    new-array v13, v2, [La/p1;

    const/16 v64, 0x0

    const/16 v65, 0x0

    const/16 v56, 0x0

    const-wide/high16 v57, 0x4024000000000000L    # 10.0

    const/16 v59, -0x1

    const/16 v60, 0x5

    move-object/from16 v66, v13

    invoke-direct/range {v54 .. v66}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    new-instance v55, La/p1;

    filled-new-array/range {v43 .. v43}, [I

    move-result-object v56

    new-array v13, v2, [La/p1;

    const/16 v65, 0x0

    const/16 v66, 0x0

    const/16 v57, 0x0

    const-wide/high16 v58, 0x4024000000000000L    # 10.0

    const/16 v60, -0x1

    const/16 v61, 0x6

    move-object/from16 v67, v13

    invoke-direct/range {v55 .. v67}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    new-instance v56, La/p1;

    filled-new-array/range {v42 .. v42}, [I

    move-result-object v57

    new-array v13, v2, [La/p1;

    const/16 v66, 0x0

    const/16 v67, 0x0

    const/16 v58, 0x0

    const-wide/high16 v59, 0x4024000000000000L    # 10.0

    const/16 v61, -0x1

    const/16 v62, 0x7

    move-object/from16 v68, v13

    invoke-direct/range {v56 .. v68}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    new-instance v35, La/p1;

    filled-new-array/range {v16 .. v16}, [I

    move-result-object v36

    new-array v13, v2, [La/p1;

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v37, 0x0

    const-wide/high16 v38, 0x4024000000000000L    # 10.0

    const/16 v40, -0x1

    const/16 v41, 0x8

    const/16 v42, 0x0

    const/16 v43, 0x0

    move-object/from16 v47, v13

    invoke-direct/range {v35 .. v47}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v57, v35

    filled-new-array/range {v50 .. v57}, [La/p1;

    move-result-object v46

    const/16 v45, 0x1

    const/16 v36, 0x0

    const-wide/high16 v37, 0x4024000000000000L    # 10.0

    const/16 v39, -0x1

    const/16 v40, 0x1

    const/16 v41, 0x0

    move-object/from16 v35, v6

    move-object/from16 v44, v12

    move-object/from16 v43, v32

    invoke-direct/range {v34 .. v46}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v6, v34

    invoke-interface {v1, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v33, La/p1;

    filled-new-array {v5, v4}, [I

    move-result-object v34

    new-array v3, v2, [La/p1;

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v35, 0x1

    const-wide/high16 v36, 0x3ff0000000000000L    # 1.0

    const/16 v38, -0x1

    const/16 v39, 0x0

    const/16 v40, 0x0

    move-object/from16 v45, v3

    invoke-direct/range {v33 .. v45}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v3, v33

    invoke-interface {v1, v14, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v33, La/p1;

    const/16 v3, 0x2bb

    const/16 v4, 0x283

    filled-new-array {v4, v3}, [I

    move-result-object v34

    new-array v3, v2, [La/p1;

    move-object/from16 v45, v3

    invoke-direct/range {v33 .. v45}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v3, v33

    invoke-interface {v1, v11, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v33, La/p1;

    const/16 v3, 0x24e

    filled-new-array {v3}, [I

    move-result-object v34

    new-array v3, v2, [La/p1;

    const-wide/high16 v36, 0x4024000000000000L    # 10.0

    move-object/from16 v45, v3

    invoke-direct/range {v33 .. v45}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v3, v33

    invoke-interface {v1, v10, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v14, La/p1;

    const/16 v3, 0x24c

    filled-new-array {v3}, [I

    move-result-object v15

    new-array v3, v2, [La/p1;

    const/16 v19, -0x1

    const/16 v20, 0x0

    const/16 v25, 0x0

    const/16 v16, 0x0

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    move-object/from16 v23, v32

    move-object/from16 v26, v3

    move-object/from16 v21, v32

    invoke-direct/range {v14 .. v26}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    invoke-interface {v1, v9, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v15, La/p1;

    const/16 v3, 0x256

    filled-new-array {v3}, [I

    move-result-object v16

    new-array v3, v2, [La/p1;

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v17, 0x0

    const-wide v18, 0x3fb999999999999aL    # 0.1

    const/16 v20, -0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v27, v3

    invoke-direct/range {v15 .. v27}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    invoke-interface {v1, v8, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v16, La/p1;

    const/16 v3, 0x228

    filled-new-array {v3}, [I

    move-result-object v17

    new-array v2, v2, [La/p1;

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v18, 0x0

    const-wide/high16 v19, 0x3ff0000000000000L    # 1.0

    const/16 v21, 0x2

    const/16 v22, 0x0

    move-object/from16 v28, v2

    invoke-direct/range {v16 .. v28}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v2, v16

    invoke-interface {v1, v7, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :sswitch_1
    const-string v1, "p3-0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, La/s1;

    const-string v1, "p3-0"

    const-string v13, "3 \u0444\u0430\u0437\u0438 \u00b7 LV"

    invoke-direct {v0, v1, v13, v6}, La/s1;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v1, v0, La/s1;->d:Ljava/util/HashMap;

    check-cast v1, Ljava/util/LinkedHashMap;

    new-instance v25, La/p1;

    filled-new-array {v15}, [I

    move-result-object v26

    new-array v6, v2, [La/p1;

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v27, 0x0

    const-wide/high16 v28, 0x3ff0000000000000L    # 1.0

    const/16 v30, -0x1

    const/16 v31, 0x0

    move-object/from16 v37, v6

    invoke-direct/range {v25 .. v37}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v6, v25

    invoke-interface {v1, v12, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v34, La/p1;

    new-array v6, v2, [I

    const v12, 0x9c40

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v50, La/p1;

    filled-new-array/range {v47 .. v47}, [I

    move-result-object v51

    new-array v13, v2, [La/p1;

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v52, 0x0

    const-wide/high16 v53, 0x3ff0000000000000L    # 1.0

    const/16 v55, -0x1

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    move-object/from16 v62, v13

    invoke-direct/range {v50 .. v62}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    new-instance v51, La/p1;

    filled-new-array/range {v49 .. v49}, [I

    move-result-object v52

    new-array v13, v2, [La/p1;

    const/16 v61, 0x0

    const/16 v62, 0x0

    const/16 v53, 0x0

    const-wide/high16 v54, 0x3ff0000000000000L    # 1.0

    const/16 v56, -0x1

    const/16 v57, 0x0

    move-object/from16 v63, v13

    invoke-direct/range {v51 .. v63}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    new-instance v52, La/p1;

    filled-new-array/range {v46 .. v46}, [I

    move-result-object v53

    new-array v13, v2, [La/p1;

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v54, 0x0

    const-wide/high16 v55, 0x3ff0000000000000L    # 1.0

    const/16 v57, -0x1

    const/16 v58, 0x0

    move-object/from16 v64, v13

    invoke-direct/range {v52 .. v64}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    new-instance v53, La/p1;

    filled-new-array/range {v45 .. v45}, [I

    move-result-object v54

    new-array v13, v2, [La/p1;

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v55, 0x0

    const-wide/high16 v56, 0x3ff0000000000000L    # 1.0

    const/16 v58, -0x1

    const/16 v59, 0x0

    move-object/from16 v65, v13

    invoke-direct/range {v53 .. v65}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    new-instance v54, La/p1;

    filled-new-array/range {v44 .. v44}, [I

    move-result-object v55

    new-array v13, v2, [La/p1;

    const/16 v64, 0x0

    const/16 v65, 0x0

    const/16 v56, 0x0

    const-wide/high16 v57, 0x3ff0000000000000L    # 1.0

    const/16 v59, -0x1

    const/16 v60, 0x5

    move-object/from16 v66, v13

    invoke-direct/range {v54 .. v66}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    new-instance v55, La/p1;

    filled-new-array/range {v43 .. v43}, [I

    move-result-object v56

    new-array v13, v2, [La/p1;

    const/16 v65, 0x0

    const/16 v66, 0x0

    const/16 v57, 0x0

    const-wide/high16 v58, 0x3ff0000000000000L    # 1.0

    const/16 v60, -0x1

    const/16 v61, 0x6

    move-object/from16 v67, v13

    invoke-direct/range {v55 .. v67}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    new-instance v56, La/p1;

    filled-new-array/range {v42 .. v42}, [I

    move-result-object v57

    new-array v13, v2, [La/p1;

    const/16 v66, 0x0

    const/16 v67, 0x0

    const/16 v58, 0x0

    const-wide/high16 v59, 0x3ff0000000000000L    # 1.0

    const/16 v61, -0x1

    const/16 v62, 0x7

    move-object/from16 v68, v13

    invoke-direct/range {v56 .. v68}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    new-instance v35, La/p1;

    filled-new-array/range {v16 .. v16}, [I

    move-result-object v36

    new-array v13, v2, [La/p1;

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v37, 0x0

    const-wide/high16 v38, 0x3ff0000000000000L    # 1.0

    const/16 v40, -0x1

    const/16 v41, 0x8

    const/16 v42, 0x0

    const/16 v43, 0x0

    move-object/from16 v47, v13

    invoke-direct/range {v35 .. v47}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v57, v35

    filled-new-array/range {v50 .. v57}, [La/p1;

    move-result-object v46

    const/16 v45, 0x1

    const/16 v36, 0x0

    const-wide/high16 v37, 0x3ff0000000000000L    # 1.0

    const/16 v39, -0x1

    const/16 v40, 0x1

    const/16 v41, 0x0

    move-object/from16 v35, v6

    move-object/from16 v44, v12

    move-object/from16 v43, v32

    invoke-direct/range {v34 .. v46}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v6, v34

    invoke-interface {v1, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v33, La/p1;

    filled-new-array {v5, v4}, [I

    move-result-object v34

    new-array v3, v2, [La/p1;

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v35, 0x1

    const-wide/high16 v36, 0x3ff0000000000000L    # 1.0

    const/16 v38, -0x1

    const/16 v39, 0x0

    const/16 v40, 0x0

    move-object/from16 v45, v3

    invoke-direct/range {v33 .. v45}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v3, v33

    invoke-interface {v1, v14, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v33, La/p1;

    const/16 v3, 0x2bb

    const/16 v4, 0x283

    filled-new-array {v4, v3}, [I

    move-result-object v34

    new-array v3, v2, [La/p1;

    move-object/from16 v45, v3

    invoke-direct/range {v33 .. v45}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v3, v33

    invoke-interface {v1, v11, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v33, La/p1;

    const/16 v3, 0x24e

    filled-new-array {v3}, [I

    move-result-object v34

    new-array v3, v2, [La/p1;

    move-object/from16 v45, v3

    invoke-direct/range {v33 .. v45}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v3, v33

    invoke-interface {v1, v10, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v14, La/p1;

    const/16 v3, 0x24c

    filled-new-array {v3}, [I

    move-result-object v15

    new-array v3, v2, [La/p1;

    const/16 v19, -0x1

    const/16 v20, 0x0

    const/16 v25, 0x0

    const/16 v16, 0x0

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    move-object/from16 v23, v32

    move-object/from16 v26, v3

    move-object/from16 v21, v32

    invoke-direct/range {v14 .. v26}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    invoke-interface {v1, v9, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v15, La/p1;

    const/16 v3, 0x256

    filled-new-array {v3}, [I

    move-result-object v16

    new-array v3, v2, [La/p1;

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v17, 0x0

    const-wide v18, 0x3fb999999999999aL    # 0.1

    const/16 v20, -0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v27, v3

    invoke-direct/range {v15 .. v27}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    invoke-interface {v1, v8, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v16, La/p1;

    const/16 v3, 0x228

    filled-new-array {v3}, [I

    move-result-object v17

    new-array v2, v2, [La/p1;

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v18, 0x0

    const-wide/high16 v19, 0x3ff0000000000000L    # 1.0

    const/16 v21, 0x2

    const/16 v22, 0x0

    move-object/from16 v28, v2

    invoke-direct/range {v16 .. v28}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v2, v16

    invoke-interface {v1, v7, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :sswitch_2
    const-string v1, "p1-2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, La/s1;

    const-string v1, "p1-2"

    const-string v4, "1 \u0444\u0430\u0437\u0430 \u00b7 \u0432\u0430\u0440\u0456\u0430\u043d\u0442 2"

    invoke-direct {v0, v1, v4, v2}, La/s1;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v1, v0, La/s1;->d:Ljava/util/HashMap;

    check-cast v1, Ljava/util/LinkedHashMap;

    move/from16 v4, v25

    new-instance v25, La/p1;

    filled-new-array {v4}, [I

    move-result-object v26

    new-array v4, v2, [La/p1;

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v27, 0x0

    const-wide/high16 v28, 0x3ff0000000000000L    # 1.0

    const/16 v30, -0x1

    const/16 v31, 0x0

    move-object/from16 v37, v4

    invoke-direct/range {v25 .. v37}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v4, v25

    invoke-interface {v1, v12, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v4, v3

    new-instance v3, La/p1;

    move-object v5, v4

    new-array v4, v2, [I

    new-instance v42, La/p1;

    filled-new-array/range {v41 .. v41}, [I

    move-result-object v43

    new-array v6, v2, [La/p1;

    const/16 v51, 0x0

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v44, 0x0

    const-wide/high16 v45, 0x3ff0000000000000L    # 1.0

    const/16 v47, -0x1

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    move-object/from16 v54, v6

    invoke-direct/range {v42 .. v54}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v6, v42

    new-instance v41, La/p1;

    filled-new-array/range {v40 .. v40}, [I

    move-result-object v42

    new-array v12, v2, [La/p1;

    const/16 v52, 0x0

    const/16 v43, 0x0

    const-wide/high16 v44, 0x3ff0000000000000L    # 1.0

    const/16 v46, -0x1

    const/16 v47, 0x0

    const/16 v48, 0x0

    move-object/from16 v53, v12

    invoke-direct/range {v41 .. v53}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v12, v41

    new-instance v40, La/p1;

    filled-new-array/range {v23 .. v23}, [I

    move-result-object v41

    new-array v15, v2, [La/p1;

    const/16 v51, 0x0

    const/16 v42, 0x0

    const-wide/high16 v43, 0x3ff0000000000000L    # 1.0

    const/16 v45, -0x1

    const/16 v46, 0x0

    const/16 v47, 0x0

    move-object/from16 v52, v15

    invoke-direct/range {v40 .. v52}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v15, v40

    new-instance v40, La/p1;

    filled-new-array/range {v21 .. v21}, [I

    move-result-object v41

    move-object/from16 p0, v0

    new-array v0, v2, [La/p1;

    move-object/from16 v52, v0

    invoke-direct/range {v40 .. v52}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v0, v40

    filled-new-array {v6, v12, v15, v0}, [La/p1;

    move-result-object v15

    move-object v0, v11

    const/4 v11, 0x0

    move-object v6, v14

    const/4 v14, 0x1

    move-object v12, v5

    const/4 v5, 0x0

    move-object/from16 v21, v6

    move-object/from16 v16, v7

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    move-object/from16 v23, v8

    const/4 v8, -0x1

    move-object/from16 v25, v9

    const/4 v9, 0x1

    move-object/from16 v26, v10

    const/4 v10, 0x0

    move-object/from16 v72, v0

    move-object v2, v12

    move-object/from16 v0, v16

    move-object/from16 v73, v21

    move-object/from16 v69, v23

    move-object/from16 v70, v25

    move-object/from16 v71, v26

    move-object/from16 v12, v32

    invoke-direct/range {v3 .. v15}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, La/p1;

    filled-new-array/range {v20 .. v20}, [I

    move-result-object v5

    const/4 v2, 0x0

    new-array v3, v2, [La/p1;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v6, 0x1

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object/from16 v16, v3

    invoke-direct/range {v4 .. v16}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v3, v73

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v43, La/p1;

    filled-new-array/range {v19 .. v19}, [I

    move-result-object v44

    const/4 v2, 0x0

    new-array v3, v2, [La/p1;

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v45, 0x1

    const-wide/high16 v46, 0x4024000000000000L    # 10.0

    const/16 v48, -0x1

    const/16 v49, 0x0

    const/16 v51, 0x0

    move-object/from16 v55, v3

    invoke-direct/range {v43 .. v55}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v2, v43

    move-object/from16 v5, v72

    invoke-interface {v1, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v43, La/p1;

    filled-new-array/range {v18 .. v18}, [I

    move-result-object v44

    const/4 v2, 0x0

    new-array v3, v2, [La/p1;

    const-wide/high16 v46, 0x3ff0000000000000L    # 1.0

    move-object/from16 v55, v3

    invoke-direct/range {v43 .. v55}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v2, v43

    move-object/from16 v6, v71

    invoke-interface {v1, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v14, La/p1;

    filled-new-array/range {v17 .. v17}, [I

    move-result-object v15

    const/4 v2, 0x0

    new-array v3, v2, [La/p1;

    const/16 v19, -0x1

    const/16 v20, 0x0

    const/16 v25, 0x0

    const/16 v16, 0x0

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    move-object/from16 v23, v32

    move-object/from16 v26, v3

    move-object/from16 v21, v32

    invoke-direct/range {v14 .. v26}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v7, v70

    invoke-interface {v1, v7, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v15, La/p1;

    filled-new-array/range {v39 .. v39}, [I

    move-result-object v16

    new-array v3, v2, [La/p1;

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v17, 0x0

    const-wide v18, 0x3fb999999999999aL    # 0.1

    const/16 v20, -0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v27, v3

    invoke-direct/range {v15 .. v27}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v8, v69

    invoke-interface {v1, v8, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v16, La/p1;

    filled-new-array/range {v38 .. v38}, [I

    move-result-object v17

    const/4 v2, 0x0

    new-array v2, v2, [La/p1;

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v18, 0x0

    const-wide/high16 v19, 0x3ff0000000000000L    # 1.0

    const/16 v21, -0x1

    const/16 v22, 0x0

    move-object/from16 v28, v2

    invoke-direct/range {v16 .. v28}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v2, v16

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0

    :sswitch_3
    move-object v2, v3

    move-object v1, v7

    move-object v7, v9

    move-object v6, v10

    move-object v5, v11

    move-object v3, v14

    move/from16 v4, v25

    const-string v9, "p1-1"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, La/s1;

    const-string v9, "p1-1"

    const-string v10, "1 \u0444\u0430\u0437\u0430 \u00b7 Mod 1"

    const/4 v11, 0x0

    invoke-direct {v0, v9, v10, v11}, La/s1;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v9, v0, La/s1;->d:Ljava/util/HashMap;

    check-cast v9, Ljava/util/LinkedHashMap;

    new-instance v25, La/p1;

    filled-new-array {v4}, [I

    move-result-object v26

    new-array v4, v11, [La/p1;

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v27, 0x0

    const-wide/high16 v28, 0x3ff0000000000000L    # 1.0

    const/16 v30, -0x1

    const/16 v31, 0x0

    move-object/from16 v37, v4

    invoke-direct/range {v25 .. v37}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v4, v25

    invoke-interface {v9, v12, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v73, v3

    new-instance v3, La/p1;

    new-array v4, v11, [I

    new-instance v43, La/p1;

    filled-new-array/range {v41 .. v41}, [I

    move-result-object v44

    new-array v10, v11, [La/p1;

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v45, 0x0

    const-wide/high16 v46, 0x3ff0000000000000L    # 1.0

    const/16 v48, -0x1

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    move-object/from16 v55, v10

    invoke-direct/range {v43 .. v55}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v10, v43

    new-instance v43, La/p1;

    filled-new-array/range {v40 .. v40}, [I

    move-result-object v44

    const/4 v11, 0x0

    new-array v12, v11, [La/p1;

    move-object/from16 v55, v12

    invoke-direct/range {v43 .. v55}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v11, v43

    new-instance v43, La/p1;

    filled-new-array/range {v23 .. v23}, [I

    move-result-object v44

    const/4 v12, 0x0

    new-array v14, v12, [La/p1;

    move-object/from16 v55, v14

    invoke-direct/range {v43 .. v55}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v12, v43

    new-instance v43, La/p1;

    filled-new-array/range {v21 .. v21}, [I

    move-result-object v44

    const/4 v14, 0x0

    new-array v15, v14, [La/p1;

    move-object/from16 v55, v15

    invoke-direct/range {v43 .. v55}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v14, v43

    filled-new-array {v10, v11, v12, v14}, [La/p1;

    move-result-object v15

    const/4 v11, 0x0

    const/4 v14, 0x1

    move-object/from16 v72, v5

    const/4 v5, 0x0

    move-object/from16 v71, v6

    move-object/from16 v70, v7

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    move-object/from16 v69, v8

    const/4 v8, -0x1

    move-object v10, v9

    const/4 v9, 0x1

    move-object v12, v10

    const/4 v10, 0x0

    move-object/from16 p0, v0

    move-object/from16 v43, v1

    move-object v1, v12

    move-object/from16 v12, v32

    move-object/from16 v0, v73

    invoke-direct/range {v3 .. v15}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, La/p1;

    filled-new-array/range {v20 .. v20}, [I

    move-result-object v5

    const/4 v2, 0x0

    new-array v3, v2, [La/p1;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v6, 0x1

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object/from16 v16, v3

    invoke-direct/range {v4 .. v16}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    invoke-interface {v1, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v44, La/p1;

    filled-new-array/range {v19 .. v19}, [I

    move-result-object v45

    const/4 v2, 0x0

    new-array v0, v2, [La/p1;

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v46, 0x1

    const-wide/high16 v47, 0x4024000000000000L    # 10.0

    const/16 v49, -0x1

    const/16 v50, 0x0

    move-object/from16 v56, v0

    invoke-direct/range {v44 .. v56}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v0, v44

    move-object/from16 v3, v72

    invoke-interface {v1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, La/p1;

    filled-new-array/range {v18 .. v18}, [I

    move-result-object v5

    const/4 v2, 0x0

    new-array v0, v2, [La/p1;

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    move-object/from16 v16, v0

    invoke-direct/range {v4 .. v16}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v5, v71

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v14, La/p1;

    filled-new-array/range {v17 .. v17}, [I

    move-result-object v15

    const/4 v2, 0x0

    new-array v0, v2, [La/p1;

    const/16 v19, -0x1

    const/16 v20, 0x0

    const/16 v25, 0x0

    const/16 v16, 0x0

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    move-object/from16 v23, v32

    move-object/from16 v26, v0

    move-object/from16 v21, v32

    invoke-direct/range {v14 .. v26}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v6, v70

    invoke-interface {v1, v6, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v15, La/p1;

    filled-new-array/range {v39 .. v39}, [I

    move-result-object v16

    new-array v0, v2, [La/p1;

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v17, 0x0

    const-wide v18, 0x3fb999999999999aL    # 0.1

    const/16 v20, -0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v27, v0

    invoke-direct/range {v15 .. v27}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v7, v69

    invoke-interface {v1, v7, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v16, La/p1;

    filled-new-array/range {v38 .. v38}, [I

    move-result-object v17

    const/4 v2, 0x0

    new-array v0, v2, [La/p1;

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v18, 0x0

    const-wide/high16 v19, 0x3ff0000000000000L    # 1.0

    const/16 v21, -0x1

    const/16 v22, 0x0

    move-object/from16 v28, v0

    invoke-direct/range {v16 .. v28}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v0, v16

    move-object/from16 v8, v43

    invoke-interface {v1, v8, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0

    :sswitch_4
    move-object v1, v8

    move-object v8, v7

    move-object v7, v1

    move-object v1, v0

    move-object v2, v3

    move-object v6, v9

    move-object v5, v10

    move-object v3, v11

    move-object v0, v14

    move/from16 v4, v25

    const-string v9, "p1-0"

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, La/s1;

    const-string v9, "p1-0"

    const-string v10, "1 \u0444\u0430\u0437\u0430 \u00b7 \u0432\u0430\u0440\u0456\u0430\u043d\u0442 0"

    const/4 v11, 0x0

    invoke-direct {v1, v9, v10, v11}, La/s1;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v9, v1, La/s1;->d:Ljava/util/HashMap;

    check-cast v9, Ljava/util/LinkedHashMap;

    new-instance v25, La/p1;

    filled-new-array {v4}, [I

    move-result-object v26

    new-array v4, v11, [La/p1;

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v27, 0x0

    const-wide/high16 v28, 0x3ff0000000000000L    # 1.0

    const/16 v30, -0x1

    const/16 v31, 0x0

    move-object/from16 v37, v4

    invoke-direct/range {v25 .. v37}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v4, v25

    invoke-interface {v9, v12, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v72, v3

    new-instance v3, La/p1;

    new-array v4, v11, [I

    new-instance v43, La/p1;

    filled-new-array/range {v41 .. v41}, [I

    move-result-object v44

    new-array v10, v11, [La/p1;

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v45, 0x0

    const-wide/high16 v46, 0x3ff0000000000000L    # 1.0

    const/16 v48, -0x1

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    move-object/from16 v55, v10

    invoke-direct/range {v43 .. v55}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v10, v43

    new-instance v43, La/p1;

    filled-new-array/range {v40 .. v40}, [I

    move-result-object v44

    const/4 v11, 0x0

    new-array v12, v11, [La/p1;

    move-object/from16 v55, v12

    invoke-direct/range {v43 .. v55}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v11, v43

    new-instance v43, La/p1;

    filled-new-array/range {v23 .. v23}, [I

    move-result-object v44

    const/4 v12, 0x0

    new-array v14, v12, [La/p1;

    move-object/from16 v55, v14

    invoke-direct/range {v43 .. v55}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v12, v43

    new-instance v43, La/p1;

    filled-new-array/range {v21 .. v21}, [I

    move-result-object v44

    const/4 v14, 0x0

    new-array v15, v14, [La/p1;

    move-object/from16 v55, v15

    invoke-direct/range {v43 .. v55}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v14, v43

    filled-new-array {v10, v11, v12, v14}, [La/p1;

    move-result-object v15

    const/4 v11, 0x0

    const/4 v14, 0x1

    move-object/from16 v71, v5

    const/4 v5, 0x0

    move-object/from16 v70, v6

    move-object/from16 v69, v7

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    move-object/from16 v16, v8

    const/4 v8, -0x1

    move-object v10, v9

    const/4 v9, 0x1

    move-object v12, v10

    const/4 v10, 0x0

    move-object/from16 p0, v1

    move-object v1, v12

    move-object/from16 v43, v16

    move-object/from16 v12, v32

    move-object/from16 v26, v71

    invoke-direct/range {v3 .. v15}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, La/p1;

    filled-new-array/range {v20 .. v20}, [I

    move-result-object v5

    const/4 v2, 0x0

    new-array v3, v2, [La/p1;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v6, 0x1

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object/from16 v16, v3

    invoke-direct/range {v4 .. v16}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    invoke-interface {v1, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v44, La/p1;

    filled-new-array/range {v19 .. v19}, [I

    move-result-object v45

    const/4 v2, 0x0

    new-array v0, v2, [La/p1;

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v46, 0x1

    const-wide/high16 v47, 0x3ff0000000000000L    # 1.0

    const/16 v49, -0x1

    const/16 v50, 0x0

    move-object/from16 v56, v0

    invoke-direct/range {v44 .. v56}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v2, v44

    move-object/from16 v0, v72

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, La/p1;

    filled-new-array/range {v18 .. v18}, [I

    move-result-object v4

    const/4 v2, 0x0

    new-array v15, v2, [La/p1;

    const/4 v14, 0x0

    const/4 v5, 0x1

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    const/4 v8, -0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v3 .. v15}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v5, v26

    invoke-interface {v1, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v14, La/p1;

    filled-new-array/range {v17 .. v17}, [I

    move-result-object v15

    const/4 v2, 0x0

    new-array v0, v2, [La/p1;

    const/16 v19, -0x1

    const/16 v20, 0x0

    const/16 v25, 0x0

    const/16 v16, 0x0

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    move-object/from16 v23, v32

    move-object/from16 v26, v0

    move-object/from16 v21, v32

    invoke-direct/range {v14 .. v26}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v6, v70

    invoke-interface {v1, v6, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v15, La/p1;

    filled-new-array/range {v39 .. v39}, [I

    move-result-object v16

    new-array v0, v2, [La/p1;

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v17, 0x0

    const-wide v18, 0x3fb999999999999aL    # 0.1

    const/16 v20, -0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v27, v0

    invoke-direct/range {v15 .. v27}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v7, v69

    invoke-interface {v1, v7, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v16, La/p1;

    filled-new-array/range {v38 .. v38}, [I

    move-result-object v17

    const/4 v2, 0x0

    new-array v0, v2, [La/p1;

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v18, 0x0

    const-wide/high16 v19, 0x3ff0000000000000L    # 1.0

    const/16 v21, -0x1

    const/16 v22, 0x0

    move-object/from16 v28, v0

    invoke-direct/range {v16 .. v28}, La/p1;-><init>([IZDIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z[La/p1;)V

    move-object/from16 v2, v16

    move-object/from16 v0, v43

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0

    :cond_0
    :goto_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u041d\u0435\u0432\u0456\u0434\u043e\u043c\u0438\u0439 \u043f\u0440\u043e\u0444\u0456\u043b\u044c"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :sswitch_data_0
    .sparse-switch
        0x33a724 -> :sswitch_4
        0x33a725 -> :sswitch_3
        0x33a726 -> :sswitch_2
        0x33aea6 -> :sswitch_1
        0x33aea7 -> :sswitch_0
    .end sparse-switch
.end method

.method public static i(Ljava/util/Map;Ljava/util/HashMap;IILjava/util/HashMap;Ljava/util/HashMap;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    const/4 v6, 0x0

    int-to-double v7, v6

    const-string v9, "rule"

    invoke-static {v0, v9, v7, v8}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v9

    double-to-int v9, v9

    invoke-static {v0}, La/L;->B(Ljava/util/Map;)Ljava/util/ArrayList;

    move-result-object v10

    invoke-static {v0, v2, v3}, La/L;->j(Ljava/util/Map;II)Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-static {v0, v4}, La/L;->b(Ljava/util/Map;Ljava/util/HashMap;)Z

    move-result v11

    if-eqz v11, :cond_0

    if-eqz v9, :cond_0

    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_1

    :cond_0
    :goto_0
    const/16 v16, 0x0

    goto/16 :goto_1e

    :cond_1
    const-string v11, "sensors"

    invoke-interface {v0, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v13

    move v14, v6

    :cond_2
    if-lt v14, v13, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v10, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v14, v14, 0x1

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v15}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_2

    goto :goto_0

    :cond_4
    :goto_1
    const/4 v13, 0x4

    const/4 v14, 0x1

    const/4 v15, 0x2

    const/16 v16, 0x0

    if-lt v9, v14, :cond_2c

    if-gt v9, v13, :cond_2c

    invoke-interface {v0, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    const-wide/16 v18, 0x0

    if-eqz v7, :cond_18

    invoke-interface {v0, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, La/L;->c(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-wide/from16 v10, v18

    const/16 v17, 0x0

    :cond_5
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_7

    if-eqz v17, :cond_6

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    goto/16 :goto_8

    :cond_6
    move-object/from16 v1, v16

    goto/16 :goto_8

    :cond_7
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, La/L;->s(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v8

    invoke-static {v8, v2, v3}, La/L;->j(Ljava/util/Map;II)Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-static {v8}, La/L;->B(Ljava/util/Map;)Ljava/util/ArrayList;

    move-result-object v13

    invoke-virtual {v13}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_8

    goto :goto_2

    :cond_8
    const-string v13, "enabled_lookup"

    invoke-interface {v8, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-static {v13}, La/L;->s(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_9
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-nez v15, :cond_17

    invoke-static {v8, v4}, La/L;->b(Ljava/util/Map;Ljava/util/HashMap;)Z

    move-result v13

    if-nez v13, :cond_a

    goto :goto_2

    :cond_a
    const-string v13, "signed"

    invoke-interface {v8, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    invoke-static {v8, v1, v15}, La/L;->u(Ljava/util/Map;Ljava/util/HashMap;Z)Ljava/lang/Double;

    move-result-object v15

    if-nez v15, :cond_b

    goto/16 :goto_1e

    :cond_b
    const-string v12, "multiply"

    invoke-interface {v8, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_d

    invoke-interface {v8, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    invoke-static/range {v17 .. v17}, La/L;->s(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    invoke-static {v6, v1, v13}, La/L;->u(Ljava/util/Map;Ljava/util/HashMap;Z)Ljava/lang/Double;

    move-result-object v6

    if-nez v6, :cond_c

    goto/16 :goto_1e

    :cond_c
    invoke-virtual {v15}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v21

    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v23

    mul-double v23, v23, v21

    invoke-static/range {v23 .. v24}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v15

    :cond_d
    invoke-static {v8, v15, v4, v5}, La/L;->G(Ljava/util/Map;Ljava/lang/Double;Ljava/util/HashMap;Ljava/util/HashMap;)Ljava/lang/Double;

    move-result-object v6

    if-nez v6, :cond_e

    goto/16 :goto_1e

    :cond_e
    const-string v13, "operator"

    invoke-interface {v8, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_f

    const-string v8, "add"

    goto :goto_3

    :cond_f
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    :goto_3
    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v13

    const v15, -0x7acce4ec

    if-eq v13, v15, :cond_15

    const v15, -0x4f5c8387

    if-eq v13, v15, :cond_12

    const v15, 0x26f8a624

    if-eq v13, v15, :cond_10

    goto :goto_5

    :cond_10
    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_11

    goto :goto_5

    :cond_11
    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    mul-double/2addr v12, v10

    :goto_4
    move-wide v10, v12

    goto :goto_6

    :cond_12
    const-string v12, "divide"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_13

    goto :goto_5

    :cond_13
    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    cmpl-double v8, v12, v18

    if-nez v8, :cond_14

    goto/16 :goto_1e

    :cond_14
    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    div-double/2addr v10, v12

    goto :goto_6

    :cond_15
    const-string v12, "subtract"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_16

    :goto_5
    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    add-double/2addr v12, v10

    goto :goto_4

    :cond_16
    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    sub-double/2addr v10, v12

    :goto_6
    move/from16 v17, v14

    goto/16 :goto_2

    :cond_17
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    goto/16 :goto_1e

    :cond_18
    if-eq v9, v15, :cond_19

    if-eq v9, v13, :cond_19

    const/4 v6, 0x0

    goto :goto_7

    :cond_19
    move v6, v14

    :goto_7
    invoke-static {v0, v1, v6}, La/L;->u(Ljava/util/Map;Ljava/util/HashMap;Z)Ljava/lang/Double;

    move-result-object v1

    :goto_8
    if-nez v1, :cond_1a

    goto/16 :goto_1e

    :cond_1a
    if-eq v9, v14, :cond_1c

    const/4 v2, 0x3

    if-ne v9, v2, :cond_1b

    goto :goto_9

    :cond_1b
    const-string v2, "inverted"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, La/L;->E(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    neg-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    goto/16 :goto_e

    :cond_1c
    :goto_9
    const-string v2, "uint"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    cmpg-double v2, v2, v18

    if-gez v2, :cond_1d

    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    :cond_1d
    const-string v2, "lookup"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_29

    invoke-virtual {v1}, Ljava/lang/Double;->longValue()J

    move-result-wide v6

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, La/L;->c(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1e

    goto/16 :goto_1e

    :cond_1e
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object/from16 v12, v16

    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1f

    return-object v12

    :cond_1f
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, La/L;->s(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    const-string v0, "key"

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "bit"

    invoke-interface {v3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/Number;

    const-wide/16 v4, 0x1

    if-eqz v1, :cond_20

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    shl-long v0, v4, v0

    goto :goto_c

    :cond_20
    invoke-static {v0}, La/L;->c(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v8, 0x0

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_21

    move-wide v0, v8

    :goto_c
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_d

    :cond_21
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    shl-long v10, v4, v0

    or-long/2addr v8, v10

    goto :goto_b

    :cond_22
    :goto_d
    const-string v1, "mode"

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v4, "|"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_23

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    and-long/2addr v4, v6

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    cmp-long v1, v4, v8

    if-nez v1, :cond_23

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    :cond_23
    const-string v1, "default"

    invoke-interface {v3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    const-string v8, "value"

    if-nez v4, :cond_24

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    :cond_24
    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    :cond_25
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_26

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    cmp-long v1, v4, v6

    if-nez v1, :cond_26

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_26
    invoke-static {v0}, La/L;->c(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_27
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_28

    goto/16 :goto_a

    :cond_28
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_27

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    cmp-long v0, v0, v6

    if-nez v0, :cond_27

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_29
    :goto_e
    invoke-static {v0, v1, v4, v5}, La/L;->G(Ljava/util/Map;Ljava/lang/Double;Ljava/util/HashMap;Ljava/util/HashMap;)Ljava/lang/Double;

    move-result-object v1

    if-nez v1, :cond_2a

    goto/16 :goto_1e

    :cond_2a
    const/4 v2, 0x6

    int-to-double v2, v2

    const-string v4, "digits"

    invoke-static {v0, v4, v2, v3}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v2

    double-to-int v0, v2

    if-ltz v0, :cond_2b

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    int-to-double v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0

    :cond_2b
    return-object v1

    :cond_2c
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_f
    const/4 v6, 0x7

    const/16 v11, 0xa

    const-string v12, "hex"

    const/4 v13, 0x5

    if-lt v5, v4, :cond_41

    if-ne v9, v13, :cond_2d

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2d
    const/4 v4, 0x6

    if-eq v9, v4, :cond_40

    if-ne v9, v11, :cond_2e

    goto/16 :goto_17

    :cond_2e
    if-ne v9, v6, :cond_30

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "remove"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/lang/String;

    if-eqz v3, :cond_2f

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :cond_2f
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_30
    const/16 v2, 0x8

    if-ne v9, v2, :cond_34

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v0, 0x0

    :goto_10
    if-lt v0, v4, :cond_32

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x6

    if-eq v0, v4, :cond_31

    goto/16 :goto_1e

    :cond_31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x3

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x4

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_32
    const/4 v5, 0x4

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v0, v0, 0x1

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x3

    if-ne v7, v8, :cond_33

    shr-int/lit8 v3, v6, 0x8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    and-int/lit16 v3, v6, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    :cond_33
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_10

    :cond_34
    const/16 v2, 0x9

    if-ne v9, v2, :cond_4f

    invoke-interface {v0, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    goto :goto_11

    :cond_35
    const-string v12, "dec"

    :goto_11
    if-eqz v2, :cond_36

    const/16 v6, 0x100

    goto :goto_12

    :cond_36
    const/16 v6, 0x64

    :goto_12
    int-to-double v4, v6

    invoke-static {v0, v12, v4, v5}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v4

    double-to-int v4, v4

    if-nez v4, :cond_38

    if-eqz v2, :cond_37

    const/16 v4, 0x100

    goto :goto_13

    :cond_37
    const/16 v4, 0x64

    :cond_38
    :goto_13
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ne v5, v14, :cond_3a

    const/4 v5, 0x0

    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    if-eqz v2, :cond_39

    const-string v2, "%02x:%02x"

    goto :goto_14

    :cond_39
    const-string v2, "%02d:%02d"

    :goto_14
    div-int v3, v0, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    rem-int/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_3a
    const/4 v5, 0x0

    move v6, v2

    move v2, v5

    :goto_15
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-lt v2, v9, :cond_3b

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_3b
    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-lt v9, v4, :cond_3c

    const-string v6, "offset"

    invoke-static {v0, v6, v7, v8}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v11

    double-to-int v6, v11

    sub-int/2addr v9, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    div-int v11, v9, v4

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    rem-int/2addr v9, v4

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    move v6, v5

    :cond_3c
    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    if-eqz v6, :cond_3d

    const-string v12, "%02x"

    goto :goto_16

    :cond_3d
    const-string v12, "%02d"

    :goto_16
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v11, v12, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_3e

    if-ne v2, v14, :cond_3f

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-le v9, v15, :cond_3f

    :cond_3e
    const/16 v9, 0x3a

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3f
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_40
    :goto_17
    return-object v2

    :cond_41
    const/16 v17, 0x0

    const/16 v18, 0x4

    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v19

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v14, v19

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-ne v9, v13, :cond_44

    shr-int/lit8 v6, v15, 0x8

    int-to-char v6, v6

    and-int/lit16 v11, v15, 0xff

    int-to-char v11, v11

    const-string v12, "reverse_bytes"

    invoke-interface {v0, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_43

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_42
    :goto_18
    move/from16 v13, v18

    const/4 v14, 0x1

    const/4 v15, 0x2

    goto/16 :goto_f

    :cond_43
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_18

    :cond_44
    const/4 v13, 0x6

    if-ne v9, v13, :cond_45

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v11, "0x"

    invoke-direct {v6, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v15}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_45
    if-ne v9, v11, :cond_46

    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_46
    if-ne v9, v6, :cond_42

    const-string v6, "delimiter"

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    instance-of v11, v6, Ljava/lang/String;

    if-eqz v11, :cond_47

    move-object v14, v6

    check-cast v14, Ljava/lang/String;

    goto :goto_1a

    :cond_47
    invoke-static {v6}, La/L;->s(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v14

    const-string v13, "digit"

    invoke-interface {v14, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    if-nez v13, :cond_48

    const-string v13, "."

    :goto_19
    move-object v14, v13

    goto :goto_1a

    :cond_48
    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    goto :goto_19

    :goto_1a
    const-string v13, "-"

    if-eqz v11, :cond_49

    goto :goto_1b

    :cond_49
    invoke-static {v6}, La/L;->s(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v6

    const-string v11, "register"

    invoke-interface {v6, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_4a

    goto :goto_1b

    :cond_4a
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    :goto_1b
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_4b

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4b
    const/4 v6, 0x3

    :goto_1c
    if-gez v6, :cond_4c

    goto :goto_18

    :cond_4c
    const/4 v11, 0x3

    if-ge v6, v11, :cond_4d

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4d
    mul-int/lit8 v13, v6, 0x4

    shr-int v13, v15, v13

    and-int/lit8 v13, v13, 0xf

    invoke-interface {v0, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_4e

    invoke-static {v13}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v13

    goto :goto_1d

    :cond_4e
    invoke-static {v13}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    :goto_1d
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, -0x1

    goto :goto_1c

    :cond_4f
    :goto_1e
    return-object v16
.end method

.method public static j(Ljava/util/Map;II)Z
    .locals 4

    const-string v0, "disabled"

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "l"

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-static {p0, v0, v1, v2}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v0

    int-to-double v2, p1

    cmpg-double p1, v0, v2

    if-gtz p1, :cond_0

    const-string p1, "mppt"

    const-wide/16 v0, 0x0

    invoke-static {p0, p1, v0, v1}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide p0

    int-to-double v0, p2

    cmpg-double p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static k(Ljava/lang/String;)Z
    .locals 2

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x78

    if-gt v0, v1, :cond_0

    const-string v0, "[a-z0-9_]*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static l([ILjava/lang/String;)La/q1;
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    array-length v2, v0

    const/16 v3, 0x17

    if-ne v2, v3, :cond_2c

    const/4 v2, 0x0

    aget v3, v0, v2

    const/16 v4, 0x8

    const-string v5, "p3-0"

    const-string v6, "p3-1"

    const/4 v7, 0x7

    const/16 v8, 0x300

    const-string v10, "p1-0"

    const/4 v11, 0x3

    if-eq v3, v11, :cond_5

    if-eq v3, v8, :cond_5

    const/16 v12, 0x103

    if-eq v3, v12, :cond_5

    const/16 v12, 0x104

    if-ne v3, v12, :cond_0

    goto :goto_2

    :cond_0
    const/4 v12, 0x5

    if-eq v3, v12, :cond_4

    const/16 v12, 0x500

    if-ne v3, v12, :cond_1

    goto :goto_1

    :cond_1
    const/4 v12, 0x6

    if-eq v3, v12, :cond_3

    if-eq v3, v7, :cond_3

    const/16 v12, 0x600

    if-eq v3, v12, :cond_3

    if-eq v3, v4, :cond_3

    const/16 v12, 0x601

    if-ne v3, v12, :cond_2

    goto :goto_0

    :cond_2
    const/4 v12, 0x0

    goto :goto_3

    :cond_3
    :goto_0
    move-object v12, v6

    goto :goto_3

    :cond_4
    :goto_1
    move-object v12, v5

    goto :goto_3

    :cond_5
    :goto_2
    move-object v12, v10

    :goto_3
    const-string v13, "auto"

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_6

    move-object v14, v12

    goto :goto_4

    :cond_6
    move-object v14, v1

    :goto_4
    if-eqz v14, :cond_2b

    const-string v15, "p3"

    move/from16 v16, v2

    invoke-virtual {v14, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v13, 0x1

    if-eqz v2, :cond_7

    move v9, v11

    goto :goto_5

    :cond_7
    move v9, v13

    :goto_5
    const/16 v17, 0x12

    if-eqz v2, :cond_8

    const/16 v18, 0x16

    goto :goto_6

    :cond_8
    move/from16 v18, v17

    :goto_6
    aget v7, v0, v18

    shr-int/lit8 v18, v7, 0x8

    move/from16 v19, v4

    and-int/lit8 v4, v18, 0xf

    and-int/lit8 v8, v7, 0xf

    const/4 v11, 0x2

    if-ne v8, v13, :cond_9

    move v11, v13

    goto :goto_8

    :cond_9
    if-eq v8, v11, :cond_b

    const/4 v11, 0x3

    if-ne v8, v11, :cond_a

    goto :goto_7

    :cond_a
    move/from16 v11, v16

    goto :goto_8

    :cond_b
    :goto_7
    const/4 v11, 0x3

    :goto_8
    const-string v8, "\u0424\u0430\u0437\u043d\u0456\u0441\u0442\u044c \u043d\u0435 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0434\u0430\u0454 \u043f\u0440\u043e\u0444\u0456\u043b\u044e"

    if-eqz v12, :cond_d

    invoke-virtual {v12, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-ne v15, v2, :cond_c

    goto :goto_9

    :cond_c
    new-instance v0, La/t1;

    invoke-direct {v0, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    :goto_9
    const/16 v20, 0x10

    aget v15, v0, v20

    move-object/from16 v21, v14

    int-to-long v13, v15

    const-wide/32 v23, 0xffff

    and-long v13, v13, v23

    const/16 v15, 0x11

    aget v15, v0, v15

    move/from16 v25, v1

    int-to-long v0, v15

    and-long v0, v0, v23

    shl-long v0, v0, v20

    or-long/2addr v0, v13

    aget v13, p0, v19

    const/4 v14, 0x3

    if-eq v3, v14, :cond_e

    const/16 v14, 0x300

    if-eq v3, v14, :cond_e

    move/from16 v14, v16

    goto :goto_a

    :cond_e
    const/4 v14, 0x1

    :goto_a
    const-wide/32 v26, 0x2bf20

    if-eqz v14, :cond_10

    const-wide/16 v28, 0xa

    cmp-long v15, v0, v28

    if-ltz v15, :cond_10

    cmp-long v15, v0, v26

    if-gtz v15, :cond_10

    if-eqz v13, :cond_f

    const/4 v15, 0x1

    if-eq v13, v15, :cond_f

    const/4 v15, 0x2

    if-eq v13, v15, :cond_f

    move/from16 v15, v19

    if-ne v13, v15, :cond_10

    :cond_f
    const/4 v15, 0x1

    goto :goto_b

    :cond_10
    move/from16 v15, v16

    :goto_b
    move-wide/from16 v28, v0

    if-nez v2, :cond_12

    const/4 v0, 0x1

    if-eq v11, v0, :cond_12

    const/4 v0, 0x3

    if-ne v13, v0, :cond_12

    if-nez v14, :cond_11

    goto :goto_c

    :cond_11
    new-instance v0, La/t1;

    invoke-direct {v0, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_12
    :goto_c
    if-nez v2, :cond_13

    const/4 v0, 0x1

    if-eq v11, v0, :cond_13

    if-eqz v15, :cond_13

    const/4 v11, 0x1

    :cond_13
    if-eqz v11, :cond_15

    if-ne v11, v9, :cond_14

    goto :goto_d

    :cond_14
    new-instance v0, La/t1;

    invoke-direct {v0, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15
    :goto_d
    if-nez v11, :cond_1b

    if-eqz v25, :cond_1a

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/16 v15, 0x8

    aget v0, p0, v15

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1a

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1a

    if-ne v0, v15, :cond_16

    goto :goto_10

    :cond_16
    if-eqz v2, :cond_18

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const v0, 0xffff

    if-eq v7, v0, :cond_17

    goto :goto_e

    :cond_17
    new-instance v0, La/t1;

    const-string v1, "\u0417\u0432\u2019\u044f\u0437\u043e\u043a \u0454. \u0422\u0438\u043f \u043f\u0440\u0438\u0441\u0442\u0440\u043e\u044e \u0432\u043a\u0430\u0437\u0443\u0454 \u043d\u0430 \u0442\u0440\u0438 \u0444\u0430\u0437\u0438 \u00b7 LV. \u0417\u0432\u0456\u0440 \u0456\u0437 \u043c\u043e\u0434\u0435\u043b\u043b\u044e \u0442\u0430 \u043f\u0456\u0434\u0442\u0432\u0435\u0440\u0434\u044c \u043f\u0440\u043e\u0444\u0456\u043b\u044c."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_18
    :goto_e
    new-instance v0, La/t1;

    if-eqz v2, :cond_19

    const-string v1, "\u0417\u0432\u2019\u044f\u0437\u043e\u043a \u0454. \u0423\u0442\u043e\u0447\u043d\u0438 \u043f\u0440\u043e\u0444\u0456\u043b\u044c \u0456\u043d\u0432\u0435\u0440\u0442\u043e\u0440\u0430. \u0422\u0438\u043f \u043f\u0440\u0438\u0441\u0442\u0440\u043e\u044e \u0432\u043a\u0430\u0437\u0443\u0454 \u043d\u0430 \u0442\u0440\u0438 \u0444\u0430\u0437\u0438."

    goto :goto_f

    :cond_19
    const-string v1, "\u0417\u0432\u2019\u044f\u0437\u043e\u043a \u0454. \u0423\u0442\u043e\u0447\u043d\u0438 \u043f\u0440\u043e\u0444\u0456\u043b\u044c \u0456\u043d\u0432\u0435\u0440\u0442\u043e\u0440\u0430. \u0422\u0438\u043f \u043f\u0440\u0438\u0441\u0442\u0440\u043e\u044e \u0432\u043a\u0430\u0437\u0443\u0454 \u043d\u0430 \u043e\u0434\u043d\u0443 \u0444\u0430\u0437\u0443."

    :goto_f
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1a
    :goto_10
    move v5, v9

    :goto_11
    const/4 v0, 0x1

    goto :goto_12

    :cond_1b
    move v5, v11

    goto :goto_11

    :goto_12
    if-lt v4, v0, :cond_1d

    if-eqz v2, :cond_1c

    const/16 v15, 0x8

    goto :goto_13

    :cond_1c
    const/4 v15, 0x4

    :goto_13
    if-le v4, v15, :cond_1e

    :cond_1d
    move/from16 v4, v16

    :cond_1e
    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    const/4 v0, 0x1

    if-ne v5, v0, :cond_20

    const-wide/32 v0, 0x186a0

    cmp-long v0, v28, v0

    if-eqz v0, :cond_1f

    const-wide/32 v0, 0x1d4c0

    cmp-long v0, v28, v0

    if-eqz v0, :cond_1f

    const/4 v14, 0x3

    if-ne v3, v14, :cond_21

    const/4 v15, 0x2

    aget v0, p0, v15

    const/16 v1, 0x301

    if-ne v0, v1, :cond_21

    aget v0, p0, v17

    if-ne v0, v1, :cond_21

    if-ne v4, v14, :cond_21

    const-wide/32 v0, 0x15f90

    cmp-long v0, v28, v0

    if-ltz v0, :cond_21

    cmp-long v0, v28, v26

    if-gtz v0, :cond_21

    goto :goto_14

    :cond_1f
    const/4 v14, 0x3

    :goto_14
    const-string v12, "p1-1"

    goto :goto_15

    :cond_20
    const/4 v14, 0x3

    :cond_21
    :goto_15
    if-eqz v2, :cond_22

    const/16 v0, 0x14

    goto :goto_16

    :cond_22
    move/from16 v0, v20

    :goto_16
    aget v1, p0, v0

    int-to-long v7, v1

    and-long v7, v7, v23

    const/16 v22, 0x1

    add-int/lit8 v0, v0, 0x1

    aget v0, p0, v0

    int-to-long v0, v0

    and-long v0, v0, v23

    shl-long v0, v0, v20

    or-long/2addr v0, v7

    long-to-double v0, v0

    const-wide v7, 0x3fb999999999999aL    # 0.1

    mul-double/2addr v0, v7

    if-eqz v2, :cond_24

    move-object/from16 v2, v21

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    const v2, 0x13880

    goto :goto_17

    :cond_23
    const/16 v2, 0x5dc0

    goto :goto_17

    :cond_24
    const/16 v2, 0x4650

    :goto_17
    int-to-double v2, v2

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    cmpl-double v6, v0, v6

    if-ltz v6, :cond_25

    cmpg-double v2, v0, v2

    if-gtz v2, :cond_25

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    goto :goto_18

    :cond_25
    const/4 v9, 0x0

    :goto_18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move v11, v14

    const/4 v1, 0x7

    :goto_19
    if-le v11, v1, :cond_28

    invoke-static/range {p0 .. p0}, La/M;->a([I)Ljava/lang/String;

    move-result-object v1

    if-eqz v12, :cond_26

    const-string v2, "p1"

    invoke-virtual {v12, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_26

    sget-object v2, La/M;->a:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    if-eqz v2, :cond_26

    aget v2, v2, v16

    const/4 v15, 0x1

    if-ne v2, v15, :cond_26

    const-string v12, "p1-2"

    :cond_26
    move-object v3, v12

    sget-object v2, La/M;->a:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    if-eqz v1, :cond_27

    const/4 v15, 0x2

    aget v1, v1, v15

    if-lez v1, :cond_27

    int-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    :cond_27
    move-object v7, v9

    new-instance v2, La/q1;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move v6, v4

    move-object v4, v0

    invoke-direct/range {v2 .. v7}, La/q1;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Double;)V

    return-object v2

    :cond_28
    move v6, v4

    const/4 v2, 0x2

    const/4 v15, 0x1

    new-array v3, v2, [I

    const/16 v19, 0x8

    aput v19, v3, v16

    move/from16 v4, v16

    :goto_1a
    if-lt v4, v2, :cond_29

    add-int/lit8 v11, v11, 0x1

    move v4, v6

    goto :goto_19

    :cond_29
    aget v7, v3, v4

    aget v8, p0, v11

    shr-int v7, v8, v7

    and-int/lit16 v7, v7, 0xff

    int-to-char v7, v7

    const/16 v8, 0x20

    if-lt v7, v8, :cond_2a

    const/16 v8, 0x7f

    if-ge v7, v8, :cond_2a

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2a
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    :cond_2b
    new-instance v0, La/t1;

    const-string v1, "\u0417\u0432\u2019\u044f\u0437\u043e\u043a \u0454. \u0422\u0438\u043f \u043f\u0440\u0438\u0441\u0442\u0440\u043e\u044e \u043d\u0435 \u0440\u043e\u0437\u043f\u0456\u0437\u043d\u0430\u043d\u043e. \u041e\u0431\u0435\u0440\u0438 \u0441\u0443\u043c\u0456\u0441\u043d\u0438\u0439 \u043f\u0440\u043e\u0444\u0456\u043b\u044c \u0432\u0440\u0443\u0447\u043d\u0443."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2c
    new-instance v0, La/t1;

    const-string v1, "\u041d\u0435\u043f\u043e\u0432\u043d\u0430 \u0432\u0456\u0434\u043f\u043e\u0432\u0456\u0434\u044c \u0456\u0434\u0435\u043d\u0442\u0438\u0444\u0456\u043a\u0430\u0446\u0456\u0457"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static m(Ljava/net/Socket;Ljava/lang/String;IIIJLjava/util/Set;Ljava/util/function/BooleanSupplier;)Ljava/lang/String;
    .locals 6

    const-string v0, ""

    invoke-interface {p7, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    add-int/2addr p4, p3

    int-to-long v4, p4

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v3

    add-long/2addr v3, v1

    invoke-static {p5, p6, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p4

    :try_start_0
    invoke-interface {p8}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result p6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p6, :cond_0

    invoke-interface {p7, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_1
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    return-object v0

    :cond_0
    :try_start_2
    new-instance p6, Ljava/net/InetSocketAddress;

    invoke-direct {p6, p1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, p6, p3}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    invoke-static {p0, p4, p5, p8}, La/L;->A(Ljava/net/Socket;JLjava/util/function/BooleanSupplier;)Ljava/lang/String;

    move-result-object p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-interface {p7, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_3
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    return-object p1

    :catchall_0
    move-exception p1

    invoke-interface {p7, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_4
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    throw p1

    :catch_2
    invoke-interface {p7, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_5
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    :catch_3
    return-object v0
.end method

.method public static n([B)J
    .locals 6

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-lt v2, v3, :cond_0

    return-wide v0

    :cond_0
    const/4 v3, 0x7

    add-int/2addr v3, v2

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    int-to-long v3, v3

    mul-int/lit8 v5, v2, 0x8

    shl-long/2addr v3, v5

    or-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public static o(IJ[B)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    add-int v1, p0, v0

    mul-int/lit8 v2, v0, 0x8

    ushr-long v2, p1, v2

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p3, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static varargs p([Ljava/lang/Object;)Ljava/util/LinkedHashMap;
    .locals 4

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-lt v1, v2, :cond_0

    return-object v0

    :cond_0
    aget-object v2, p0, v1

    check-cast v2, Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    aget-object v3, p0, v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x2

    goto :goto_0
.end method

.method public static q(IJ[B)Z
    .locals 2

    array-length v0, p3

    const/16 v1, 0x1b

    if-lt v0, v1, :cond_0

    const/4 v0, 0x3

    aget-byte v0, p3, v0

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x10

    if-ne v0, v1, :cond_0

    const/4 v0, 0x4

    aget-byte v0, p3, v0

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x15

    if-ne v0, v1, :cond_0

    const/4 v0, 0x5

    aget-byte v0, p3, v0

    and-int/lit16 v0, v0, 0xff

    and-int/lit16 p0, p0, 0xff

    if-ne v0, p0, :cond_0

    invoke-static {p3}, La/L;->n([B)J

    move-result-wide v0

    cmp-long p0, v0, p1

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static r(Ljava/util/Map;Ljava/lang/String;D)D
    .locals 0

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    return-wide p0

    :cond_0
    return-wide p2
.end method

.method public static s(Ljava/lang/Object;)Ljava/util/Map;
    .locals 1

    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/util/Map;

    return-object p0

    :cond_0
    sget-object p0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    return-object p0
.end method

.method public static t(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 4

    invoke-static {p1}, La/y;->c(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "\u0000"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, ","

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    aget-object p0, p0, v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "[0-9]{1,10}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_3

    const-wide v2, 0xffffffffL

    cmp-long p0, v0, v2

    if-gtz p0, :cond_3

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_3
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static u(Ljava/util/Map;Ljava/util/HashMap;Z)Ljava/lang/Double;
    .locals 17

    move-object/from16 v0, p0

    invoke-static {v0}, La/L;->B(Ljava/util/Map;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    move v9, v4

    move v10, v9

    move-wide v7, v5

    :goto_0
    if-lt v10, v2, :cond_b

    const-wide/16 v1, 0x1

    if-eqz p2, :cond_2

    const/16 v10, 0x40

    if-ge v9, v10, :cond_2

    add-int/lit8 v10, v9, -0x1

    shl-long v10, v1, v10

    and-long v12, v7, v10

    cmp-long v12, v12, v5

    if-eqz v12, :cond_2

    const-string v12, "magnitude"

    invoke-interface {v0, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, La/L;->E(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    sub-long/2addr v10, v1

    and-long/2addr v7, v10

    neg-long v7, v7

    goto :goto_1

    :cond_1
    shl-long v9, v1, v9

    sub-long/2addr v7, v9

    :cond_2
    :goto_1
    const-string v9, "range"

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, La/L;->s(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v9

    long-to-double v10, v7

    const-string v12, "min"

    const-wide v13, -0x10000000000001L

    invoke-static {v9, v12, v13, v14}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v12

    cmpl-double v12, v10, v12

    if-ltz v12, :cond_a

    const-string v12, "max"

    const-wide v13, 0x7fefffffffffffffL    # Double.MAX_VALUE

    invoke-static {v9, v12, v13, v14}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v12

    cmpg-double v9, v10, v12

    if-gtz v9, :cond_a

    if-nez p2, :cond_7

    const-string v3, "mask"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    instance-of v9, v9, Ljava/lang/Number;

    if-eqz v9, :cond_3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    and-long/2addr v7, v9

    :cond_3
    const-string v3, "bit"

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    int-to-double v9, v4

    invoke-static {v0, v3, v9, v10}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v3

    double-to-int v3, v3

    shr-long v3, v7, v3

    and-long v7, v3, v1

    :cond_4
    const-string v1, "bitmask"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Ljava/lang/Number;

    if-eqz v2, :cond_6

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    cmp-long v3, v1, v5

    if-nez v3, :cond_5

    goto :goto_2

    :cond_5
    and-long v3, v7, v1

    div-long v5, v3, v1

    :goto_2
    move-wide v7, v5

    :cond_6
    long-to-double v10, v7

    :cond_7
    if-nez p2, :cond_8

    const-string v1, "lookup"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    :cond_8
    const-string v1, "offset"

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v1

    sub-double/2addr v10, v1

    const-string v1, "scale"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-static {v0, v1, v2, v3}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v4

    mul-double/2addr v10, v4

    const-string v1, "divide"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Ljava/lang/Number;

    if-eqz v4, :cond_9

    invoke-static {v0, v1, v2, v3}, La/L;->r(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v0

    div-double/2addr v10, v0

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    :cond_9
    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0

    :cond_a
    return-object v3

    :cond_b
    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v12, p1

    invoke-virtual {v12, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    if-nez v11, :cond_c

    :goto_3
    return-object v3

    :cond_c
    invoke-virtual {v11}, Ljava/lang/Integer;->longValue()J

    move-result-wide v13

    const-wide/32 v15, 0xffff

    and-long/2addr v13, v15

    shl-long/2addr v13, v9

    or-long/2addr v7, v13

    add-int/lit8 v9, v9, 0x10

    goto/16 :goto_0
.end method

.method public static v(La/y;Ljava/net/Socket;La/a0;ZLjava/lang/String;Ljava/lang/String;)La/Q1;
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    const-string v3, "first"

    const-string v4, "Voltage"

    const-string v5, "battery_voltage_sensor"

    const-string v6, "battery_operation_mode_select"

    const-string v7, "battery_control_mode_select"

    const/4 v8, 0x0

    move-object/from16 v9, p5

    invoke-static {v2, v9, v8}, La/T1;->a(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v9

    :try_start_0
    new-instance v11, La/x1;

    move-object/from16 v12, p2

    invoke-direct {v11, v0, v1, v12}, La/x1;-><init>(La/y;Ljava/net/Socket;Ljava/util/function/BooleanSupplier;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v12}, La/a0;->getAsBoolean()Z

    move-result v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v14, "Cancelled"

    if-eqz v13, :cond_16

    :try_start_2
    invoke-virtual {v1}, Ljava/net/Socket;->isConnected()Z

    move-result v13

    if-nez v13, :cond_16

    invoke-virtual {v1}, Ljava/net/Socket;->isClosed()Z

    move-result v13

    if-nez v13, :cond_16

    new-instance v13, Ljava/net/InetSocketAddress;

    iget-object v15, v0, La/y;->a:Ljava/lang/String;

    iget v0, v0, La/y;->e:I

    invoke-direct {v13, v15, v0}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v0, 0xa28

    invoke-virtual {v1, v13, v0}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    const/16 v0, 0x960

    invoke-virtual {v1, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    invoke-virtual {v11}, La/x1;->e()La/q1;

    move-result-object v1

    new-instance v13, La/E;

    new-instance v15, Ljava/util/LinkedHashSet;

    filled-new-array {v7, v6}, [Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v15, v0}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-direct {v13, v15}, La/E;-><init>(Ljava/util/Set;)V

    new-instance v0, La/E;

    invoke-static {v5}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v15

    invoke-direct {v0, v15}, La/E;-><init>(Ljava/util/Set;)V

    invoke-virtual {v11}, La/x1;->g()Ljava/util/LinkedHashMap;

    move-result-object v15

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    const-string v8, "battery"

    invoke-virtual {v15, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Double;

    iget-boolean v10, v11, La/x1;->n:Z

    if-nez v10, :cond_12

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_0
    :try_start_3
    invoke-virtual {v11, v13, v10}, La/x1;->j(La/E;Ljava/util/HashMap;)Z

    move-result v17

    if-nez v17, :cond_0

    invoke-virtual {v11}, La/x1;->f()Ljava/util/LinkedHashMap;

    move-result-object v13

    invoke-virtual {v13, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La/K;
    :try_end_3
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/EOFException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v7, :cond_2

    move-object/from16 p1, v8

    :try_start_4
    iget-boolean v8, v7, La/K;->d:Z

    if-eqz v8, :cond_1

    goto :goto_0

    :cond_1
    iget-object v7, v7, La/K;->a:Ljava/lang/Object;

    goto :goto_1

    :cond_2
    move-object/from16 p1, v8

    :goto_0
    const/4 v7, 0x0

    :goto_1
    invoke-virtual {v13, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La/K;

    if-eqz v6, :cond_4

    iget-boolean v8, v6, La/K;->d:Z

    if-eqz v8, :cond_3

    goto :goto_2

    :cond_3
    iget-object v6, v6, La/K;->a:Ljava/lang/Object;

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v6, 0x0

    :goto_3
    const-string v8, "Lithium"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string v13, "Lead-Battery, four-stage charging method"

    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v13, "No Battery"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    const/16 v24, 0x0

    :goto_4
    const/16 v26, 0x0

    const/16 v27, 0x0

    goto/16 :goto_c

    :cond_5
    if-nez v7, :cond_6

    if-eqz v8, :cond_13

    :cond_6
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    const-string v8, "Capacity"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_13

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object v10, v0

    goto/16 :goto_f

    :cond_7
    :goto_5
    const-string v8, "soc"

    invoke-virtual {v15, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Double;

    const-wide/high16 v20, 0x4059000000000000L    # 100.0

    const-wide/16 v22, 0x0

    if-eqz v8, :cond_9

    invoke-virtual {v8}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v24

    invoke-static/range {v24 .. v25}, Ljava/lang/Double;->isFinite(D)Z

    move-result v13

    if-eqz v13, :cond_8

    invoke-virtual {v8}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v24

    cmpg-double v13, v24, v22

    if-ltz v13, :cond_8

    invoke-virtual {v8}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v24

    cmpl-double v13, v24, v20

    if-lez v13, :cond_9

    :cond_8
    const/4 v8, 0x0

    :cond_9
    const-string v13, "voltage"

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_c

    const-string v13, "auto"

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_a

    if-eqz v7, :cond_b

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/io/EOFException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v4, :cond_c

    goto :goto_6

    :cond_a
    if-eqz v8, :cond_c

    :cond_b
    :goto_6
    const/16 v16, 0x0

    goto :goto_7

    :cond_c
    const/16 v16, 0x1

    :goto_7
    if-eqz v16, :cond_10

    :cond_d
    :try_start_5
    invoke-virtual {v11, v0, v10}, La/x1;->j(La/E;Ljava/util/HashMap;)Z

    move-result v4

    if-nez v4, :cond_d

    invoke-virtual {v11}, La/x1;->f()Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/K;

    if-eqz v0, :cond_f

    iget-boolean v4, v0, La/K;->d:Z

    if-eqz v4, :cond_e

    goto :goto_8

    :cond_e
    iget-object v0, v0, La/K;->a:Ljava/lang/Object;

    goto :goto_9

    :cond_f
    :goto_8
    const/4 v0, 0x0

    :goto_9
    instance-of v4, v0, Ljava/lang/Number;

    if-eqz v4, :cond_11

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    cmpl-double v0, v4, v22

    if-lez v0, :cond_11

    mul-double v20, v20, v4

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    const-wide/32 v8, 0xffff

    cmp-long v0, v6, v8

    if-eqz v0, :cond_11

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    mul-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    cmp-long v0, v6, v8

    if-eqz v0, :cond_11

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8
    :try_end_5
    .catch Ljava/net/SocketTimeoutException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/io/EOFException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :cond_10
    move-object/from16 v24, p1

    move-object/from16 v26, v8

    move/from16 v27, v16

    goto :goto_c

    :cond_11
    move-object/from16 v24, p1

    move/from16 v27, v16

    :goto_a
    const/16 v26, 0x0

    goto :goto_c

    :catch_0
    move/from16 v8, v16

    goto :goto_b

    :catch_1
    move-object/from16 p1, v8

    :catch_2
    const/4 v8, 0x0

    :goto_b
    move-object/from16 v24, p1

    move/from16 v27, v8

    goto :goto_a

    :cond_12
    move-object/from16 p1, v8

    :cond_13
    move-object/from16 v24, p1

    goto/16 :goto_4

    :goto_c
    :try_start_6
    invoke-virtual {v12}, La/a0;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_15

    new-instance v16, La/Q1;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    :goto_d
    move-object/from16 v20, v3

    goto :goto_e

    :cond_14
    const-string v3, "single"

    goto :goto_d

    :goto_e
    iget-object v0, v1, La/q1;->e:Ljava/lang/Double;

    const-string v1, "pv"

    invoke-virtual {v15, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v22, v1

    check-cast v22, Ljava/lang/Double;

    const-string v1, "grid"

    invoke-virtual {v15, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v23, v1

    check-cast v23, Ljava/lang/Double;

    const-string v1, "load"

    invoke-virtual {v15, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v25, v1

    check-cast v25, Ljava/lang/Double;

    const-string v1, "gridConnected"

    invoke-virtual {v15, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v28, v1

    check-cast v28, Ljava/lang/Double;

    move/from16 v17, p3

    move-object/from16 v21, v0

    invoke-direct/range {v16 .. v28}, La/Q1;-><init>(ZJLjava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;ZLjava/lang/Double;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    invoke-virtual {v11}, La/x1;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    return-object v16

    :catchall_1
    move-exception v0

    const/4 v10, 0x0

    goto :goto_10

    :cond_15
    :try_start_8
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v14}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_16
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v14}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :goto_f
    :try_start_9
    invoke-virtual {v11}, La/x1;->close()V

    throw v10
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception v0

    :goto_10
    if-eqz v10, :cond_18

    if-eq v10, v0, :cond_17

    invoke-virtual {v10, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_17
    move-object v0, v10

    :cond_18
    throw v0
.end method

.method public static w(La/y;Ljava/net/Socket;La/d;La/e;La/E1;)V
    .locals 3

    :try_start_0
    invoke-virtual {p2}, La/d;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v0, Ljava/net/InetSocketAddress;

    iget-object v1, p0, La/y;->a:Ljava/lang/String;

    iget v2, p0, La/y;->e:I

    invoke-direct {v0, v1, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    const/16 v0, 0x1194

    invoke-virtual {p1, v0}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, La/x1;

    invoke-direct {v1, p0, p1, p2}, La/x1;-><init>(La/y;Ljava/net/Socket;Ljava/util/function/BooleanSupplier;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-virtual {v1}, La/x1;->e()La/q1;

    move-result-object p0

    invoke-virtual {p2}, La/d;->getAsBoolean()Z

    move-result v2

    if-eqz v2, :cond_4

    if-eqz p4, :cond_1

    invoke-virtual {p4, p0}, La/E1;->d(La/q1;)Z

    move-result p4

    if-eqz p4, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, La/u1;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0

    :catchall_0
    move-exception p0

    move-object v0, p0

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p3, p0}, La/e;->accept(Ljava/lang/Object;)V

    invoke-virtual {v1}, La/x1;->g()Ljava/util/LinkedHashMap;

    move-result-object p0

    invoke-static {p0}, La/F1;->b(Ljava/util/LinkedHashMap;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {p2}, La/d;->getAsBoolean()Z

    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p0, :cond_2

    :try_start_3
    invoke-virtual {v1}, La/x1;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    return-void

    :catchall_1
    move-exception p0

    goto :goto_5

    :catchall_2
    move-exception p0

    goto :goto_2

    :cond_2
    :try_start_5
    new-instance p0, Ljava/io/InterruptedIOException;

    invoke-direct {p0}, Ljava/io/InterruptedIOException;-><init>()V

    throw p0

    :cond_3
    new-instance p0, La/r1;

    const-string p2, "empty"

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Ljava/io/InterruptedIOException;

    invoke-direct {p0}, Ljava/io/InterruptedIOException;-><init>()V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :goto_1
    :try_start_6
    invoke-virtual {v1}, La/x1;->close()V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :goto_2
    if-eqz v0, :cond_6

    if-eq v0, p0, :cond_5

    :try_start_7
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :catchall_3
    move-exception p0

    move-object v0, p0

    goto :goto_4

    :cond_5
    :goto_3
    move-object p0, v0

    :cond_6
    throw p0

    :cond_7
    new-instance p0, Ljava/io/InterruptedIOException;

    invoke-direct {p0}, Ljava/io/InterruptedIOException;-><init>()V

    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :goto_4
    if-eqz p1, :cond_8

    :try_start_8
    invoke-virtual {p1}, Ljava/net/Socket;->close()V

    :cond_8
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :goto_5
    if-eqz v0, :cond_a

    if-eq v0, p0, :cond_9

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    move-object p0, v0

    :cond_a
    throw p0
.end method

.method public static x(Ljava/io/InputStream;)[B
    .locals 8

    const/4 v0, 0x0

    move v1, v0

    :cond_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    if-ltz v2, :cond_7

    const/4 v3, 0x1

    add-int/2addr v1, v3

    const/16 v4, 0x1000

    if-gt v1, v4, :cond_6

    const/16 v4, 0xa5

    if-ne v2, v4, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    if-ltz v1, :cond_5

    if-ltz v2, :cond_5

    shl-int/lit8 v4, v2, 0x8

    or-int/2addr v4, v1

    if-lt v4, v3, :cond_4

    const/16 v5, 0x400

    if-gt v4, v5, :cond_4

    add-int/lit8 v5, v4, 0xd

    new-array v6, v5, [B

    const/16 v7, -0x5b

    aput-byte v7, v6, v0

    int-to-byte v0, v1

    aput-byte v0, v6, v3

    const/4 v0, 0x2

    int-to-byte v1, v2

    aput-byte v1, v6, v0

    const/4 v0, 0x3

    :goto_0
    if-lt v0, v5, :cond_2

    add-int/lit8 p0, v4, 0xc

    aget-byte p0, v6, p0

    const/16 v0, 0x15

    if-ne p0, v0, :cond_1

    add-int/lit8 v4, v4, 0xb

    aget-byte p0, v6, v4

    and-int/lit16 p0, p0, 0xff

    invoke-static {v6}, La/L;->d([B)I

    move-result v0

    if-ne p0, v0, :cond_1

    return-object v6

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "V5 checksum mismatch"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    sub-int v1, v5, v0

    invoke-virtual {p0, v6, v0, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-ltz v1, :cond_3

    add-int/2addr v0, v1

    goto :goto_0

    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Truncated V5 frame"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid V5 payload length"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Truncated V5 header"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string v0, "V5 frame start not found"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Logger closed connection"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static y(La/L1;III)[I
    .locals 7

    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, p0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    const/4 p0, 0x0

    move v1, p0

    :goto_0
    const/16 v2, 0x10

    if-ge v1, v2, :cond_7

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v2

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v3

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v4

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v5

    if-nez v3, :cond_6

    const/4 v3, 0x2

    if-lt v4, v3, :cond_6

    const/16 v6, 0xfe

    if-gt v4, v6, :cond_6

    add-int/lit8 v4, v4, -0x1

    new-array v6, v4, [B

    invoke-virtual {v0, v6}, Ljava/io/DataInputStream;->readFully([B)V

    if-eq v2, p1, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-ne v5, p2, :cond_5

    aget-byte p1, v6, p0

    and-int/lit16 p1, p1, 0xff

    const/16 p2, 0x83

    const/4 v0, 0x1

    if-ne p1, p2, :cond_2

    if-eq v4, v3, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, La/M1;

    aget-byte p1, v6, v0

    and-int/lit16 p1, p1, 0xff

    invoke-direct {p0, p1}, La/M1;-><init>(I)V

    throw p0

    :cond_2
    :goto_1
    const/4 p2, 0x3

    if-ne p1, p2, :cond_4

    mul-int/lit8 p1, p3, 0x2

    add-int/lit8 p2, p1, 0x2

    if-ne v4, p2, :cond_4

    aget-byte p2, v6, v0

    and-int/lit16 p2, p2, 0xff

    if-ne p2, p1, :cond_4

    new-array p1, p3, [I

    :goto_2
    if-lt p0, p3, :cond_3

    return-object p1

    :cond_3
    mul-int/lit8 p2, p0, 0x2

    add-int/2addr p2, v3

    invoke-static {v6, p2}, La/L;->F([BI)I

    move-result p2

    aput p2, p1, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid FC03 response"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Wrong Modbus unit"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid Modbus TCP header"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string p1, "No matching Modbus TCP response"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static z([BJIII)[I
    .locals 7

    array-length v0, p0

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_b

    const/4 v0, 0x0

    aget-byte v2, p0, v0

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0xa5

    if-ne v2, v3, :cond_b

    array-length v2, p0

    const/4 v3, 0x1

    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    const/4 v5, 0x2

    aget-byte v6, p0, v5

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v4, v6

    add-int/lit8 v4, v4, 0xd

    if-ne v2, v4, :cond_b

    array-length v2, p0

    sub-int/2addr v2, v3

    aget-byte v2, p0, v2

    const/16 v3, 0x15

    if-ne v2, v3, :cond_b

    invoke-static {p0}, La/L;->d([B)I

    move-result v2

    array-length v3, p0

    sub-int/2addr v3, v5

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    if-ne v2, v3, :cond_b

    invoke-static {p3, p1, p2, p0}, La/L;->q(IJ[B)Z

    move-result p1

    if-eqz p1, :cond_a

    const/16 p1, 0xb

    aget-byte p1, p0, p1

    if-ne p1, v5, :cond_a

    const/16 p1, 0x19

    aget-byte p2, p0, p1

    and-int/lit16 p2, p2, 0xff

    if-ne p2, p4, :cond_9

    const/16 p2, 0x1a

    aget-byte p2, p0, p2

    and-int/lit16 p2, p2, 0xff

    const/4 p3, 0x3

    const/16 p4, 0x1c

    const/16 v2, 0x83

    const/16 v3, 0x1d

    const/16 v4, 0x1b

    if-ne p2, v2, :cond_3

    array-length p2, p0

    const/16 p5, 0x20

    if-eq p2, p5, :cond_0

    array-length p2, p0

    const/16 p5, 0x22

    if-ne p2, p5, :cond_1

    aget-byte p2, p0, v1

    if-nez p2, :cond_1

    const/16 p2, 0x1f

    aget-byte p2, p0, p2

    if-nez p2, :cond_1

    :cond_0
    invoke-static {p0, p1, p3}, La/L;->g([BII)I

    move-result p1

    aget-byte p2, p0, p4

    and-int/lit16 p2, p2, 0xff

    aget-byte p3, p0, v3

    and-int/lit16 p3, p3, 0xff

    shl-int/lit8 p3, p3, 0x8

    or-int/2addr p2, p3

    if-eq p1, p2, :cond_2

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid Modbus exception CRC"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p1, La/M1;

    aget-byte p0, p0, v4

    and-int/lit16 p0, p0, 0xff

    invoke-direct {p1, p0}, La/M1;-><init>(I)V

    throw p1

    :cond_3
    if-ne p2, p3, :cond_8

    aget-byte p2, p0, v4

    and-int/lit16 p2, p2, 0xff

    mul-int/lit8 v1, p5, 0x2

    if-ne p2, v1, :cond_8

    add-int/lit8 p2, v1, 0x5

    array-length v2, p0

    sub-int/2addr v2, v4

    if-eq v2, p2, :cond_5

    add-int/lit8 p2, v1, 0x7

    if-ne v2, p2, :cond_4

    array-length p2, p0

    add-int/lit8 p2, p2, -0x4

    aget-byte p2, p0, p2

    if-nez p2, :cond_4

    array-length p2, p0

    sub-int/2addr p2, p3

    aget-byte p2, p0, p2

    if-nez p2, :cond_4

    goto :goto_0

    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid Modbus frame length"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    :goto_0
    add-int/lit8 p2, v1, 0x1c

    add-int/lit8 p3, v1, 0x3

    invoke-static {p0, p1, p3}, La/L;->g([BII)I

    move-result p1

    aget-byte p2, p0, p2

    and-int/lit16 p2, p2, 0xff

    add-int/2addr v1, v3

    aget-byte p3, p0, v1

    and-int/lit16 p3, p3, 0xff

    shl-int/lit8 p3, p3, 0x8

    or-int/2addr p2, p3

    if-ne p1, p2, :cond_7

    new-array p1, p5, [I

    :goto_1
    if-lt v0, p5, :cond_6

    return-object p1

    :cond_6
    mul-int/lit8 p2, v0, 0x2

    add-int/2addr p2, p4

    invoke-static {p0, p2}, La/L;->F([BI)I

    move-result p2

    aput p2, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Modbus CRC mismatch"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unexpected Modbus register count"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Wrong Modbus device address"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unexpected logger response"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_b
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid V5 frame"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
