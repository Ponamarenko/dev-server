.class public final synthetic La/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/D;

.field public final synthetic c:La/A;

.field public final synthetic d:La/B;


# direct methods
.method public synthetic constructor <init>(La/D;La/A;La/B;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, La/x;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/x;->b:La/D;

    iput-object p2, p0, La/x;->c:La/A;

    iput-object p3, p0, La/x;->d:La/B;

    return-void
.end method

.method public synthetic constructor <init>(La/D;La/B;La/A;)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, La/x;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/x;->b:La/D;

    iput-object p2, p0, La/x;->d:La/B;

    iput-object p3, p0, La/x;->c:La/A;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 22

    move-object/from16 v1, p0

    iget v0, v1, La/x;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v2, v1, La/x;->b:La/D;

    iget-object v3, v1, La/x;->c:La/A;

    iget-object v4, v1, La/x;->d:La/B;

    invoke-virtual {v2}, La/D;->m()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_15

    :cond_0
    iget-object v5, v2, La/D;->u:La/I;

    iget-object v6, v3, La/A;->a:Ljava/lang/String;

    const-string v7, " server="

    const-string v8, "DNS PTR IP="

    iget-object v9, v5, La/I;->b:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v0, 0x0

    :goto_0
    if-lt v0, v10, :cond_2

    :cond_1
    :goto_1
    move-object/from16 v16, v4

    move-object v4, v2

    goto/16 :goto_11

    :cond_2
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v13, v0, 0x1

    check-cast v12, Ljava/net/InetSocketAddress;

    iget-object v0, v5, La/I;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v14, 0x0

    :try_start_0
    invoke-static {}, Ljava/util/concurrent/ThreadLocalRandom;->current()Ljava/util/concurrent/ThreadLocalRandom;

    move-result-object v0

    const/high16 v15, 0x10000

    invoke-virtual {v0, v15}, Ljava/util/concurrent/ThreadLocalRandom;->nextInt(I)I

    move-result v0

    invoke-static {v6, v0}, La/I;->e(Ljava/lang/String;I)[B

    move-result-object v15

    iget-object v11, v5, La/I;->a:La/C;

    if-nez v11, :cond_4

    new-instance v11, Ljava/net/DatagramSocket;

    invoke-direct {v11, v14}, Ljava/net/DatagramSocket;-><init>(Ljava/net/SocketAddress;)V

    :goto_2
    move-object v14, v11

    goto :goto_4

    :catchall_0
    move-exception v0

    goto/16 :goto_10

    :catch_0
    move-exception v0

    :goto_3
    move-object/from16 v16, v4

    move-object/from16 v17, v9

    move v11, v10

    const/4 v9, 0x0

    move-object v4, v2

    goto/16 :goto_f

    :catch_1
    move-exception v0

    goto :goto_3

    :catch_2
    move-exception v0

    goto :goto_3

    :cond_4
    invoke-interface {v11}, La/C;->b()Ljava/net/DatagramSocket;

    move-result-object v11

    goto :goto_2

    :goto_4
    iget-object v11, v5, La/I;->d:Ljava/util/Set;

    invoke-interface {v11, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v11, v5, La/I;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v11}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v11
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v11, :cond_5

    iget-object v0, v5, La/I;->d:Ljava/util/Set;

    invoke-interface {v0, v14}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v14}, Ljava/net/DatagramSocket;->close()V

    goto :goto_1

    :cond_5
    :try_start_1
    new-instance v11, Ljava/net/InetSocketAddress;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v16, v4

    :try_start_2
    const-string v4, "0.0.0.0"
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_14
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_13
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_12
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v17, v9

    const/4 v9, 0x0

    :try_start_3
    invoke-direct {v11, v4, v9}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_11
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_10
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_f
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-virtual {v14, v11}, Ljava/net/DatagramSocket;->bind(Ljava/net/SocketAddress;)V

    invoke-virtual {v14, v12}, Ljava/net/DatagramSocket;->connect(Ljava/net/SocketAddress;)V

    iget v4, v5, La/I;->c:I

    invoke-virtual {v14, v4}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    new-instance v4, Ljava/net/DatagramPacket;

    array-length v9, v15

    invoke-direct {v4, v15, v9}, Ljava/net/DatagramPacket;-><init>([BI)V

    invoke-virtual {v14, v4}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v18

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget v9, v5, La/I;->c:I
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_d
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_c
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move v11, v10

    int-to-long v9, v9

    :try_start_5
    invoke-virtual {v4, v9, v10}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v9

    add-long v18, v18, v9

    const/4 v9, 0x0

    :goto_5
    const/4 v4, 0x4

    if-lt v9, v4, :cond_6

    :goto_6
    move-object v4, v2

    const/4 v9, 0x0

    goto/16 :goto_8

    :cond_6
    sget-object v4, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v20

    move v15, v9

    sub-long v9, v18, v20

    invoke-virtual {v4, v9, v10}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v9
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_a
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_5} :catch_9
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    const-wide/16 v20, 0x0

    cmp-long v4, v9, v20

    if-gtz v4, :cond_7

    goto :goto_6

    :cond_7
    move-object v4, v2

    const-wide/16 v1, 0x1

    :try_start_6
    invoke-static {v1, v2, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {v14, v1}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    const/16 v1, 0x1000

    new-array v2, v1, [B

    new-instance v9, Ljava/net/DatagramPacket;

    invoke-direct {v9, v2, v1}, Ljava/net/DatagramPacket;-><init>([BI)V

    invoke-virtual {v14, v9}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    invoke-virtual {v9}, Ljava/net/DatagramPacket;->getLength()I

    move-result v1

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    invoke-static {v1, v6, v0}, La/I;->a([BLjava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v9
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_6} :catch_7
    .catch Ljava/lang/SecurityException; {:try_start_6 .. :try_end_6} :catch_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-nez v9, :cond_8

    iget-object v0, v5, La/I;->d:Ljava/util/Set;

    invoke-interface {v0, v14}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v14}, Ljava/net/DatagramSocket;->close()V

    :goto_7
    move-object v9, v2

    goto/16 :goto_12

    :cond_8
    :try_start_7
    array-length v2, v1
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_7} :catch_7
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_7} :catch_6
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    const/16 v9, 0xc

    if-lt v2, v9, :cond_a

    const/4 v9, 0x0

    :try_start_8
    invoke-static {v1, v9}, La/I;->g([BI)I

    move-result v2

    if-ne v2, v0, :cond_b

    iget-object v0, v5, La/I;->e:Ljava/util/function/Consumer;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " no usable name; rcode="

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v10, 0x2

    invoke-static {v1, v10}, La/I;->g([BI)I

    move-result v1

    and-int/lit8 v1, v1, 0xf

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_8} :catch_4
    .catch Ljava/lang/SecurityException; {:try_start_8 .. :try_end_8} :catch_3
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :goto_8
    iget-object v0, v5, La/I;->d:Ljava/util/Set;

    invoke-interface {v0, v14}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v14}, Ljava/net/DatagramSocket;->close()V

    :cond_9
    move-object/from16 v1, p0

    move-object v2, v4

    move v10, v11

    move v0, v13

    move-object/from16 v4, v16

    move-object/from16 v9, v17

    goto/16 :goto_0

    :catch_3
    move-exception v0

    goto :goto_f

    :catch_4
    move-exception v0

    goto :goto_f

    :catch_5
    move-exception v0

    goto :goto_f

    :cond_a
    const/4 v9, 0x0

    :cond_b
    add-int/lit8 v1, v15, 0x1

    move v9, v1

    move-object v2, v4

    move-object/from16 v1, p0

    goto/16 :goto_5

    :catch_6
    move-exception v0

    :goto_9
    const/4 v9, 0x0

    goto :goto_f

    :catch_7
    move-exception v0

    goto :goto_9

    :catch_8
    move-exception v0

    goto :goto_9

    :catch_9
    move-exception v0

    :goto_a
    move-object v4, v2

    goto :goto_9

    :catch_a
    move-exception v0

    goto :goto_a

    :catch_b
    move-exception v0

    goto :goto_a

    :catch_c
    move-exception v0

    :goto_b
    move-object v4, v2

    :goto_c
    move v11, v10

    goto :goto_9

    :catch_d
    move-exception v0

    goto :goto_b

    :catch_e
    move-exception v0

    goto :goto_b

    :catch_f
    move-exception v0

    :goto_d
    move-object v4, v2

    move v11, v10

    goto :goto_f

    :catch_10
    move-exception v0

    goto :goto_d

    :catch_11
    move-exception v0

    goto :goto_d

    :catch_12
    move-exception v0

    :goto_e
    move-object v4, v2

    move-object/from16 v17, v9

    goto :goto_c

    :catch_13
    move-exception v0

    goto :goto_e

    :catch_14
    move-exception v0

    goto :goto_e

    :goto_f
    :try_start_9
    iget-object v1, v5, La/I;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_c

    iget-object v1, v5, La/I;->e:Ljava/util/function/Consumer;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " error="

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ": "

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    :cond_c
    if-eqz v14, :cond_9

    goto/16 :goto_8

    :goto_10
    if-eqz v14, :cond_d

    iget-object v1, v5, La/I;->d:Ljava/util/Set;

    invoke-interface {v1, v14}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v14}, Ljava/net/DatagramSocket;->close()V

    :cond_d
    throw v0

    :goto_11
    const-string v2, ""

    goto/16 :goto_7

    :goto_12
    invoke-virtual {v4}, La/D;->m()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_15

    :cond_e
    invoke-static {v9}, La/I;->f(Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v6, v3, La/A;->a:Ljava/lang/String;

    iget-object v0, v4, La/D;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/A;

    if-nez v0, :cond_f

    const-string v0, "device"

    :goto_13
    move-object v8, v0

    goto :goto_14

    :cond_f
    iget-object v0, v0, La/A;->c:Ljava/lang/String;

    goto :goto_13

    :goto_14
    new-instance v5, La/A;

    invoke-static {v9}, La/I;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v11, 0x0

    const-string v10, "dns"

    invoke-direct/range {v5 .. v11}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v4, v5}, La/D;->e(La/A;)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, v4, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    iget-object v0, v4, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    invoke-interface/range {v16 .. v16}, La/B;->a()V

    :cond_10
    :goto_15
    return-void

    :pswitch_0
    iget-object v0, v1, La/x;->b:La/D;

    iget-object v2, v1, La/x;->d:La/B;

    iget-object v3, v1, La/x;->c:La/A;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v3, La/A;->a:Ljava/lang/String;

    iget-object v4, v0, La/D;->a:La/C;

    iget v6, v0, La/D;->e:I

    iget v7, v0, La/D;->i:I

    iget-wide v9, v0, La/D;->q:J

    iget-object v11, v0, La/D;->l:Ljava/util/Set;

    new-instance v12, La/z;

    invoke-direct {v12, v0}, La/z;-><init>(La/D;)V

    invoke-virtual {v12}, La/z;->getAsBoolean()Z

    move-result v8

    if-eqz v8, :cond_11

    goto :goto_17

    :cond_11
    :try_start_a
    invoke-interface {v4}, La/C;->a()Ljava/net/Socket;

    move-result-object v4

    const/16 v8, 0x157c

    invoke-static/range {v4 .. v12}, La/o;->l(Ljava/net/Socket;Ljava/lang/String;IIIJLjava/util/Set;Ljava/util/function/BooleanSupplier;)Ljava/lang/String;

    move-result-object v4
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_15
    .catch Ljava/lang/SecurityException; {:try_start_a .. :try_end_a} :catch_15

    :goto_16
    move-object v7, v4

    goto :goto_18

    :catch_15
    :goto_17
    const-string v4, ""

    goto :goto_16

    :goto_18
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-virtual {v0}, La/D;->m()Z

    :cond_12
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_13

    invoke-virtual {v0}, La/D;->m()Z

    move-result v4

    if-nez v4, :cond_13

    new-instance v5, La/A;

    iget-object v6, v3, La/A;->a:Ljava/lang/String;

    const-string v9, ""

    const-string v10, "tcp"

    const-string v8, "logger"

    const/4 v11, 0x0

    invoke-direct/range {v5 .. v11}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v5}, La/D;->e(La/A;)Z

    move-result v3

    if-eqz v3, :cond_13

    iget-object v3, v0, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    iget-object v0, v0, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-interface {v2, v3, v0}, La/B;->b(II)V

    :cond_13
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
