.class public final synthetic La/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, La/b;->a:I

    iput-object p1, p0, La/b;->b:Ljava/lang/Object;

    iput p2, p0, La/b;->c:I

    iput-object p3, p0, La/b;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    .line 2
    iput p4, p0, La/b;->a:I

    iput-object p1, p0, La/b;->b:Ljava/lang/Object;

    iput-object p2, p0, La/b;->d:Ljava/lang/Object;

    iput p3, p0, La/b;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 13

    iget v0, p0, La/b;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, La/b;->b:Ljava/lang/Object;

    check-cast v0, La/u;

    iget-object v0, v0, La/u;->a:La/v;

    iget-object v1, v0, La/v;->r:Ljava/lang/String;

    const-string v2, "services"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_5

    :cond_0
    iget v1, p0, La/b;->c:I

    if-eqz v1, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "services_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, La/v;->c(Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_1
    const-string v1, "fee7"

    const-string v2, "0922"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x2

    if-lt v3, v4, :cond_2

    const-string v1, "unknown_GATT"

    invoke-virtual {v0, v1}, La/v;->c(Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_2
    aget-object v4, v2, v3

    invoke-static {v4}, La/v;->a(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v5

    iget-object v6, p0, La/b;->d:Ljava/lang/Object;

    check-cast v6, Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v6, v5}, Landroid/bluetooth/BluetoothGatt;->getService(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;

    move-result-object v5

    if-nez v5, :cond_3

    goto/16 :goto_6

    :cond_3
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v6, "fec7"

    invoke-static {v6}, La/v;->a(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v6

    iput-object v6, v0, La/v;->j:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v4, :cond_4

    const-string v6, "fed6"

    goto :goto_1

    :cond_4
    const-string v6, "fed8"

    :goto_1
    invoke-static {v6}, La/v;->a(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v5

    iput-object v5, v0, La/v;->k:Landroid/bluetooth/BluetoothGattCharacteristic;

    iget-object v6, v0, La/v;->j:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v6, :cond_c

    if-nez v5, :cond_5

    goto :goto_6

    :cond_5
    invoke-virtual {v6}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v5

    iget-object v6, v0, La/v;->k:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v6}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v6

    and-int/lit8 v5, v5, 0xc

    if-eqz v5, :cond_c

    if-eqz v4, :cond_6

    const/16 v5, 0x20

    goto :goto_2

    :cond_6
    const/16 v5, 0x10

    :goto_2
    and-int/2addr v5, v6

    if-nez v5, :cond_7

    goto :goto_6

    :cond_7
    iget-object v1, v0, La/v;->k:Landroid/bluetooth/BluetoothGattCharacteristic;

    const-string v2, "2902"

    invoke-static {v2}, La/v;->a(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptor(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;

    move-result-object v1

    if-eqz v1, :cond_a

    iget-object v2, v0, La/v;->i:Landroid/bluetooth/BluetoothGatt;

    iget-object v3, v0, La/v;->k:Landroid/bluetooth/BluetoothGattCharacteristic;

    const/4 v5, 0x1

    invoke-virtual {v2, v3, v5}, Landroid/bluetooth/BluetoothGatt;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_4

    :cond_8
    const-string v2, "cccd"

    invoke-virtual {v0, v2}, La/v;->i(Ljava/lang/String;)V

    const/16 v2, 0x1f40

    invoke-virtual {v0, v2}, La/v;->k(I)V

    if-eqz v4, :cond_9

    sget-object v2, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_INDICATION_VALUE:[B

    goto :goto_3

    :cond_9
    sget-object v2, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_NOTIFICATION_VALUE:[B

    :goto_3
    invoke-virtual {v1, v2}, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z

    iget-object v2, v0, La/v;->i:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v2, v1}, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, "cccd_start"

    invoke-virtual {v0, v1}, La/v;->c(Ljava/lang/String;)V

    goto :goto_5

    :cond_a
    :goto_4
    const-string v1, "subscription"

    invoke-virtual {v0, v1}, La/v;->c(Ljava/lang/String;)V

    :cond_b
    :goto_5
    return-void

    :cond_c
    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :pswitch_0
    iget-object v0, p0, La/b;->b:Ljava/lang/Object;

    check-cast v0, La/u;

    iget-object v0, v0, La/u;->a:La/v;

    iget-object v1, v0, La/v;->r:Ljava/lang/String;

    const-string v2, "cccd"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    iget-object v1, p0, La/b;->d:Ljava/lang/Object;

    check-cast v1, Landroid/bluetooth/BluetoothGattDescriptor;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothGattDescriptor;->getCharacteristic()Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v1

    iget-object v2, v0, La/v;->k:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eq v1, v2, :cond_d

    goto :goto_7

    :cond_d
    iget v1, p0, La/b;->c:I

    if-eqz v1, :cond_e

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "cccd_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, La/v;->c(Ljava/lang/String;)V

    goto :goto_7

    :cond_e
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, La/v;->h(I)V

    :cond_f
    :goto_7
    return-void

    :pswitch_1
    iget-object v0, p0, La/b;->d:Ljava/lang/Object;

    check-cast v0, La/W1;

    iget v1, p0, La/b;->c:I

    iget-object v2, p0, La/b;->b:Ljava/lang/Object;

    check-cast v2, La/l;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, ""

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v5, "10.10.100.254"

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    const-wide v8, 0x165a0bc00L

    add-long v9, v6, v8

    iget-object v11, v2, La/l;->j:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    new-instance v12, La/d;

    const/4 v4, 0x1

    invoke-direct {v12, v2, v1, v4}, La/d;-><init>(La/l;II)V

    invoke-virtual {v12}, La/d;->getAsBoolean()Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v4, :cond_10

    goto :goto_8

    :cond_10
    :try_start_1
    invoke-virtual {v0, v5}, La/W1;->f(Ljava/lang/String;)Ljava/net/Socket;

    move-result-object v4

    const/16 v6, 0x22c3

    const/16 v7, 0x640

    const/16 v8, 0xd48

    invoke-static/range {v4 .. v12}, La/L;->m(Ljava/net/Socket;Ljava/lang/String;IIIJLjava/util/Set;Ljava/util/function/BooleanSupplier;)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :goto_8
    iget-object v0, v2, La/l;->i:Landroid/os/Handler;

    new-instance v4, La/b;

    const/4 v5, 0x0

    invoke-direct {v4, v2, v1, v3, v5}, La/b;-><init>(Ljava/lang/Object;ILjava/lang/Object;I)V

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :pswitch_2
    iget-object v0, p0, La/b;->b:Ljava/lang/Object;

    check-cast v0, La/l;

    iget v1, p0, La/b;->c:I

    invoke-virtual {v0, v1}, La/l;->k(I)Z

    move-result v1

    if-eqz v1, :cond_12

    iget-object v1, p0, La/b;->d:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_11

    const-string v1, "serial"

    const/16 v2, 0x4e20

    invoke-virtual {v0, v1, v2}, La/l;->b(Ljava/lang/String;I)V

    goto :goto_9

    :cond_11
    const-string v2, "tcp_first"

    invoke-virtual {v0, v1, v2}, La/l;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_9
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
