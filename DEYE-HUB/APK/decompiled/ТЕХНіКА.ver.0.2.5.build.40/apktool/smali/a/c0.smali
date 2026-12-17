.class public final La/c0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La/E0;
.implements La/B0;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, La/c0;->a:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, La/c0;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static j(Ljava/util/ArrayList;)Ljava/lang/String;
    .locals 5

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x64

    if-gt v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TEHNIKA Android 0.2.5"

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

    check-cast v3, La/D;

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method


# virtual methods
.method public a(JLa/a;La/e;Ljava/util/LinkedHashMap;)V
    .locals 9

    iget-object v0, p0, La/c0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/V;

    const/4 v8, 0x2

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v8}, La/V;-><init>(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public b(La/a;)Z
    .locals 5

    iget-object v0, p0, La/c0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iget-boolean v1, p1, La/a;->c:Z

    const/4 v2, 0x0

    if-nez v1, :cond_1

    iget-object v1, p0, La/c0;->a:Ljava/lang/Object;

    check-cast v1, Lua/tehnika/monitor/MainActivity;

    iget-object v1, v1, Lua/tehnika/monitor/MainActivity;->M:La/a;

    if-ne v1, p1, :cond_1

    invoke-static {v0}, Lua/tehnika/monitor/MainActivity;->d(Landroid/net/ConnectivityManager;)Z

    move-result v0

    iget-object v1, p0, La/c0;->a:Ljava/lang/Object;

    check-cast v1, Lua/tehnika/monitor/MainActivity;

    iget-object v1, v1, Lua/tehnika/monitor/MainActivity;->x:La/W0;

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iget-object v4, p0, La/c0;->a:Ljava/lang/Object;

    check-cast v4, Lua/tehnika/monitor/MainActivity;

    iget-object v4, v4, Lua/tehnika/monitor/MainActivity;->N:La/a;

    if-eqz v0, :cond_1

    if-nez v1, :cond_1

    if-ne p1, v4, :cond_1

    return v3

    :cond_1
    return v2
.end method

.method public c(La/a;Z)Ljava/net/Socket;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, La/c0;->a:Ljava/lang/Object;

    check-cast v2, Lua/tehnika/monitor/MainActivity;

    iget-object v2, v2, Lua/tehnika/monitor/MainActivity;->M:La/a;

    const/4 v3, 0x0

    if-eq v2, v1, :cond_0

    goto :goto_2

    :cond_0
    iget-object v2, v0, La/c0;->a:Ljava/lang/Object;

    check-cast v2, Lua/tehnika/monitor/MainActivity;

    const-string v4, "connectivity"

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/ConnectivityManager;

    iget-object v1, v1, La/a;->a:Ljava/lang/String;

    invoke-static {v1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    new-instance v5, Ljava/util/LinkedHashSet;

    iget-object v2, v2, Lua/tehnika/monitor/MainActivity;->A:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v5, v2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v4}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    if-eqz p2, :cond_1

    const/4 v7, -0x1

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    :goto_0
    invoke-virtual {v5}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v8, v3

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_3

    if-nez v8, :cond_2

    :goto_2
    return-object v3

    :cond_2
    invoke-virtual {v8}, Landroid/net/Network;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object v1

    invoke-virtual {v1}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object v1

    return-object v1

    :cond_3
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/net/Network;

    invoke-virtual {v4, v9}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v10

    const/4 v11, 0x4

    if-nez v10, :cond_4

    invoke-virtual {v2, v9}, Ljava/util/concurrent/CopyOnWriteArraySet;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    goto/16 :goto_a

    :cond_4
    invoke-virtual {v10, v11}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v12

    if-nez v12, :cond_f

    const/4 v12, 0x1

    invoke-virtual {v10, v12}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v10

    if-nez v10, :cond_5

    goto/16 :goto_a

    :cond_5
    invoke-virtual {v4, v9}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v10

    if-eqz v10, :cond_e

    invoke-virtual {v10}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const/4 v13, 0x0

    :goto_3
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-nez v14, :cond_8

    invoke-virtual {v10}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :cond_6
    :goto_4
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_7

    goto/16 :goto_8

    :cond_7
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/net/RouteInfo;

    invoke-virtual {v10, v1}, Landroid/net/RouteInfo;->matches(Ljava/net/InetAddress;)Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-virtual {v10}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v10

    invoke-virtual {v10}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v10

    invoke-static {v13, v10}, Ljava/lang/Math;->max(II)I

    move-result v13

    goto :goto_4

    :cond_8
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/net/LinkAddress;

    invoke-virtual {v14}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v15

    invoke-virtual {v14}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v3

    instance-of v6, v1, Ljava/net/Inet4Address;

    if-eqz v6, :cond_d

    instance-of v6, v15, Ljava/net/Inet4Address;

    if-eqz v6, :cond_d

    if-lez v3, :cond_d

    const/16 v6, 0x20

    if-le v3, v6, :cond_9

    goto :goto_7

    :cond_9
    invoke-virtual {v1}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v6

    invoke-virtual {v15}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v15

    const/4 v0, 0x0

    :goto_5
    if-ge v0, v11, :cond_c

    if-gtz v3, :cond_a

    goto :goto_6

    :cond_a
    const/16 v11, 0x8

    invoke-static {v11, v3}, Ljava/lang/Math;->min(II)I

    move-result v16

    rsub-int/lit8 v11, v16, 0x8

    const/16 v16, 0xff

    shl-int v11, v16, v11

    aget-byte v16, v6, v0

    aget-byte v17, v15, v0

    xor-int v16, v16, v17

    and-int v11, v16, v11

    if-eqz v11, :cond_b

    goto :goto_7

    :cond_b
    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v3, v3, -0x8

    const/4 v11, 0x4

    goto :goto_5

    :cond_c
    :goto_6
    invoke-virtual {v14}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v0

    invoke-static {v13, v0}, Ljava/lang/Math;->max(II)I

    move-result v13

    :cond_d
    :goto_7
    move-object/from16 v0, p0

    const/4 v3, 0x0

    const/4 v11, 0x4

    goto/16 :goto_3

    :cond_e
    const/4 v13, 0x0

    :goto_8
    if-le v13, v7, :cond_f

    move-object/from16 v0, p0

    move-object v8, v9

    move v7, v13

    :goto_9
    const/4 v3, 0x0

    goto/16 :goto_1

    :cond_f
    :goto_a
    move-object/from16 v0, p0

    goto :goto_9
.end method

.method public d(JLa/a;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 10

    iget-object v0, p0, La/c0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/b0;

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p7

    invoke-direct/range {v1 .. v9}, La/b0;-><init>(La/c0;JLa/a;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public e(JLa/a;Z)V
    .locals 7

    iget-object v0, p0, La/c0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/Z;

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, La/Z;-><init>(La/c0;JLa/a;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public f(JLa/a;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    iget-object v0, p0, La/c0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/V;

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, La/V;-><init>(La/c0;JLa/a;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public g(JLa/a;La/M0;La/K0;Ljava/util/LinkedHashMap;J)V
    .locals 17

    move-object/from16 v1, p0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    iget-object v0, v1, La/c0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    iget-object v3, v2, La/H0;->k:Ljava/net/Socket;

    move-wide/from16 v4, p1

    move-object/from16 v6, p3

    invoke-virtual {v2, v4, v5, v6}, La/H0;->b(JLa/a;)Z

    move-result v2

    const/4 v7, 0x0

    if-eqz v2, :cond_0

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/net/Socket;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v3}, Ljava/net/Socket;->getLocalAddress()Ljava/net/InetAddress;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v7

    :goto_0
    if-eqz v2, :cond_9

    invoke-virtual {v2}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_5

    :cond_1
    :try_start_0
    const-string v8, "connectivity"

    invoke-virtual {v0, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v8

    if-nez v8, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v0, v8}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v7

    :goto_1
    if-eqz v7, :cond_9

    const/4 v9, 0x4

    invoke-virtual {v7, v9}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v7

    if-nez v7, :cond_3

    goto :goto_5

    :cond_3
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v7

    array-length v9, v7

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_2
    if-lt v12, v9, :cond_4

    move v12, v13

    goto :goto_6

    :cond_4
    aget-object v14, v7, v12

    invoke-virtual {v0, v14}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v15

    if-nez v15, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {v15}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :cond_6
    :goto_3
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-nez v16, :cond_7

    :goto_4
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_7
    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Landroid/net/LinkAddress;

    invoke-virtual/range {v16 .. v16}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v14, v8}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v3, :cond_8

    goto :goto_5

    :cond_8
    const/4 v13, 0x1

    goto :goto_3

    :catch_0
    :cond_9
    :goto_5
    const/4 v12, 0x0

    :goto_6
    iget-object v0, v1, La/c0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v13, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v0, La/a0;

    move-object/from16 v7, p6

    move-wide/from16 v8, p7

    move-wide v2, v4

    move-object v4, v6

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    invoke-direct/range {v0 .. v12}, La/a0;-><init>(La/c0;JLa/a;La/M0;La/K0;Ljava/util/LinkedHashMap;JJZ)V

    invoke-virtual {v13, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public h()Ljava/net/Socket;
    .locals 4

    iget-object v0, p0, La/c0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->N:La/a;

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->x:La/W0;

    invoke-virtual {v0, v1, v2, v3}, Lua/tehnika/monitor/MainActivity;->R(La/a;La/a;La/W0;)Ljava/net/Socket;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized i(La/D;)V
    .locals 2

    monitor-enter p0

    if-eqz p1, :cond_2

    :try_start_0
    iget-object v0, p0, La/c0;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekLast()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, La/c0;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/16 v1, 0x64

    if-ne v0, v1, :cond_1

    iget-object v0, p0, La/c0;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v0, p0, La/c0;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V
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

    :cond_2
    :goto_2
    monitor-exit p0

    return-void
.end method
