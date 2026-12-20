.class public final La/F0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La/j1;
.implements La/h1;
.implements La/d0;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, La/F0;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(JLa/y;La/B;Ljava/util/LinkedHashMap;)V
    .locals 9

    iget-object v0, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/G0;

    const/4 v8, 0x0

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v8}, La/G0;-><init>(La/F0;JLa/y;Ljava/lang/Object;Ljava/io/Serializable;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public b(La/y;)Z
    .locals 5

    iget-object v0, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iget-boolean v1, p1, La/y;->c:Z

    const/4 v2, 0x0

    if-nez v1, :cond_1

    iget-object v1, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v1, Lua/tehnika/monitor/MainActivity;

    iget-object v1, v1, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-ne v1, p1, :cond_1

    invoke-static {v0}, Lua/tehnika/monitor/MainActivity;->l(Landroid/net/ConnectivityManager;)Z

    move-result v0

    iget-object v1, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v1, Lua/tehnika/monitor/MainActivity;

    iget-object v1, v1, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iget-object v4, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v4, Lua/tehnika/monitor/MainActivity;

    iget-object v4, v4, Lua/tehnika/monitor/MainActivity;->Y:La/y;

    if-eqz v0, :cond_1

    if-nez v1, :cond_1

    if-ne p1, v4, :cond_1

    return v3

    :cond_1
    return v2
.end method

.method public c(La/y;Z)Ljava/net/Socket;
    .locals 1

    iget-object v0, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eq v0, p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget-object v0, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    invoke-static {v0, p1, p2}, Lua/tehnika/monitor/MainActivity;->e(Lua/tehnika/monitor/MainActivity;La/y;Z)Ljava/net/Socket;

    move-result-object p1

    return-object p1
.end method

.method public d(JLa/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 10

    iget-object v0, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/J0;

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p7

    invoke-direct/range {v1 .. v9}, La/J0;-><init>(La/F0;JLa/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public f(JLa/y;Z)V
    .locals 7

    iget-object v0, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/I0;

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, La/I0;-><init>(La/F0;JLa/y;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public g()J
    .locals 2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public h(JLa/y;La/i0;)V
    .locals 8

    iget-object v0, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/A0;

    const/4 v7, 0x1

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v7}, La/A0;-><init>(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public i(JLa/y;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    iget-object v0, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/G0;

    const/4 v8, 0x1

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v8}, La/G0;-><init>(La/F0;JLa/y;Ljava/lang/Object;Ljava/io/Serializable;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public j(La/h0;)Ljava/net/Socket;
    .locals 4

    iget-object v0, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iget-object v2, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v2, Lua/tehnika/monitor/MainActivity;

    iget-object v2, v2, Lua/tehnika/monitor/MainActivity;->Y:La/y;

    iget-object v3, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v3, Lua/tehnika/monitor/MainActivity;

    iget-object v3, v3, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    invoke-static {v0, v1, v2, v3, p1}, Lua/tehnika/monitor/MainActivity;->b(Lua/tehnika/monitor/MainActivity;La/y;La/y;La/V1;La/h0;)Ljava/net/Socket;

    move-result-object p1

    return-object p1
.end method

.method public k(JLa/y;La/s1;La/q1;Ljava/util/LinkedHashMap;J)V
    .locals 17

    move-object/from16 v1, p0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    iget-object v0, v1, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    iget-object v3, v2, La/m1;->t:Ljava/net/Socket;

    move-wide/from16 v4, p1

    move-object/from16 v6, p3

    invoke-virtual {v2, v4, v5, v6}, La/m1;->b(JLa/y;)Z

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
    iget-object v0, v1, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v13, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v0, La/H0;

    move-object/from16 v7, p4

    move-wide/from16 v8, p7

    move-wide v2, v4

    move-object v4, v6

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    invoke-direct/range {v0 .. v12}, La/H0;-><init>(La/F0;JLa/y;La/q1;Ljava/util/LinkedHashMap;La/s1;JJZ)V

    invoke-virtual {v13, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public l(Ljava/lang/String;)Ljava/net/Socket;
    .locals 1

    iget-object v0, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, La/W1;

    invoke-virtual {v0, p1}, La/W1;->f(Ljava/lang/String;)Ljava/net/Socket;

    move-result-object p1

    return-object p1
.end method

.method public m()Ljava/net/DatagramSocket;
    .locals 1

    iget-object v0, p0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, La/W1;

    invoke-virtual {v0}, La/W1;->g()Ljava/net/DatagramSocket;

    move-result-object v0

    return-object v0
.end method
