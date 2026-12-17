.class public final La/Z0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field public static final e:[Ljava/lang/String;


# instance fields
.field public final a:La/b0;

.field public final b:J

.field public volatile c:Ljava/net/DatagramSocket;

.field public volatile d:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "WIFIKIT-214028-READ"

    const-string v1, "HF-A11ASSISTHREAD"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/Z0;->e:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(La/b0;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/Z0;->a:La/b0;

    const/16 p1, 0x7d0

    int-to-long v0, p1

    const-wide/32 v2, 0xf4240

    mul-long/2addr v0, v2

    iput-wide v0, p0, La/Z0;->b:J

    return-void
.end method


# virtual methods
.method public final a(La/a;La/E;)Ljava/lang/String;
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    const/4 v3, 0x0

    if-eqz v0, :cond_10

    iget-boolean v4, v0, La/a;->c:Z

    if-nez v4, :cond_10

    iget-object v4, v0, La/a;->a:Ljava/lang/String;

    invoke-virtual {v2, v4}, La/E;->a(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_10

    iget-boolean v4, v1, La/Z0;->d:Z

    if-eqz v4, :cond_0

    goto/16 :goto_8

    :cond_0
    iget-object v4, v1, La/Z0;->a:La/b0;

    iget-object v4, v4, La/b0;->a:La/i1;

    invoke-virtual {v4}, La/i1;->f()Ljava/net/DatagramSocket;

    move-result-object v4

    iput-object v4, v1, La/Z0;->c:Ljava/net/DatagramSocket;

    :try_start_0
    iget-boolean v5, v1, La/Z0;->d:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v0, v1, La/Z0;->c:Ljava/net/DatagramSocket;

    if-ne v0, v4, :cond_10

    iput-object v3, v1, La/Z0;->c:Ljava/net/DatagramSocket;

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

    goto/16 :goto_7

    :cond_2
    :goto_0
    iget-object v6, v2, La/E;->c:Ljava/lang/String;

    iget-object v8, v0, La/a;->a:Ljava/lang/String;

    filled-new-array {v6, v8}, [Ljava/lang/String;

    move-result-object v6

    move v8, v7

    :goto_1
    const v9, 0xbf03

    const/4 v10, 0x2

    if-lt v8, v10, :cond_c

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    iget-wide v10, v1, La/Z0;->b:J

    add-long/2addr v6, v10

    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    :catch_0
    :cond_3
    :goto_2
    iget-boolean v10, v1, La/Z0;->d:Z

    if-nez v10, :cond_7

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    cmp-long v10, v10, v6

    if-ltz v10, :cond_4

    goto :goto_4

    :cond_4
    const/16 v10, 0x400

    new-array v11, v10, [B

    new-instance v12, Ljava/net/DatagramPacket;

    invoke-direct {v12, v11, v10}, Ljava/net/DatagramPacket;-><init>([BI)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v4, v12}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v12}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v10

    invoke-virtual {v10}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12}, Ljava/net/DatagramPacket;->getPort()I

    move-result v11

    if-ne v11, v9, :cond_3

    invoke-virtual {v2, v10}, La/E;->a(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_5

    goto :goto_2

    :cond_5
    new-instance v11, Ljava/lang/String;

    invoke-virtual {v12}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v13

    invoke-virtual {v12}, Ljava/net/DatagramPacket;->getOffset()I

    move-result v14

    invoke-virtual {v12}, Ljava/net/DatagramPacket;->getLength()I

    move-result v12

    sget-object v15, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v11, v13, v14, v12, v15}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-static {v11, v10}, La/o;->s(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_6

    aget-object v11, v11, v5

    invoke-virtual {v0}, La/a;->d()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-virtual {v8, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_6
    invoke-virtual {v8}, Ljava/util/HashSet;->size()I

    move-result v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-le v10, v5, :cond_3

    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v0, v1, La/Z0;->c:Ljava/net/DatagramSocket;

    if-ne v0, v4, :cond_10

    :goto_3
    iput-object v3, v1, La/Z0;->c:Ljava/net/DatagramSocket;

    goto/16 :goto_8

    :cond_7
    :goto_4
    :try_start_4
    iget-boolean v2, v1, La/Z0;->d:Z

    if-nez v2, :cond_b

    invoke-virtual {v8}, Ljava/util/HashSet;->size()I

    move-result v2

    if-eq v2, v5, :cond_8

    goto :goto_5

    :cond_8
    invoke-virtual {v8}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v0, v0, La/a;->a:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v0, :cond_9

    move-object v2, v3

    :cond_9
    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v0, v1, La/Z0;->c:Ljava/net/DatagramSocket;

    if-ne v0, v4, :cond_a

    iput-object v3, v1, La/Z0;->c:Ljava/net/DatagramSocket;

    :cond_a
    return-object v2

    :cond_b
    :goto_5
    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v0, v1, La/Z0;->c:Ljava/net/DatagramSocket;

    if-ne v0, v4, :cond_10

    goto :goto_3

    :cond_c
    :try_start_5
    aget-object v11, v6, v8

    sget-object v12, La/Z0;->e:[Ljava/lang/String;

    move v13, v7

    :goto_6
    if-lt v13, v10, :cond_d

    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    :cond_d
    aget-object v14, v12, v13

    iget-boolean v15, v1, La/Z0;->d:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v15, :cond_e

    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v0, v1, La/Z0;->c:Ljava/net/DatagramSocket;

    if-ne v0, v4, :cond_10

    iput-object v3, v1, La/Z0;->c:Ljava/net/DatagramSocket;

    return-object v3

    :cond_e
    :try_start_6
    sget-object v15, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v14, v15}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v14

    new-instance v15, Ljava/net/DatagramPacket;

    array-length v5, v14

    invoke-static {v11}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v7

    invoke-direct {v15, v14, v5, v7, v9}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v4, v15}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    add-int/lit8 v13, v13, 0x1

    const/4 v5, 0x1

    const/4 v7, 0x0

    goto :goto_6

    :goto_7
    invoke-virtual {v4}, Ljava/net/DatagramSocket;->close()V

    iget-object v2, v1, La/Z0;->c:Ljava/net/DatagramSocket;

    if-ne v2, v4, :cond_f

    iput-object v3, v1, La/Z0;->c:Ljava/net/DatagramSocket;

    :cond_f
    throw v0

    :cond_10
    :goto_8
    return-object v3
.end method

.method public final close()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, La/Z0;->d:Z

    iget-object v0, p0, La/Z0;->c:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    :cond_0
    return-void
.end method
