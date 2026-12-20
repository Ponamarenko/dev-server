.class public final La/v;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:La/l;

.field public final c:Ljava/util/ArrayList;

.field public final d:Landroid/os/Handler;

.field public final e:Ljava/util/ArrayList;

.field public f:Landroid/bluetooth/le/BluetoothLeScanner;

.field public g:La/r;

.field public h:Landroid/bluetooth/BluetoothDevice;

.field public i:Landroid/bluetooth/BluetoothGatt;

.field public j:Landroid/bluetooth/BluetoothGattCharacteristic;

.field public k:Landroid/bluetooth/BluetoothGattCharacteristic;

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public p:Z

.field public q:La/x;

.field public r:Ljava/lang/String;

.field public s:Ljava/lang/String;

.field public t:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/app/Activity;La/l;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, La/v;->c:Ljava/util/ArrayList;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, La/v;->d:Landroid/os/Handler;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, La/v;->e:Ljava/util/ArrayList;

    const-string v0, "idle"

    iput-object v0, p0, La/v;->r:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, La/v;->s:Ljava/lang/String;

    iput-object p1, p0, La/v;->a:Landroid/app/Activity;

    iput-object p2, p0, La/v;->b:La/l;

    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/util/UUID;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0000"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "-0000-1000-8000-00805f9b34fb"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final b()V
    .locals 2

    iget-object v0, p0, La/v;->t:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v1, p0, La/v;->d:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, La/v;->t:Ljava/lang/Runnable;

    return-void
.end method

