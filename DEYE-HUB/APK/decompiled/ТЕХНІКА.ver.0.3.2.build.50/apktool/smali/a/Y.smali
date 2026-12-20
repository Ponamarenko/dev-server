.class public final synthetic La/Y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/e0;

.field public final synthetic c:La/b0;

.field public final synthetic d:La/c0;


# direct methods
.method public synthetic constructor <init>(La/e0;La/b0;La/c0;I)V
    .locals 0

    iput p4, p0, La/Y;->a:I

    iput-object p1, p0, La/Y;->b:La/e0;

    iput-object p2, p0, La/Y;->c:La/b0;

    iput-object p3, p0, La/Y;->d:La/c0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 23

    move-object/from16 v1, p0

    iget v0, v1, La/Y;->a:I

    iget-object v2, v1, La/Y;->b:La/e0;

    packed-switch v0, :pswitch_data_0

    iget-object v3, v1, La/Y;->c:La/b0;

    iget-object v4, v1, La/Y;->d:La/c0;

    invoke-virtual {v2}, La/e0;->s()Z

    move-result v0

    if-nez v0, :cond_10

    iget-boolean v0, v2, La/e0;->H:Z

    if-eqz v0, :cond_0

    const-string v0, "possible"

    iget-object v5, v3, La/b0;->c:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_14

    :cond_0
    iget-object v5, v2, La/e0;->F:La/m0;

    iget-object v6, v3, La/b0;->a:Ljava/lang/String;

    const-string v7, " server="

    const-string v8, "DNS PTR IP="

    iget-object v9, v5, La/m0;->b:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v0, 0x0

    :goto_0
    if-lt v0, v10, :cond_2

    :cond_1
    :goto_1
    move-object v15, v2

    goto/16 :goto_10

    :cond_2
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v13, v0, 0x1

    check-cast v12, Ljava/net/InetSocketAddress;

    iget-object v0, v5, La/m0;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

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

    invoke-static {v6, v0}, La/m0;->e(Ljava/lang/String;I)[B

    move-result-object v15

    iget-object v11, v5, La/m0;->a:La/d0;

    if-nez v11, :cond_4

    new-instance v11, Ljava/net/DatagramSocket;

    invoke-direct {v11, v14}, Ljava/net/DatagramSocket;-><init>(Ljava/net/SocketAddress;)V

    :goto_2
    move-object v14, v11

    goto :goto_6

    :catchall_0
    move-exception v0

    goto/16 :goto_f

    :catch_0
    move-exception v0

    :goto_3
    move-object v15, v2

    move-object/from16 v17, v9

    :goto_4
    move/from16 v18, v10

    :goto_5
    const/4 v10, 0x0

    goto/16 :goto_e

    :catch_1
    move-exception v0

    goto :goto_3

    :catch_2
    move-exception v0

    goto :goto_3

    :cond_4
    invoke-interface {v11}, La/d0;->m()Ljava/net/DatagramSocket;

    move-result-object v11

    goto :goto_2

    :goto_6
    iget-object v11, v5, La/m0;->d:Ljava/util/Set;

    invoke-interface {v11, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v11, v5, La/m0;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v11}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v11
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v11, :cond_5

    iget-object v0, v5, La/m0;->d:Ljava/util/Set;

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

    move-object/from16 v17, v9

    :try_start_2
    const-string v9, "0.0.0.0"
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_11
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_10
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_f
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move/from16 v18, v10

    const/4 v10, 0x0

    :try_start_3
    invoke-direct {v11, v9, v10}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_d
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_c
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-virtual {v14, v11}, Ljava/net/DatagramSocket;->bind(Ljava/net/SocketAddress;)V

    invoke-virtual {v14, v12}, Ljava/net/DatagramSocket;->connect(Ljava/net/SocketAddress;)V

    iget v9, v5, La/m0;->c:I

    invoke-virtual {v14, v9}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    new-instance v9, Ljava/net/DatagramPacket;

    array-length v10, v15

    invoke-direct {v9, v15, v10}, Ljava/net/DatagramPacket;-><init>([BI)V

    invoke-virtual {v14, v9}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    sget-object v11, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget v15, v5, La/m0;->c:I

    move-wide/from16 v19, v9

    int-to-long v9, v15

    invoke-virtual {v11, v9, v10}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v9

    add-long v9, v19, v9

    const/4 v11, 0x0

    :goto_7
    const/4 v15, 0x4

    if-lt v11, v15, :cond_6

    :goto_8
    move-object v15, v2

    const/4 v10, 0x0

    goto/16 :goto_a

    :cond_6
    sget-object v15, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v19

    move-wide/from16 v21, v9

    sub-long v9, v21, v19

    invoke-virtual {v15, v9, v10}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v9
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_a
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_9
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const-wide/16 v19, 0x0

    cmp-long v15, v9, v19

    if-gtz v15, :cond_7

    goto :goto_8

    :cond_7
    move-object v15, v2

    const-wide/16 v1, 0x1

    :try_start_5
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

    invoke-static {v1, v6, v0}, La/m0;->a([BLjava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v9
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_7
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_5} :catch_6
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-nez v9, :cond_8

    iget-object v0, v5, La/m0;->d:Ljava/util/Set;

    invoke-interface {v0, v14}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v14}, Ljava/net/DatagramSocket;->close()V

    :goto_9
    move-object v9, v2

    goto/16 :goto_11

    :cond_8
    :try_start_6
    array-length v2, v1
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_6} :catch_7
    .catch Ljava/lang/SecurityException; {:try_start_6 .. :try_end_6} :catch_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    const/16 v9, 0xc

    if-lt v2, v9, :cond_a

    const/4 v10, 0x0

    :try_start_7
    invoke-static {v1, v10}, La/m0;->g([BI)I

    move-result v2

    if-ne v2, v0, :cond_b

    iget-object v0, v5, La/m0;->e:Ljava/util/function/Consumer;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, " no usable name; rcode="

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x2

    invoke-static {v1, v9}, La/m0;->g([BI)I

    move-result v1

    and-int/lit8 v1, v1, 0xf

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_7} :catch_4
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :goto_a
    iget-object v0, v5, La/m0;->d:Ljava/util/Set;

    invoke-interface {v0, v14}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v14}, Ljava/net/DatagramSocket;->close()V

    :cond_9
    move-object/from16 v1, p0

    move v0, v13

    move-object v2, v15

    move-object/from16 v9, v17

    move/from16 v10, v18

    goto/16 :goto_0

    :catch_3
    move-exception v0

    goto :goto_e

    :catch_4
    move-exception v0

    goto :goto_e

    :catch_5
    move-exception v0

    goto :goto_e

    :cond_a
    const/4 v10, 0x0

    :cond_b
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, p0

    move-object v2, v15

    move-wide/from16 v9, v21

    goto/16 :goto_7

    :catch_6
    move-exception v0

    goto/16 :goto_5

    :catch_7
    move-exception v0

    goto/16 :goto_5

    :catch_8
    move-exception v0

    goto/16 :goto_5

    :catch_9
    move-exception v0

    :goto_b
    move-object v15, v2

    goto/16 :goto_5

    :catch_a
    move-exception v0

    goto :goto_b

    :catch_b
    move-exception v0

    goto :goto_b

    :catch_c
    move-exception v0

    :goto_c
    move-object v15, v2

    goto :goto_e

    :catch_d
    move-exception v0

    goto :goto_c

    :catch_e
    move-exception v0

    goto :goto_c

    :catch_f
    move-exception v0

    :goto_d
    move-object v15, v2

    goto/16 :goto_4

    :catch_10
    move-exception v0

    goto :goto_d

    :catch_11
    move-exception v0

    goto :goto_d

    :goto_e
    :try_start_8
    iget-object v1, v5, La/m0;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_c

    iget-object v1, v5, La/m0;->e:Ljava/util/function/Consumer;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, " error="

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ": "

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :cond_c
    if-eqz v14, :cond_9

    goto :goto_a

    :goto_f
    if-eqz v14, :cond_d

    iget-object v1, v5, La/m0;->d:Ljava/util/Set;

    invoke-interface {v1, v14}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v14}, Ljava/net/DatagramSocket;->close()V

    :cond_d
    throw v0

    :goto_10
    const-string v2, ""

    goto/16 :goto_9

    :goto_11
    invoke-virtual {v15}, La/e0;->s()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_14

    :cond_e
    invoke-static {v9}, La/m0;->f(Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v6, v3, La/b0;->a:Ljava/lang/String;

    iget-object v0, v15, La/e0;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/b0;

    if-nez v0, :cond_f

    const-string v0, "device"

    :goto_12
    move-object v8, v0

    goto :goto_13

    :cond_f
    iget-object v0, v0, La/b0;->c:Ljava/lang/String;

    goto :goto_12

    :goto_13
    new-instance v5, La/b0;

    invoke-static {v9}, La/m0;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v11, 0x0

    const-string v10, "dns"

    invoke-direct/range {v5 .. v11}, La/b0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v15, v5}, La/e0;->g(La/b0;)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, v15, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    iget-object v0, v15, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-interface {v4, v0}, La/c0;->a(I)V

    :cond_10
    :goto_14
    return-void

    :pswitch_0
    iget-object v0, v1, La/Y;->c:La/b0;

    iget-object v8, v1, La/Y;->d:La/c0;

    iget-boolean v3, v2, La/e0;->H:Z

    if-eqz v3, :cond_15

    iget-object v3, v0, La/b0;->a:Ljava/lang/String;

    invoke-virtual {v2}, La/e0;->s()Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, v2, La/e0;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/b0;

    invoke-virtual {v0}, La/b0;->a()Z

    move-result v0

    if-eqz v0, :cond_11

    goto/16 :goto_1c

    :cond_11
    const/4 v4, 0x0

    :try_start_9
    iget-object v0, v2, La/e0;->a:La/d0;

    invoke-interface {v0, v3}, La/d0;->l(Ljava/lang/String;)Ljava/net/Socket;

    move-result-object v4

    iget-object v0, v2, La/e0;->l:Ljava/util/Set;

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, La/e0;->s()Z

    move-result v0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_13
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_9} :catch_12
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    if-eqz v0, :cond_13

    if-eqz v4, :cond_18

    :cond_12
    :goto_15
    iget-object v0, v2, La/e0;->l:Ljava/util/Set;

    invoke-interface {v0, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_a
    invoke-virtual {v4}, Ljava/net/Socket;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_18

    goto/16 :goto_1c

    :cond_13
    :try_start_b
    new-instance v0, Ljava/net/InetSocketAddress;

    iget v5, v2, La/e0;->e:I

    invoke-direct {v0, v3, v5}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    iget v5, v2, La/e0;->i:I

    const/16 v6, 0x1f4

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {v4, v0, v5}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    iget-wide v5, v2, La/e0;->q:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v11, 0xf3c

    invoke-virtual {v0, v11, v12}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v11

    add-long/2addr v9, v11

    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    const/4 v7, 0x1

    invoke-virtual/range {v2 .. v7}, La/e0;->i(Ljava/lang/String;Ljava/net/Socket;JZ)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {v2}, La/e0;->s()Z

    move-result v0

    if-nez v0, :cond_12

    new-instance v9, La/b0;

    const-string v12, "logger"

    const-string v13, ""

    const-string v14, "tcp"

    iget v15, v2, La/e0;->e:I
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_13
    .catch Ljava/lang/SecurityException; {:try_start_b .. :try_end_b} :catch_12
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    move-object v10, v3

    :try_start_c
    invoke-direct/range {v9 .. v15}, La/b0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_15
    .catch Ljava/lang/SecurityException; {:try_start_c .. :try_end_c} :catch_14
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    move-object v3, v10

    :try_start_d
    invoke-virtual {v2, v9}, La/e0;->g(La/b0;)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, v2, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget-object v5, v2, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-interface {v8, v0, v5}, La/c0;->b(II)V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_13
    .catch Ljava/lang/SecurityException; {:try_start_d .. :try_end_d} :catch_12
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    goto :goto_15

    :catchall_1
    move-exception v0

    goto :goto_18

    :catch_12
    move-exception v0

    goto :goto_17

    :catch_13
    move-exception v0

    goto :goto_17

    :catch_14
    move-exception v0

    :goto_16
    move-object v3, v10

    goto :goto_17

    :catch_15
    move-exception v0

    goto :goto_16

    :goto_17
    :try_start_e
    iget-object v5, v2, La/e0;->J:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0}, La/k0;->d(Ljava/lang/Exception;)I

    move-result v0

    invoke-static {v0}, La/g0;->b(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    if-eqz v4, :cond_18

    goto :goto_15

    :goto_18
    if-eqz v4, :cond_14

    iget-object v2, v2, La/e0;->l:Ljava/util/Set;

    invoke-interface {v2, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_f
    invoke-virtual {v4}, Ljava/net/Socket;->close()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_16

    :catch_16
    :cond_14
    throw v0

    :cond_15
    iget-object v10, v0, La/b0;->a:Ljava/lang/String;

    iget-object v3, v2, La/e0;->a:La/d0;

    iget v11, v2, La/e0;->e:I

    iget v12, v2, La/e0;->i:I

    iget-wide v14, v2, La/e0;->q:J

    iget-object v4, v2, La/e0;->l:Ljava/util/Set;

    new-instance v5, La/a0;

    const/4 v6, 0x0

    invoke-direct {v5, v2, v6}, La/a0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v2}, La/e0;->s()Z

    move-result v6

    if-eqz v6, :cond_16

    goto :goto_1a

    :cond_16
    :try_start_10
    invoke-interface {v3, v10}, La/d0;->l(Ljava/lang/String;)Ljava/net/Socket;

    move-result-object v9

    const/16 v13, 0x157c

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    invoke-static/range {v9 .. v17}, La/L;->m(Ljava/net/Socket;Ljava/lang/String;IIIJLjava/util/Set;Ljava/util/function/BooleanSupplier;)Ljava/lang/String;

    move-result-object v3
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_17
    .catch Ljava/lang/SecurityException; {:try_start_10 .. :try_end_10} :catch_17

    :goto_19
    move-object v11, v3

    goto :goto_1b

    :catch_17
    :goto_1a
    const-string v3, ""

    goto :goto_19

    :goto_1b
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-virtual {v2}, La/e0;->s()Z

    :cond_17
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_18

    invoke-virtual {v2}, La/e0;->s()Z

    move-result v3

    if-nez v3, :cond_18

    new-instance v9, La/b0;

    iget-object v10, v0, La/b0;->a:Ljava/lang/String;

    const-string v13, ""

    const-string v14, "tcp"

    const-string v12, "logger"

    const/4 v15, 0x0

    invoke-direct/range {v9 .. v15}, La/b0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v2, v9}, La/e0;->g(La/b0;)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, v2, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget-object v2, v2, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-interface {v8, v0, v2}, La/c0;->b(II)V

    :catch_18
    :cond_18
    :goto_1c
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
