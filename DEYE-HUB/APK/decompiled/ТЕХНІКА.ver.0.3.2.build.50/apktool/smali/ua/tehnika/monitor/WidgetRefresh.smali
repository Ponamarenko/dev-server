.class public final Lua/tehnika/monitor/WidgetRefresh;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/concurrent/ScheduledExecutorService;

.field public static final b:Ljava/util/concurrent/ExecutorService;

.field public static volatile c:La/S1;

.field public static final d:Ljava/util/Set;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    sput-object v0, Lua/tehnika/monitor/WidgetRefresh;->a:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lua/tehnika/monitor/WidgetRefresh;->b:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lua/tehnika/monitor/WidgetRefresh;->d:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;La/y;)La/s1;
    .locals 17

    move-object/from16 v0, p1

    const-string v1, "connectivity"

    move-object/from16 v2, p0

    invoke-virtual {v2, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move-object v4, v3

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v2}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v4

    :goto_0
    if-eqz v2, :cond_2

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_2
    :goto_1
    const/4 v5, 0x4

    const/4 v6, 0x1

    if-eqz v4, :cond_3

    invoke-virtual {v4, v5}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v4

    if-eqz v4, :cond_3

    new-instance v3, La/s1;

    invoke-virtual {v1, v2}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v1

    invoke-direct {v3, v0, v2, v6, v1}, La/s1;-><init>(La/y;Landroid/net/Network;ZLandroid/net/LinkProperties;)V

    return-object v3

    :cond_3
    iget-object v2, v0, La/y;->a:Ljava/lang/String;

    invoke-static {v2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v4

    array-length v7, v4

    const/4 v8, 0x0

    const/4 v9, -0x1

    move v11, v8

    move v10, v9

    move-object v9, v3

    :goto_2
    if-lt v11, v7, :cond_5

    if-eqz v3, :cond_4

    new-instance v1, La/s1;

    invoke-direct {v1, v0, v3, v8, v9}, La/s1;-><init>(La/y;Landroid/net/Network;ZLandroid/net/LinkProperties;)V

    return-object v1

    :cond_4
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_5
    aget-object v12, v4, v11

    invoke-virtual {v1, v12}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v13

    if-eqz v13, :cond_9

    invoke-virtual {v13, v6}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v14

    if-eqz v14, :cond_9

    invoke-virtual {v13, v5}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v13

    if-eqz v13, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {v1, v12}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v13

    if-eqz v13, :cond_9

    invoke-virtual {v13}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_3
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-nez v15, :cond_7

    goto :goto_4

    :cond_7
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/net/RouteInfo;

    invoke-virtual {v15, v2}, Landroid/net/RouteInfo;->matches(Ljava/net/InetAddress;)Z

    move-result v16

    if-eqz v16, :cond_8

    invoke-virtual {v15}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v5

    if-le v5, v10, :cond_8

    invoke-virtual {v15}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v10

    move-object v3, v12

    move-object v9, v13

    :cond_8
    const/4 v5, 0x4

    goto :goto_3

    :cond_9
    :goto_4
    add-int/lit8 v11, v11, 0x1

    const/4 v5, 0x4

    goto :goto_2

    :cond_a
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
.end method

.method public static b(Landroid/content/SharedPreferences;Lorg/json/JSONObject;)La/T1;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {v0}, Lua/tehnika/monitor/MainActivity;->S(Landroid/content/SharedPreferences;)La/w;

    move-result-object v2

    const-string v3, "group"

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "a"

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "b"

    invoke-virtual {v1, v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "sum"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x0

    if-nez v6, :cond_0

    const-string v8, "first"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    move v8, v7

    goto :goto_0

    :cond_0
    const/4 v8, 0x1

    :goto_0
    const/4 v9, 0x0

    if-nez v8, :cond_1

    const-string v10, "single"

    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_2

    :cond_1
    if-eqz v5, :cond_c

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c

    if-eqz v1, :cond_c

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    if-eqz v8, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c

    :cond_3
    if-nez v8, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v2}, La/w;->h()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v10

    move v13, v7

    move-object v11, v9

    move-object v12, v11

    :cond_5
    :goto_1
    if-lt v13, v10, :cond_8

    if-eqz v11, :cond_c

    if-eqz v8, :cond_6

    if-nez v12, :cond_7

    goto :goto_2

    :cond_6
    iget-object v1, v2, La/w;->a:Ljava/lang/Object;

    check-cast v1, La/y;

    if-eq v1, v11, :cond_7

    goto :goto_2

    :cond_7
    new-instance v9, La/T1;

    invoke-direct {v9, v11, v12, v6}, La/T1;-><init>(La/y;La/y;Z)V

    goto :goto_2

    :cond_8
    invoke-virtual {v3, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    check-cast v14, La/y;

    invoke-static {v14}, La/Q;->c(La/y;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_a

    if-eqz v11, :cond_9

    goto :goto_2

    :cond_9
    move-object v11, v14

    :cond_a
    if-eqz v8, :cond_5

    invoke-virtual {v1, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_5

    if-eqz v12, :cond_b

    goto :goto_2

    :cond_b
    move-object v12, v14

    goto :goto_1

    :cond_c
    :goto_2
    if-eqz v9, :cond_10

    iget-object v1, v9, La/T1;->a:La/y;

    iget-object v2, v9, La/T1;->b:La/y;

    if-nez v2, :cond_d

    invoke-virtual {v1}, La/y;->b()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_d
    invoke-static {v1, v2}, Lua/tehnika/monitor/MainActivity;->B(La/y;La/y;)Ljava/lang/String;

    move-result-object v1

    :goto_3
    const-string v2, "simpleMode"

    invoke-interface {v0, v2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_f

    const-string v2, "simpleScope"

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_4

    :cond_e
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_f
    :goto_4
    return-object v9

    :cond_10
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6

    if-eqz p2, :cond_3

    const-string v0, "ua.tehnika.monitor.REFRESH_WIDGET"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-class p1, Lua/tehnika/monitor/WidgetRefresh;

    monitor-enter p1

    :try_start_0
    sget-object p2, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    if-nez p2, :cond_2

    sget-object p2, Lua/tehnika/monitor/WidgetRefresh;->d:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    new-instance v2, La/S1;

    invoke-direct {v2}, La/S1;-><init>()V

    sput-object v2, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Landroid/content/BroadcastReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v4

    sget-object p1, Lua/tehnika/monitor/WidgetRefresh;->a:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance p2, La/O;

    const/4 v0, 0x2

    invoke-direct {p2, v2, v0}, La/O;-><init>(Ljava/lang/Object;I)V

    const-wide/16 v0, 0x1964

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p1, p2, v0, v1, v5}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v1

    sget-object p1, Lua/tehnika/monitor/WidgetRefresh;->b:Ljava/util/concurrent/ExecutorService;

    new-instance v0, La/V0;

    const/4 v5, 0x3

    invoke-direct/range {v0 .. v5}, La/V0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v0

    move-object p2, v0

    goto :goto_1

    :cond_2
    :goto_0
    :try_start_1
    monitor-exit p1

    return-void

    :goto_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p2

    :cond_3
    :goto_2
    return-void
.end method