.method public final c(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, La/v;->j()V

    iget-object v0, p0, La/v;->b:La/l;

    invoke-virtual {v0, p1}, La/l;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final d()V
    .locals 4

    :try_start_0
    iget-object v0, p0, La/v;->q:La/x;

    invoke-virtual {v0}, La/x;->j()Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-static {v0}, La/F1;->b(Ljava/util/LinkedHashMap;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "empty"

    invoke-virtual {p0, v0}, La/v;->c(Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v1, p0, La/v;->q:La/x;

    iget-boolean v2, v1, La/x;->a:Z

    if-eqz v2, :cond_1

    const/16 v2, 0x15

    goto :goto_0

    :cond_1
    const/16 v2, 0x9

    :goto_0
    iget-object v1, v1, La/x;->d:Ljava/lang/Object;

    check-cast v1, La/q1;

    invoke-virtual {p0}, La/v;->j()V

    iget-object v3, p0, La/v;->b:La/l;

    invoke-virtual {v3, v1, v0, v2}, La/l;->e(La/q1;Ljava/util/LinkedHashMap;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const-string v0, "decode"

    invoke-virtual {p0, v0}, La/v;->c(Ljava/lang/String;)V

    return-void
.end method

.method public final e(Ljava/lang/Runnable;)V
    .locals 0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const-string p1, "bluetooth"

    :goto_0
    invoke-virtual {p0, p1}, La/v;->c(Ljava/lang/String;)V

    goto :goto_1

    :catch_1
    const-string p1, "permission"

    goto :goto_0

    :goto_1
    return-void
.end method

.method public final f(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, La/v;->q:La/x;

    if-eqz v0, :cond_1

    iget-object v1, v0, La/x;->d:Ljava/lang/Object;

    check-cast v1, La/q1;

    if-eqz v1, :cond_1

    iget-boolean v1, v0, La/x;->a:Z

    if-nez v1, :cond_0

    iget-object v0, v0, La/x;->e:Ljava/lang/Object;

    check-cast v0, La/s1;

    if-eqz v0, :cond_1

    :cond_0
    iget v0, p0, La/v;->m:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, La/v;->d()V

    return-void

    :cond_1
    invoke-virtual {p0, p1}, La/v;->c(Ljava/lang/String;)V

    return-void
.end method

.method public final g(II)V
    .locals 4

    invoke-virtual {p0}, La/v;->b()V

    const-string v0, "gap"

    iput-object v0, p0, La/v;->r:Ljava/lang/String;

    iget v0, p0, La/v;->n:I

    iget-object v1, p0, La/v;->d:Landroid/os/Handler;

    new-instance v2, La/o;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v0, p1, v3}, La/o;-><init>(Ljava/lang/Object;III)V

    int-to-long p1, p2

    invoke-virtual {v1, v2, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final h(I)V
    .locals 11

    iput p1, p0, La/v;->m:I

    iget-object v0, p0, La/v;->q:La/x;

    invoke-virtual {v0}, La/x;->f()[[I

    move-result-object v0

    const/4 v1, 0x1

    const/16 v2, 0x8

    const/4 v3, -0x1

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v6, 0x2

    if-ne p1, v3, :cond_0

    const-string v0, "AT+DTYPE\n"

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    goto :goto_1

    :cond_0
    aget-object v0, v0, p1

    new-array v3, v2, [B

    aput-byte v1, v3, v5

    aput-byte v4, v3, v1

    aget v7, v0, v5

    shr-int/lit8 v8, v7, 0x8

    int-to-byte v8, v8

    aput-byte v8, v3, v6

    int-to-byte v7, v7

    aput-byte v7, v3, v4

    aget v0, v0, v1

    int-to-byte v0, v0

    const/4 v7, 0x5

    aput-byte v0, v3, v7

    const/4 v0, 0x6

    invoke-static {v3, v5, v0}, La/L;->g([BII)I

    move-result v7

    int-to-byte v8, v7

    aput-byte v8, v3, v0

    shr-int/lit8 v0, v7, 0x8

    int-to-byte v0, v0

    const/4 v7, 0x7

    aput-byte v0, v3, v7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "AT+INVDATA=8,"

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move v7, v5

    :goto_0
    if-lt v7, v2, :cond_8

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    :goto_1
    array-length v3, v0

    add-int/2addr v3, v4

    iget v7, p0, La/v;->l:I

    if-le v3, v7, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "MTU "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, La/v;->l:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " < "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v0, v0

    add-int/2addr v0, v4

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, La/v;->c(Ljava/lang/String;)V

    return-void

    :cond_1
    const-string v3, ""

    iput-object v3, p0, La/v;->s:Ljava/lang/String;

    iget-object v3, p0, La/v;->j:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v3

    and-int/2addr v2, v3

    if-eqz v2, :cond_2

    move v2, v6

    goto :goto_2

    :cond_2
    move v2, v1

    :goto_2
    if-gez p1, :cond_3

    const-string v1, "DTYPE"

    goto :goto_3

    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "FC03 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, La/v;->q:La/x;

    invoke-virtual {v4}, La/x;->f()[[I

    move-result-object v4

    aget-object v4, v4, p1

    aget v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "+"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, La/v;->q:La/x;

    invoke-virtual {v4}, La/x;->f()[[I

    move-result-object v4

    aget-object v4, v4, p1

    aget v1, v4, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_3
    iget v3, p0, La/v;->o:I

    if-lez v3, :cond_4

    iget-object v3, p0, La/v;->q:La/x;

    invoke-virtual {v3}, La/x;->f()[[I

    move-result-object v3

    aget-object p1, v3, p1

    aget p1, p1, v5

    goto :goto_4

    :cond_4
    if-gez p1, :cond_5

    goto :goto_4

    :cond_5
    if-ge p1, v6, :cond_6

    goto :goto_4

    :cond_6
    iget-object p1, p0, La/v;->q:La/x;

    invoke-virtual {p1}, La/x;->f()[[I

    :goto_4
    invoke-virtual {p0, v1}, La/v;->i(Ljava/lang/String;)V

    const-string p1, "wait"

    iput-object p1, p0, La/v;->r:Ljava/lang/String;

    const/16 p1, 0x1d4c

    invoke-virtual {p0, p1}, La/v;->k(I)V

    iget-object p1, p0, La/v;->j:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {p1, v2}, Landroid/bluetooth/BluetoothGattCharacteristic;->setWriteType(I)V

    iget-object p1, p0, La/v;->j:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->setValue([B)Z

    iget-object p1, p0, La/v;->i:Landroid/bluetooth/BluetoothGatt;

    iget-object v0, p0, La/v;->j:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothGatt;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result p1

    if-nez p1, :cond_7

    const-string p1, "tx_start"

    invoke-virtual {p0, p1}, La/v;->f(Ljava/lang/String;)V

    :cond_7
    return-void

    :cond_8
    aget-byte v8, v3, v7

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v8, v8, 0xff

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v10, "%02X"

    invoke-static {v9, v10, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0
.end method

.method public final i(Ljava/lang/String;)V
    .locals 4

    iput-object p1, p0, La/v;->r:Ljava/lang/String;

    const-string v0, "FC03"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_1

    iget p1, p0, La/v;->m:I

    if-ge p1, v1, :cond_0

    const-string p1, "identity"

    goto :goto_0

    :cond_0
    const-string p1, "read"

    goto :goto_0

    :cond_1
    const-string v0, "scan"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "bleScan"

    goto :goto_0

    :cond_2
    const-string p1, "bleConnect"

    :goto_0
    iget v0, p0, La/v;->m:I

    const/4 v2, 0x0

    if-ge v0, v1, :cond_3

    move v0, v2

    goto :goto_1

    :cond_3
    add-int/lit8 v0, v0, -0x1

    :goto_1
    iget-object v3, p0, La/v;->q:La/x;

    if-nez v3, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v3}, La/x;->f()[[I

    move-result-object v2

    array-length v2, v2

    sub-int/2addr v2, v1

    :goto_2
    iget-object v1, p0, La/v;->b:La/l;

    invoke-virtual {v1, p1, v0, v2}, La/l;->A(Ljava/lang/String;II)V

    return-void
.end method

.method public final j()V
    .locals 3

    iget v0, p0, La/v;->n:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, La/v;->n:I

    invoke-virtual {p0}, La/v;->b()V

    iget-object v0, p0, La/v;->g:La/r;

    const/4 v1, 0x0

    iput-object v1, p0, La/v;->g:La/r;

    :try_start_0
    iget-object v2, p0, La/v;->f:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v2, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {v2, v0}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    iget-object v0, p0, La/v;->i:Landroid/bluetooth/BluetoothGatt;

    iput-object v1, p0, La/v;->i:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_1

    :try_start_1
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->disconnect()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_1
    iput-object v1, p0, La/v;->k:Landroid/bluetooth/BluetoothGattCharacteristic;

    iput-object v1, p0, La/v;->j:Landroid/bluetooth/BluetoothGattCharacteristic;

    iput-object v1, p0, La/v;->q:La/x;

    const-string v0, ""

    iput-object v0, p0, La/v;->s:Ljava/lang/String;

    const-string v0, "idle"

    iput-object v0, p0, La/v;->r:Ljava/lang/String;

    return-void
.end method

.method public final k(I)V
    .locals 4

    invoke-virtual {p0}, La/v;->b()V

    new-instance v0, La/n;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, La/n;-><init>(La/v;I)V

    iput-object v0, p0, La/v;->t:Ljava/lang/Runnable;

    iget-object v1, p0, La/v;->d:Landroid/os/Handler;

    int-to-long v2, p1

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
