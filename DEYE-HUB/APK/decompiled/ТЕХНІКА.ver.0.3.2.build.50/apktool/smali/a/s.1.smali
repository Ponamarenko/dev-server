.class public final synthetic La/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p4, p0, La/s;->a:I

    iput-object p1, p0, La/s;->b:Ljava/lang/Object;

    iput-object p2, p0, La/s;->c:Ljava/lang/Object;

    iput-object p3, p0, La/s;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, La/s;->d:Ljava/lang/Object;

    iget-object v3, p0, La/s;->c:Ljava/lang/Object;

    iget-object v4, p0, La/s;->b:Ljava/lang/Object;

    iget v5, p0, La/s;->a:I

    packed-switch v5, :pswitch_data_0

    check-cast v4, La/X0;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v0, Lua/tehnika/monitor/MainActivity;->e0:I

    iget-object v0, v4, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    check-cast v3, Ljava/lang/String;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v3, v2, v1}, Lua/tehnika/monitor/MainActivity;->u(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :pswitch_0
    check-cast v3, La/e0;

    check-cast v2, La/U1;

    sget v5, Lua/tehnika/monitor/MainActivity;->e0:I

    check-cast v4, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    new-instance v5, La/E0;

    invoke-direct {v5, v4, v2}, La/E0;-><init>(Lua/tehnika/monitor/MainActivity;La/U1;)V

    invoke-virtual {v3, v5}, La/e0;->q(La/c0;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    :catch_0
    iget-object v1, v4, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v5, La/T;

    invoke-direct {v5, v4, v2, v3, v0}, La/T;-><init>(Lua/tehnika/monitor/MainActivity;La/U1;La/e0;Z)V

    invoke-virtual {v1, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :pswitch_1
    check-cast v2, La/c0;

    :catch_1
    :cond_0
    :goto_0
    move-object v0, v4

    check-cast v0, La/e0;

    invoke-virtual {v0}, La/e0;->s()Z

    move-result v1

    if-nez v1, :cond_3

    move-object v1, v3

    check-cast v1, Ljava/net/DatagramSocket;

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    const/16 v5, 0x400

    :try_start_1
    new-array v6, v5, [B

    new-instance v7, Ljava/net/DatagramPacket;

    invoke-direct {v7, v6, v5}, Ljava/net/DatagramPacket;-><init>([BI)V

    invoke-virtual {v1, v7}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    invoke-virtual {v7}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    iget-object v5, v0, La/e0;->c:Ljava/util/HashSet;

    invoke-virtual {v5, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v5, v0, La/e0;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_2
    new-instance v5, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v6

    invoke-virtual {v7}, Ljava/net/DatagramPacket;->getOffset()I

    move-result v8

    invoke-virtual {v7}, Ljava/net/DatagramPacket;->getLength()I

    move-result v7

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v6, v8, v7, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v0, v5, v1}, La/e0;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iget-object v0, v0, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-interface {v2, v1, v0}, La/c0;->b(II)V
    :try_end_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_0

    :catch_2
    :cond_3
    :goto_1
    return-void

    :pswitch_2
    check-cast v4, Landroid/content/BroadcastReceiver$PendingResult;

    check-cast v3, Landroid/content/Context;

    check-cast v2, Ljava/lang/String;

    :try_start_2
    invoke-static {v3}, La/Q;->d(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {v3}, La/Q;->g(Landroid/content/Context;)V

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_4

    :cond_4
    const-string v0, "android.appwidget.action.APPWIDGET_DISABLED"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {v3}, La/Q;->f(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_5
    :goto_2
    if-eqz v4, :cond_7

    :goto_3
    invoke-virtual {v4}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    goto :goto_5

    :goto_4
    if-eqz v4, :cond_6

    invoke-virtual {v4}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    :cond_6
    throw v0

    :catch_3
    if-eqz v4, :cond_7

    goto :goto_3

    :cond_7
    :goto_5
    return-void

    :pswitch_3
    check-cast v4, La/u;

    iget-object v0, v4, La/u;->a:La/v;

    iget-object v1, v0, La/v;->i:Landroid/bluetooth/BluetoothGatt;

    check-cast v3, Landroid/bluetooth/BluetoothGatt;

    if-ne v3, v1, :cond_8

    check-cast v2, Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, La/v;->e(Ljava/lang/Runnable;)V

    :cond_8
    return-void

    :pswitch_4
    check-cast v4, La/u;

    iget-object v4, v4, La/u;->a:La/v;

    iget-object v5, v4, La/v;->k:Landroid/bluetooth/BluetoothGattCharacteristic;

    check-cast v3, Landroid/bluetooth/BluetoothGattCharacteristic;

    if-ne v3, v5, :cond_18

    iget-object v3, v4, La/v;->r:Ljava/lang/String;

    const-string v5, "wait"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    const-string v3, "gap"

    iget-object v5, v4, La/v;->s:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    check-cast v2, [B

    array-length v6, v2

    add-int/2addr v5, v6

    const/16 v6, 0x100

    const-string v7, "overflow"

    if-le v5, v6, :cond_9

    invoke-virtual {v4, v7}, La/v;->c(Ljava/lang/String;)V

    goto/16 :goto_c

    :cond_9
    iget-object v5, v4, La/v;->s:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/String;

    sget-object v8, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v6, v2, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v5, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, La/v;->s:Ljava/lang/String;

    :try_start_3
    iget-object v5, v4, La/v;->q:La/x;

    iget v6, v4, La/v;->m:I

    invoke-virtual {v5, v2, v6}, La/x;->d(Ljava/lang/String;I)[I

    move-result-object v2
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_6

    if-nez v2, :cond_a

    goto/16 :goto_c

    :cond_a
    invoke-virtual {v4}, La/v;->b()V

    iput-object v3, v4, La/v;->r:Ljava/lang/String;

    iget v3, v4, La/v;->o:I

    if-lez v3, :cond_b

    iput v1, v4, La/v;->o:I

    :cond_b
    :try_start_4
    iget-object v3, v4, La/v;->q:La/x;

    iget v5, v4, La/v;->m:I

    invoke-virtual {v3, v5, v2}, La/x;->a(I[I)V

    iget v2, v4, La/v;->m:I

    if-ne v2, v0, :cond_c

    iget-object v2, v4, La/v;->b:La/l;

    iget-object v3, v4, La/v;->q:La/x;

    iget-object v3, v3, La/x;->d:Ljava/lang/Object;

    check-cast v3, La/q1;

    invoke-virtual {v2, v3}, La/l;->j(La/q1;)V

    iget-object v2, v4, La/v;->q:La/x;

    if-nez v2, :cond_c

    goto/16 :goto_c

    :catch_4
    move-exception v0

    goto :goto_6

    :catch_5
    move-exception v2

    goto :goto_7

    :cond_c
    iget v2, v4, La/v;->m:I

    add-int/2addr v2, v0

    iget-object v3, v4, La/v;->q:La/x;

    invoke-virtual {v3}, La/x;->f()[[I

    move-result-object v3

    array-length v3, v3

    if-ne v2, v3, :cond_d

    invoke-virtual {v4}, La/v;->d()V

    goto/16 :goto_c

    :cond_d
    iget v2, v4, La/v;->m:I

    add-int/2addr v2, v0

    const/16 v3, 0x96

    invoke-virtual {v4, v2, v3}, La/v;->g(II)V
    :try_end_4
    .catch La/t1; {:try_start_4 .. :try_end_4} :catch_5
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    goto/16 :goto_c

    :goto_6
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, La/v;->c(Ljava/lang/String;)V

    goto/16 :goto_c

    :goto_7
    iget-boolean v3, v4, La/v;->p:Z

    if-nez v3, :cond_e

    iput-boolean v0, v4, La/v;->p:Z

    new-instance v0, La/x;

    invoke-direct {v0}, La/x;-><init>()V

    iput-object v0, v4, La/v;->q:La/x;

    const/16 v0, 0x226

    invoke-virtual {v4, v1, v0}, La/v;->g(II)V

    goto/16 :goto_c

    :cond_e
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "micro_variant"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_8

    :cond_f
    const-string v1, "unknown_profile"

    :goto_8
    invoke-virtual {v4, v1}, La/v;->c(Ljava/lang/String;)V

    goto/16 :goto_c

    :catch_6
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4}, La/v;->b()V

    iput-object v3, v4, La/v;->r:Ljava/lang/String;

    iget v3, v4, La/v;->m:I

    if-gez v3, :cond_10

    invoke-virtual {v4, v2}, La/v;->c(Ljava/lang/String;)V

    goto/16 :goto_c

    :cond_10
    iget v3, v4, La/v;->o:I

    const/4 v5, 0x2

    if-lt v3, v5, :cond_11

    :goto_9
    move v3, v1

    goto/16 :goto_b

    :cond_11
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_0

    goto/16 :goto_a

    :sswitch_0
    const-string v6, "no_data"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_12

    goto :goto_a

    :sswitch_1
    const-string v6, "unit_function"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_12

    goto :goto_a

    :sswitch_2
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_12

    goto :goto_a

    :sswitch_3
    const-string v6, "hex"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_12

    goto :goto_a

    :sswitch_4
    const-string v6, "crc"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_12

    goto :goto_a

    :sswitch_5
    const-string v6, "trailing_bytes"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_12

    goto :goto_a

    :sswitch_6
    const-string v6, "logger_error"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_12

    goto :goto_a

    :sswitch_7
    const-string v6, "exception_11"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_12

    goto :goto_a

    :sswitch_8
    const-string v6, "prefix"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_12

    goto :goto_a

    :sswitch_9
    const-string v6, "length"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_12

    goto :goto_a

    :sswitch_a
    const-string v6, "exception_6"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_12

    :goto_a
    goto :goto_9

    :cond_12
    if-nez v3, :cond_13

    const/16 v3, 0x17c

    goto :goto_b

    :cond_13
    const/16 v3, 0x2f8

    :goto_b
    if-lez v3, :cond_14

    iget v1, v4, La/v;->o:I

    add-int/2addr v1, v0

    iput v1, v4, La/v;->o:I

    iget v0, v4, La/v;->m:I

    invoke-virtual {v4, v0, v3}, La/v;->g(II)V

    goto :goto_c

    :cond_14
    iget v3, v4, La/v;->m:I

    if-lt v3, v5, :cond_17

    iget-object v5, v4, La/v;->q:La/x;

    iget-object v6, v5, La/x;->d:Ljava/lang/Object;

    check-cast v6, La/q1;

    if-eqz v6, :cond_17

    iget-boolean v6, v5, La/x;->a:Z

    if-nez v6, :cond_15

    iget-object v6, v5, La/x;->e:Ljava/lang/Object;

    check-cast v6, La/s1;

    if-eqz v6, :cond_17

    :cond_15
    iput v1, v4, La/v;->o:I

    add-int/2addr v3, v0

    invoke-virtual {v5}, La/x;->f()[[I

    move-result-object v1

    array-length v1, v1

    if-ne v3, v1, :cond_16

    invoke-virtual {v4}, La/v;->d()V

    goto :goto_c

    :cond_16
    iget v1, v4, La/v;->m:I

    add-int/2addr v1, v0

    const/16 v0, 0x1f4

    invoke-virtual {v4, v1, v0}, La/v;->g(II)V

    goto :goto_c

    :cond_17
    invoke-virtual {v4, v2}, La/v;->c(Ljava/lang/String;)V

    :cond_18
    :goto_c
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        -0x7c62fbba -> :sswitch_a
        -0x41f1c51a -> :sswitch_9
        -0x3a6b4d6e -> :sswitch_8
        -0xffc7bf0 -> :sswitch_7
        -0xe914167 -> :sswitch_6
        -0x2e04178 -> :sswitch_5
        0x181d4 -> :sswitch_4
        0x1931b -> :sswitch_3
        0x1f91b402 -> :sswitch_2
        0x6b004033 -> :sswitch_1
        0x7dc10b68 -> :sswitch_0
    .end sparse-switch
.end method
