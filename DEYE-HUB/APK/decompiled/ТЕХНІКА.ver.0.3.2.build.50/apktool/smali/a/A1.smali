.class public final La/A1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field public static final f:[Ljava/lang/String;


# instance fields
.field public final a:La/B0;

.field public final b:J

.field public volatile c:Ljava/net/DatagramSocket;

.field public volatile d:Z

.field public e:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "WIFIKIT-214028-READ"

    const-string v1, "HF-A11ASSISTHREAD"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/A1;->f:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(La/B0;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x29

    iput v0, p0, La/A1;->e:I

    iput-object p1, p0, La/A1;->a:La/B0;

    const/16 p1, 0x7d0

    int-to-long v0, p1

    const-wide/32 v2, 0xf4240

    mul-long/2addr v0, v2

    iput-wide v0, p0, La/A1;->b:J

    return-void
.end method


# virtual methods
.method public final a(La/y;La/f0;)Ljava/lang/String;
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    const/4 v3, 0x0

    if-eqz v0, :cond_14

    iget-boolean v4, v0, La/y;->c:Z

    if-nez v4, :cond_14

    iget-object v4, v0, La/y;->a:Ljava/lang/String;

    invoke-virtual {v2, v4}, La/f0;->a(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_14

    iget-boolean v4, v1, La/A1;->d:Z

    if-eqz v4, :cond_0

    goto/16 :goto_9

    :cond_0
    iget-object v4, v1, La/A1;->a:La/B0;

    iget-object v4, v4, La/B0;->a:La/W1;

    invoke-virtual {v4}, La/W1;->g()Ljava/net/DatagramSocket;

    move-result-object v4

    iput-object v4, v1, La/A1;->c:Ljava/net/DatagramSocket;

    :try_start_0
    iget-boolean v5, v1, La/A1;->d:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v0, v1, La/A1;->c:Ljava/net/DatagramSocket;

    if-ne v0, v4, :cond_14

    iput-object v3, v1, La/A1;->c:Ljava/net/DatagramSocket;

    return-object v3

    :cond_1
    const/4 v5, 0x1

    :try_start_1
    invoke-virtual {v4, v5}, Ljava/net/DatagramSocket;->setBroadcast(Z)V

    const/16 v6, 0xc8

    invoke-virtual {v4, v6}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    invoke-virtual {v4}, Ljava/net/DatagramSocket;->isBound()Z

    move-result v6

    const/4 v7, 0x0

    if-nez v6, :cond_2

    new-instance v6, Ljava/net/InetSocketAddress;

    invoke-direct {v6, v7}, Ljava/net/InetSocketAddress;-><init>(I)V

    invoke-virtual {v4, v6}, Ljava/net/DatagramSocket;->bind(Ljava/net/SocketAddress;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_8

    :cond_2
    :goto_0
    iget-object v6, v2, La/f0;->c:Ljava/lang/String;

    iget-object v8, v0, La/y;->a:Ljava/lang/String;

    filled-new-array {v6, v8}, [Ljava/lang/String;

    move-result-object v6

    move v8, v7

    :goto_1
    const v9, 0xbf03

    const/4 v10, 0x2

    if-lt v8, v10, :cond_10

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    iget-wide v10, v1, La/A1;->b:J

    add-long/2addr v6, v10

    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    move-object v10, v3

    :goto_2
    iget-boolean v11, v1, La/A1;->d:Z

    if-nez v11, :cond_a

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    cmp-long v11, v11, v6

    if-ltz v11, :cond_3

    goto/16 :goto_6

    :cond_3
    const/16 v11, 0x400

    new-array v12, v11, [B

    new-instance v13, Ljava/net/DatagramPacket;

    invoke-direct {v13, v12, v11}, Ljava/net/DatagramPacket;-><init>([BI)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v4, v13}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v13}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v11

    invoke-virtual {v11}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v13}, Ljava/net/DatagramPacket;->getPort()I

    move-result v12

    if-ne v12, v9, :cond_4

    invoke-virtual {v2, v11}, La/f0;->a(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_5

    :catch_0
    :cond_4
    move/from16 v16, v5

    goto :goto_5

    :cond_5
    new-instance v12, Ljava/lang/String;

    invoke-virtual {v13}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v14

    invoke-virtual {v13}, Ljava/net/DatagramPacket;->getOffset()I

    move-result v15

    invoke-virtual {v13}, Ljava/net/DatagramPacket;->getLength()I

    move-result v13

    move/from16 v16, v5

    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v12, v14, v15, v13, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-static {v12, v11}, La/L;->t(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_6

    goto :goto_5

    :cond_6
    aget-object v5, v5, v16

    invoke-virtual {v0}, La/y;->d()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/16 v12, 0x2b

    if-eqz v5, :cond_8

    if-eqz v10, :cond_7

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    iput v12, v1, La/A1;->e:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v0, v1, La/A1;->c:Ljava/net/DatagramSocket;

    if-ne v0, v4, :cond_14

    :goto_3
    iput-object v3, v1, La/A1;->c:Ljava/net/DatagramSocket;

    goto/16 :goto_9

    :cond_7
    move-object v10, v11

    goto :goto_4

    :cond_8
    :try_start_4
    invoke-virtual {v8, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :goto_4
    if-eqz v10, :cond_9

    invoke-virtual {v8, v10}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    iput v12, v1, La/A1;->e:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v0, v1, La/A1;->c:Ljava/net/DatagramSocket;

    if-ne v0, v4, :cond_14

    goto :goto_3

    :cond_9
    :goto_5
    move/from16 v5, v16

    goto/16 :goto_2

    :cond_a
    :goto_6
    :try_start_5
    iget-boolean v2, v1, La/A1;->d:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v2, :cond_b

    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v0, v1, La/A1;->c:Ljava/net/DatagramSocket;

    if-ne v0, v4, :cond_14

    goto :goto_3

    :cond_b
    if-nez v10, :cond_d

    :try_start_6
    iget-object v0, v0, La/y;->a:Ljava/lang/String;

    invoke-virtual {v8, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x2c

    iput v0, v1, La/A1;->e:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :cond_c
    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v0, v1, La/A1;->c:Ljava/net/DatagramSocket;

    if-ne v0, v4, :cond_14

    goto :goto_3

    :cond_d
    :try_start_7
    iget-object v0, v0, La/y;->a:Ljava/lang/String;

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/16 v0, 0x2a

    iput v0, v1, La/A1;->e:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v0, v1, La/A1;->c:Ljava/net/DatagramSocket;

    if-ne v0, v4, :cond_14

    goto :goto_3

    :cond_e
    const/16 v0, 0x2d

    :try_start_8
    iput v0, v1, La/A1;->e:I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v0, v1, La/A1;->c:Ljava/net/DatagramSocket;

    if-ne v0, v4, :cond_f

    iput-object v3, v1, La/A1;->c:Ljava/net/DatagramSocket;

    :cond_f
    return-object v10

    :cond_10
    move/from16 v16, v5

    :try_start_9
    aget-object v5, v6, v8

    sget-object v11, La/A1;->f:[Ljava/lang/String;

    move v12, v7

    :goto_7
    if-lt v12, v10, :cond_11

    add-int/lit8 v8, v8, 0x1

    move/from16 v5, v16

    goto/16 :goto_1

    :cond_11
    aget-object v13, v11, v12

    iget-boolean v14, v1, La/A1;->d:Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    if-eqz v14, :cond_12

    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v0, v1, La/A1;->c:Ljava/net/DatagramSocket;

    if-ne v0, v4, :cond_14

    iput-object v3, v1, La/A1;->c:Ljava/net/DatagramSocket;

    return-object v3

    :cond_12
    :try_start_a
    sget-object v14, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v13, v14}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v13

    new-instance v14, Ljava/net/DatagramPacket;

    array-length v15, v13

    invoke-static {v5}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v7

    invoke-direct {v14, v13, v15, v7, v9}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v4, v14}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    add-int/lit8 v12, v12, 0x1

    const/4 v7, 0x0

    goto :goto_7

    :goto_8
    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v2, v1, La/A1;->c:Ljava/net/DatagramSocket;

    if-ne v2, v4, :cond_13

    iput-object v3, v1, La/A1;->c:Ljava/net/DatagramSocket;

    :cond_13
    throw v0

    :cond_14
    :goto_9
    return-object v3
.end method

.method public final close()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, La/A1;->d:Z

    iget-object v0, p0, La/A1;->c:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    :cond_0
    return-void
.end method
