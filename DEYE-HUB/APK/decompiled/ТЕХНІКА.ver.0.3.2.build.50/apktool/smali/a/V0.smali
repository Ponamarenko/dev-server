.class public final synthetic La/V0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p5, p0, La/V0;->a:I

    iput-object p1, p0, La/V0;->b:Ljava/lang/Object;

    iput-object p2, p0, La/V0;->c:Ljava/lang/Object;

    iput-object p3, p0, La/V0;->d:Ljava/lang/Object;

    iput-object p4, p0, La/V0;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 20

    move-object/from16 v1, p0

    const/4 v0, -0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    iget v6, v1, La/V0;->a:I

    packed-switch v6, :pswitch_data_0

    iget-object v6, v1, La/V0;->b:Ljava/lang/Object;

    check-cast v6, Ljava/util/concurrent/ScheduledFuture;

    iget-object v7, v1, La/V0;->c:Ljava/lang/Object;

    check-cast v7, La/S1;

    iget-object v8, v1, La/V0;->d:Ljava/lang/Object;

    check-cast v8, Landroid/content/Context;

    iget-object v9, v1, La/V0;->e:Ljava/lang/Object;

    check-cast v9, Landroid/content/BroadcastReceiver$PendingResult;

    sget-object v10, Lua/tehnika/monitor/WidgetRefresh;->a:Ljava/util/concurrent/ScheduledExecutorService;

    const-string v10, ""

    :try_start_0
    invoke-static {v8}, La/Q;->f(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v11

    const-string v12, "latest"

    const-string v13, ""

    invoke-interface {v11, v12, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_e

    invoke-static {v8}, La/Q;->d(Landroid/content/Context;)Z

    move-result v12

    if-eqz v12, :cond_e

    iget-boolean v12, v7, La/S1;->c:Z

    if-eqz v12, :cond_0

    move v2, v5

    move-object/from16 v19, v9

    const/16 v17, 0x0

    goto/16 :goto_a

    :cond_0
    sput v4, La/Q;->f:I

    new-instance v12, La/O;

    invoke-direct {v12, v8, v5}, La/O;-><init>(Ljava/lang/Object;I)V

    sget-object v13, La/Q;->b:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v13, v12}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v8}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v13

    iget v13, v13, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-static {v12, v13}, La/x;->g(II)[Ljava/lang/String;

    move-result-object v12

    array-length v13, v12

    move v14, v5

    :goto_0
    if-lt v14, v13, :cond_c

    const-string v4, "monitor"

    invoke-virtual {v8, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static {v8, v10}, La/Q;->e(Landroid/content/Context;Ljava/lang/String;)La/Q1;

    move-result-object v12

    invoke-virtual {v12}, La/Q1;->h()Z

    move-result v13

    if-eqz v13, :cond_b

    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v4, v13}, Lua/tehnika/monitor/WidgetRefresh;->b(Landroid/content/SharedPreferences;Lorg/json/JSONObject;)La/T1;

    move-result-object v14

    iget-boolean v15, v14, La/T1;->c:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-eqz v15, :cond_1

    :try_start_1
    const-string v15, "gridSource"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    invoke-static {v15}, La/T1;->b(Ljava/lang/Object;)I

    move-result v15
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move v2, v5

    move-object/from16 v19, v9

    const/16 v17, 0x0

    goto/16 :goto_13

    :cond_1
    move v15, v0

    :goto_1
    :try_start_2
    iget-boolean v2, v14, La/T1;->c:Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    if-eqz v2, :cond_2

    :try_start_3
    const-string v0, "loadSource"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, La/T1;->b(Ljava/lang/Object;)I

    move-result v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_2
    :try_start_4
    iget-object v2, v12, La/Q1;->c:Ljava/lang/String;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    const/16 v17, 0x0

    :try_start_5
    const-string v3, "choice"

    const-string v5, ""

    invoke-virtual {v13, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-boolean v5, v12, La/Q1;->b:Z

    invoke-static {v2, v3, v5}, La/T1;->a(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    const-string v3, "choice"

    invoke-virtual {v13, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "connectivity"

    invoke-virtual {v8, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/ConnectivityManager;

    if-eqz v3, :cond_a

    invoke-virtual {v3}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v3

    iput-object v3, v7, La/S1;->e:Landroid/net/Network;

    iget-object v3, v14, La/T1;->a:La/y;

    invoke-static {v8, v3}, Lua/tehnika/monitor/WidgetRefresh;->a(Landroid/content/Context;La/y;)La/s1;

    move-result-object v3

    iget-boolean v5, v14, La/T1;->c:Z

    if-eqz v5, :cond_3

    iget-object v5, v14, La/T1;->b:La/y;

    invoke-static {v8, v5}, Lua/tehnika/monitor/WidgetRefresh;->a(Landroid/content/Context;La/y;)La/s1;

    move-result-object v5
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_2
    move-object/from16 v19, v9

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object/from16 v19, v9

    :goto_3
    const/4 v2, 0x0

    goto/16 :goto_13

    :cond_3
    move-object/from16 v5, v17

    goto :goto_2

    :goto_4
    :try_start_6
    invoke-virtual {v7, v8, v3, v12, v2}, La/S1;->b(Landroid/content/Context;La/s1;La/Q1;Ljava/lang/String;)La/Q1;

    move-result-object v9

    if-eqz v5, :cond_4

    invoke-virtual {v3, v8}, La/s1;->d(Landroid/content/Context;)V

    invoke-virtual {v7, v8, v5, v12, v2}, La/S1;->b(Landroid/content/Context;La/s1;La/Q1;Ljava/lang/String;)La/Q1;

    move-result-object v2

    invoke-static {v9, v2, v15, v0}, La/L;->D(La/Q1;La/Q1;II)La/Q1;

    move-result-object v9

    goto :goto_5

    :catchall_2
    move-exception v0

    goto :goto_3

    :cond_4
    :goto_5
    if-eqz v9, :cond_9

    invoke-virtual {v9}, La/Q1;->h()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {v3, v8}, La/s1;->d(Landroid/content/Context;)V

    if-eqz v5, :cond_5

    invoke-virtual {v5, v8}, La/s1;->d(Landroid/content/Context;)V

    :cond_5
    invoke-static {v4, v13}, Lua/tehnika/monitor/WidgetRefresh;->b(Landroid/content/SharedPreferences;Lorg/json/JSONObject;)La/T1;

    invoke-static {v8}, La/Q;->d(Landroid/content/Context;)Z

    move-result v0

    const-class v2, Lua/tehnika/monitor/WidgetRefresh;

    monitor-enter v2
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :try_start_7
    invoke-virtual {v7, v8}, La/S1;->c(Landroid/content/Context;)V

    if-eqz v0, :cond_8

    const-string v0, "latest"

    const-string v3, ""

    invoke-interface {v11, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, v14, La/T1;->a:La/y;

    iget-object v3, v14, La/T1;->b:La/y;

    invoke-static {v8, v9, v0, v3, v13}, La/Q;->b(Landroid/content/Context;La/Q1;La/y;La/y;Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_7

    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    const/4 v2, 0x0

    invoke-interface {v6, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    invoke-virtual {v7}, La/S1;->a()V

    const-class v3, Lua/tehnika/monitor/WidgetRefresh;

    monitor-enter v3

    :try_start_8
    sget-object v0, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    if-ne v0, v7, :cond_6

    sput-object v17, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    goto :goto_6

    :catchall_3
    move-exception v0

    goto :goto_8

    :cond_6
    :goto_6
    monitor-exit v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :try_start_9
    invoke-static {v8}, La/Q;->g(Landroid/content/Context;)V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_0

    :catch_0
    if-eqz v19, :cond_12

    :goto_7
    invoke-virtual/range {v19 .. v19}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    goto/16 :goto_10

    :goto_8
    :try_start_a
    monitor-exit v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    throw v0

    :catchall_4
    move-exception v0

    goto :goto_9

    :cond_7
    :try_start_b
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_8
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :goto_9
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :try_start_c
    throw v0

    :cond_9
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :catch_1
    move-object/from16 v19, v9

    goto :goto_d

    :cond_a
    move-object/from16 v19, v9

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :catchall_5
    move-exception v0

    move-object/from16 v19, v9

    const/16 v17, 0x0

    goto/16 :goto_3

    :cond_b
    move-object/from16 v19, v9

    const/16 v17, 0x0

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_c
    move-object/from16 v19, v9

    const/16 v17, 0x0

    aget-object v2, v12, v14

    invoke-virtual {v8, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_d

    add-int/2addr v14, v4

    move-object/from16 v9, v19

    const/4 v5, 0x0

    goto/16 :goto_0

    :cond_d
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_4
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    :catch_2
    move-object/from16 v19, v9

    const/16 v17, 0x0

    goto :goto_d

    :cond_e
    move-object/from16 v19, v9

    const/16 v17, 0x0

    move v2, v5

    :goto_a
    invoke-interface {v6, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    invoke-virtual {v7}, La/S1;->a()V

    const-class v2, Lua/tehnika/monitor/WidgetRefresh;

    monitor-enter v2

    :try_start_d
    sget-object v0, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    if-ne v0, v7, :cond_f

    sput-object v17, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    goto :goto_b

    :catchall_6
    move-exception v0

    goto :goto_c

    :cond_f
    :goto_b
    monitor-exit v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    :try_start_e
    invoke-static {v8}, La/Q;->g(Landroid/content/Context;)V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_e} :catch_3

    :catch_3
    if-eqz v19, :cond_12

    goto :goto_7

    :goto_c
    :try_start_f
    monitor-exit v2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    throw v0

    :catch_4
    :goto_d
    :try_start_10
    const-class v2, Lua/tehnika/monitor/WidgetRefresh;

    monitor-enter v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    :try_start_11
    iget-boolean v0, v7, La/S1;->c:Z

    if-nez v0, :cond_10

    sget-object v0, Lua/tehnika/monitor/WidgetRefresh;->d:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static {v8}, La/Q;->f(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, "latest"

    const-string v4, ""

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/16 v16, 0x2

    goto :goto_e

    :catchall_7
    move-exception v0

    goto :goto_12

    :cond_10
    const/16 v16, 0x0

    :goto_e
    sput v16, La/Q;->f:I

    monitor-exit v2
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    const/4 v2, 0x0

    invoke-interface {v6, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    invoke-virtual {v7}, La/S1;->a()V

    const-class v3, Lua/tehnika/monitor/WidgetRefresh;

    monitor-enter v3

    :try_start_12
    sget-object v0, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    if-ne v0, v7, :cond_11

    sput-object v17, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    goto :goto_f

    :catchall_8
    move-exception v0

    goto :goto_11

    :cond_11
    :goto_f
    monitor-exit v3
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    :try_start_13
    invoke-static {v8}, La/Q;->g(Landroid/content/Context;)V
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_13} :catch_5

    :catch_5
    if-eqz v19, :cond_12

    goto/16 :goto_7

    :cond_12
    :goto_10
    return-void

    :goto_11
    :try_start_14
    monitor-exit v3
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_8

    throw v0

    :goto_12
    :try_start_15
    monitor-exit v2
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_7

    :try_start_16
    throw v0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_2

    :goto_13
    invoke-interface {v6, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    invoke-virtual {v7}, La/S1;->a()V

    const-class v2, Lua/tehnika/monitor/WidgetRefresh;

    monitor-enter v2

    :try_start_17
    sget-object v3, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    if-ne v3, v7, :cond_13

    sput-object v17, Lua/tehnika/monitor/WidgetRefresh;->c:La/S1;

    goto :goto_14

    :catchall_9
    move-exception v0

    goto :goto_15

    :cond_13
    :goto_14
    monitor-exit v2
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_9

    :try_start_18
    invoke-static {v8}, La/Q;->g(Landroid/content/Context;)V
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_18} :catch_6

    :catch_6
    if-eqz v19, :cond_14

    invoke-virtual/range {v19 .. v19}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    :cond_14
    throw v0

    :goto_15
    :try_start_19
    monitor-exit v2
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_9

    throw v0

    :pswitch_0
    const/16 v17, 0x0

    iget-object v0, v1, La/V0;->b:Ljava/lang/Object;

    check-cast v0, La/X0;

    iget-object v2, v1, La/V0;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, v1, La/V0;->d:Ljava/lang/Object;

    move-object v6, v3

    check-cast v6, Ljava/lang/String;

    iget-object v3, v1, La/V0;->e:Ljava/lang/Object;

    move-object v7, v3

    check-cast v7, Ljava/lang/String;

    iget-object v4, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v5, v4, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eqz v7, :cond_17

    const-string v0, "[0-9]{1,16}"

    invoke-virtual {v7, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-boolean v0, v4, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v0, :cond_17

    iget-boolean v0, v4, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v0, :cond_17

    iget-boolean v0, v4, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_17

    iget-boolean v0, v4, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v0, :cond_17

    if-eqz v5, :cond_17

    invoke-virtual {v5}, La/y;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, v4, Lua/tehnika/monitor/MainActivity;->Z:La/y;

    if-ne v0, v5, :cond_17

    iget-object v0, v4, Lua/tehnika/monitor/MainActivity;->a0:La/B;

    if-eqz v0, :cond_17

    iget-object v0, v0, La/B;->a:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_18

    :cond_15
    iget-object v0, v4, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v0, :cond_16

    iget-object v0, v4, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    :goto_16
    move-object/from16 v2, v17

    goto :goto_17

    :cond_16
    iget-object v0, v0, La/d1;->c:[La/m1;

    const/16 v18, 0x0

    aget-object v0, v0, v18

    goto :goto_16

    :goto_17
    invoke-virtual {v0, v5, v6, v7, v2}, La/m1;->m(La/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/LinkedHashSet;)Z

    move-result v0

    if-nez v0, :cond_17

    sget-object v8, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const/4 v9, 0x1

    invoke-virtual/range {v4 .. v9}, Lua/tehnika/monitor/MainActivity;->W(La/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    :cond_17
    :goto_18
    return-void

    :pswitch_1
    iget-object v2, v1, La/V0;->b:Ljava/lang/Object;

    check-cast v2, La/X0;

    iget-object v3, v1, La/V0;->c:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v1, La/V0;->d:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v1, La/V0;->e:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v2, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v7, v2, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v7, :cond_31

    iget-boolean v7, v2, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v7, :cond_31

    iget-boolean v7, v2, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v7, :cond_31

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v7

    if-nez v7, :cond_31

    if-eqz v5, :cond_31

    const-string v7, "[0-9]{1,15}"

    invoke-virtual {v5, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_31

    if-eqz v3, :cond_31

    if-eqz v6, :cond_31

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0x18

    if-le v7, v8, :cond_18

    goto/16 :goto_1d

    :cond_18
    const-string v7, "start"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v8, "running"

    const/4 v9, 0x3

    if-eqz v7, :cond_1d

    const-string v3, "-1|[0-3]"

    invoke-virtual {v6, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_19

    goto/16 :goto_1d

    :cond_19
    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->q()V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {v3}, La/z;->c()V

    const/4 v3, 0x0

    iput-object v3, v2, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v3, v3, La/w;->a:Ljava/lang/Object;

    check-cast v3, La/y;

    iput-object v3, v2, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iput-object v3, v2, Lua/tehnika/monitor/MainActivity;->Y:La/y;

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eqz v3, :cond_1a

    move v3, v4

    goto :goto_19

    :cond_1a
    const/4 v3, 0x0

    :goto_19
    iput-boolean v3, v2, Lua/tehnika/monitor/MainActivity;->j:Z

    iput-boolean v4, v2, Lua/tehnika/monitor/MainActivity;->l:Z

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v3}, La/m1;->n()V

    iput-object v5, v2, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    new-instance v3, La/l;

    new-instance v4, La/F0;

    invoke-direct {v4, v2}, La/F0;-><init>(Ljava/lang/Object;)V

    iget-object v7, v2, Lua/tehnika/monitor/MainActivity;->M:La/w;

    invoke-virtual {v7}, La/w;->h()Ljava/util/ArrayList;

    move-result-object v7

    invoke-direct {v3, v4, v5, v7}, La/l;-><init>(La/F0;Ljava/lang/String;Ljava/util/ArrayList;)V

    iput-object v3, v2, Lua/tehnika/monitor/MainActivity;->n:La/l;

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v6, v3, La/l;->d:La/I1;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-lt v2, v0, :cond_1c

    if-gt v2, v9, :cond_1c

    invoke-virtual {v6}, La/I1;->c()I

    iput v2, v6, La/I1;->b:I

    iget-object v0, v6, La/I1;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iput-object v8, v6, La/I1;->c:Ljava/lang/String;

    new-instance v2, La/H1;

    iget v6, v6, La/I1;->b:I

    if-gez v6, :cond_1b

    const/4 v6, 0x0

    :cond_1b
    invoke-direct {v2, v6, v4, v5}, La/H1;-><init>(IJ)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3}, La/l;->B()V

    goto/16 :goto_1d

    :cond_1c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    :cond_1d
    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->n:La/l;

    if-eqz v0, :cond_31

    iget-object v0, v0, La/l;->b:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    goto/16 :goto_1d

    :cond_1e
    const-string v0, "dismiss"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    goto/16 :goto_1d

    :cond_1f
    const-string v0, "subnet"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string v0, "connectivity"

    invoke-virtual {v2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-static {v0}, Lua/tehnika/monitor/MainActivity;->l(Landroid/net/ConnectivityManager;)Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_20

    invoke-static {v6}, La/x;->c(Ljava/lang/String;)La/O1;

    move-result-object v0

    if-nez v0, :cond_20

    goto/16 :goto_1d

    :cond_20
    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "vpnLan"

    invoke-interface {v0, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_1d

    :cond_21
    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->n:La/l;

    iget-boolean v2, v0, La/l;->v:Z

    if-eqz v2, :cond_22

    goto/16 :goto_1d

    :cond_22
    const-string v2, "stop"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_23

    iget-object v5, v0, La/l;->d:La/I1;

    invoke-virtual {v5}, La/I1;->d()Z

    move-result v5

    if-eqz v5, :cond_23

    const-string v3, "stopped"

    invoke-virtual {v0, v2, v3}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1d

    :cond_23
    const-string v2, "skip"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v7, "serial"

    if-eqz v5, :cond_25

    iget-object v5, v0, La/l;->d:La/I1;

    invoke-virtual {v5}, La/I1;->d()Z

    move-result v5

    if-eqz v5, :cond_25

    const-string v5, "blePermission"

    iget-object v10, v0, La/l;->q:Ljava/lang/String;

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_25

    iget-object v3, v0, La/l;->r:Ljava/lang/String;

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    const-string v2, ""

    const-string v3, "none"

    invoke-virtual {v0, v2, v3}, La/l;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1d

    :cond_24
    const-string v3, "skipped"

    invoke-virtual {v0, v2, v3}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1d

    :cond_25
    const-string v2, "continue"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    iget-boolean v2, v0, La/l;->y:Z

    if-nez v2, :cond_27

    iget-object v2, v0, La/l;->d:La/I1;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    invoke-virtual {v2}, La/I1;->a()Z

    move-result v5

    if-nez v5, :cond_26

    goto :goto_1a

    :cond_26
    invoke-virtual {v2}, La/I1;->c()I

    iput-object v8, v2, La/I1;->c:Ljava/lang/String;

    iget-object v3, v2, La/I1;->a:Ljava/util/ArrayList;

    new-instance v5, La/H1;

    invoke-virtual {v2}, La/I1;->b()I

    move-result v2

    add-int/2addr v2, v4

    invoke-direct {v5, v2, v10, v11}, La/H1;-><init>(IJ)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, La/l;->B()V

    goto/16 :goto_1d

    :cond_27
    :goto_1a
    const-string v2, "settings"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v5, "wifi"

    if-eqz v2, :cond_28

    iget-object v2, v0, La/l;->r:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    iput-boolean v4, v0, La/l;->x:Z

    iget-object v2, v0, La/l;->d:La/I1;

    invoke-virtual {v2}, La/I1;->c()I

    iget-object v0, v0, La/l;->a:La/F0;

    iget-object v0, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    invoke-static {v0}, Lua/tehnika/monitor/MainActivity;->f(Lua/tehnika/monitor/MainActivity;)V

    goto/16 :goto_1d

    :cond_28
    const-string v2, "check"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    iget-object v2, v0, La/l;->r:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    iput-boolean v4, v0, La/l;->x:Z

    invoke-virtual {v0}, La/l;->w()V

    goto/16 :goto_1d

    :cond_29
    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d

    iget-object v2, v0, La/l;->r:Ljava/lang/String;

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d

    const-string v2, "(?i)AP_[1-9][0-9]{7,9}|[1-9][0-9]{0,9}"

    invoke-virtual {v6, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2d

    const/16 v2, 0x5f

    invoke-virtual {v6, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2a

    goto :goto_1b

    :cond_2a
    const/4 v4, 0x0

    :goto_1b
    if-eqz v4, :cond_2b

    invoke-virtual {v6, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    :cond_2b
    if-eqz v4, :cond_2c

    const-string v2, "ap_label"

    goto :goto_1c

    :cond_2c
    const-string v2, "manual"

    :goto_1c
    invoke-virtual {v0, v6, v2}, La/l;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1d

    :cond_2d
    const-string v2, "choose"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2e

    iget-object v5, v0, La/l;->r:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    const-string v2, "[0-9]{1,2}"

    invoke-virtual {v6, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, La/l;->d(I)V

    goto :goto_1d

    :cond_2e
    const-string v2, "view"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2f

    iget-object v2, v0, La/l;->p:La/E1;

    if-eqz v2, :cond_2f

    invoke-virtual {v2}, La/E1;->c()Z

    move-result v2

    if-eqz v2, :cond_2f

    iget-object v2, v0, La/l;->d:La/I1;

    invoke-virtual {v2}, La/I1;->d()Z

    move-result v2

    if-nez v2, :cond_2f

    iput-boolean v4, v0, La/l;->y:Z

    invoke-virtual {v0}, La/l;->r()V

    invoke-virtual {v0}, La/l;->t()V

    goto :goto_1d

    :cond_2f
    const-string v2, "refresh"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    iget-boolean v2, v0, La/l;->y:Z

    if-eqz v2, :cond_30

    iget-boolean v2, v0, La/l;->z:Z

    if-nez v2, :cond_30

    invoke-virtual {v0}, La/l;->t()V

    goto :goto_1d

    :cond_30
    const-string v2, "results"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_31

    iget-boolean v2, v0, La/l;->y:Z

    if-eqz v2, :cond_31

    const/4 v2, 0x0

    iput-boolean v2, v0, La/l;->z:Z

    iput-boolean v2, v0, La/l;->y:Z

    iget-object v2, v0, La/l;->k:La/v;

    invoke-virtual {v2}, La/v;->j()V

    iget-object v2, v0, La/l;->d:La/I1;

    invoke-virtual {v2}, La/I1;->c()I

    invoke-virtual {v0}, La/l;->r()V

    :cond_31
    :goto_1d
    return-void

    :pswitch_2
    iget-object v0, v1, La/V0;->b:Ljava/lang/Object;

    check-cast v0, La/X0;

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v2, :cond_37

    iget-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v2, :cond_37

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v2

    if-nez v2, :cond_37

    iget-boolean v2, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v2, :cond_37

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    if-eqz v2, :cond_37

    iget-boolean v2, v2, La/U1;->h:Z

    if-eqz v2, :cond_37

    iget-object v2, v1, La/V0;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_37

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    iget-object v5, v1, La/V0;->d:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_32

    invoke-static {v2}, La/x;->c(Ljava/lang/String;)La/O1;

    move-result-object v3

    if-nez v3, :cond_32

    goto :goto_1e

    :cond_32
    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    invoke-virtual {v3}, La/U1;->b()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :cond_33
    if-lt v6, v5, :cond_36

    iget-object v3, v1, La/V0;->e:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_37

    const-string v4, "[0-9]{1,15}"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_34

    goto :goto_1e

    :cond_34
    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    invoke-virtual {v4, v0}, La/U1;->a(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_35

    iput-object v3, v0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->F()V

    goto :goto_1e

    :cond_35
    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "vpnLan"

    invoke-interface {v4, v5, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget v2, v0, Lua/tehnika/monitor/MainActivity;->K:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x0

    invoke-virtual {v0, v2, v3, v7}, Lua/tehnika/monitor/MainActivity;->u(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_1e

    :cond_36
    const/4 v7, 0x0

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/2addr v6, v4

    check-cast v8, La/P1;

    iget-object v8, v8, La/P1;->b:La/b0;

    invoke-virtual {v8}, La/b0;->a()Z

    move-result v8

    if-eqz v8, :cond_33

    :cond_37
    :goto_1e
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
