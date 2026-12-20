.class public final synthetic La/P0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/X0;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(La/X0;Ljava/lang/String;I)V
    .locals 0

    iput p3, p0, La/P0;->a:I

    iput-object p1, p0, La/P0;->b:La/X0;

    iput-object p2, p0, La/P0;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 35

    move-object/from16 v1, p0

    const/16 v0, 0x2f

    const/16 v2, 0x800

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    iget v6, v1, La/P0;->a:I

    packed-switch v6, :pswitch_data_0

    iget-object v0, v1, La/P0;->b:La/X0;

    iget-object v6, v1, La/P0;->c:Ljava/lang/String;

    iget-object v8, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v0, v8, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v0, :cond_8

    iget-object v0, v8, Lua/tehnika/monitor/MainActivity;->H:La/n1;

    iget-boolean v7, v8, Lua/tehnika/monitor/MainActivity;->h:Z

    if-nez v7, :cond_0

    iget-boolean v0, v0, La/n1;->a:Z

    if-nez v0, :cond_1

    goto/16 :goto_1

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_1
    if-eqz v6, :cond_8

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v2, :cond_2

    goto/16 :goto_1

    :cond_2
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "id"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v2, "members"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const-string v6, "[0-9]{1,15}"

    invoke-virtual {v9, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v7, 0x2

    if-eq v6, v7, :cond_3

    goto/16 :goto_1

    :cond_3
    new-array v6, v7, [La/y;

    move v10, v4

    :goto_0
    if-lt v10, v7, :cond_6

    aget-object v2, v6, v4

    aget-object v7, v6, v5

    if-eq v2, v7, :cond_8

    invoke-virtual {v8}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, ""

    if-eqz v2, :cond_4

    :try_start_1
    aget-object v2, v6, v4

    aget-object v10, v6, v5

    invoke-static {v2, v10}, Lua/tehnika/monitor/MainActivity;->B(La/y;La/y;)Ljava/lang/String;

    move-result-object v2

    iget-object v10, v8, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v11, "simpleScope"

    invoke-interface {v10, v11, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto/16 :goto_1

    :cond_4
    iget-object v2, v8, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-eqz v2, :cond_5

    iget-object v2, v2, La/d1;->a:Ljava/lang/String;

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, v8, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    iget-object v2, v2, La/d1;->b:[La/y;

    aget-object v10, v2, v4

    aget-object v11, v6, v4

    if-ne v10, v11, :cond_5

    aget-object v2, v2, v5

    aget-object v10, v6, v5

    if-ne v2, v10, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {v8}, Lua/tehnika/monitor/MainActivity;->q()V

    invoke-virtual {v8, v4}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    iget-object v2, v8, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {v2}, La/z;->c()V

    iget-object v2, v8, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v2}, La/m1;->n()V

    iget-object v2, v8, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/16 v10, 0xb

    invoke-virtual {v2, v10}, La/k0;->c(I)V

    new-instance v2, La/d1;

    aget-object v10, v6, v4

    aget-object v11, v6, v5

    const-string v12, "sum"

    const-string v13, "mode"

    invoke-virtual {v0, v13, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    move-object v7, v2

    invoke-direct/range {v7 .. v12}, La/d1;-><init>(Lua/tehnika/monitor/MainActivity;Ljava/lang/String;La/y;La/y;Z)V

    iput-object v7, v8, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    iput-object v3, v8, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    aget-object v0, v6, v4

    iput-object v0, v8, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iput-object v0, v8, Lua/tehnika/monitor/MainActivity;->Y:La/y;

    iput-boolean v5, v8, Lua/tehnika/monitor/MainActivity;->j:Z

    iput-boolean v4, v8, Lua/tehnika/monitor/MainActivity;->k:Z

    iput-object v3, v8, Lua/tehnika/monitor/MainActivity;->Z:La/y;

    iput-object v3, v8, Lua/tehnika/monitor/MainActivity;->a0:La/B;

    invoke-virtual {v8}, Lua/tehnika/monitor/MainActivity;->n()V

    goto :goto_1

    :cond_6
    invoke-virtual {v2, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    iget-object v12, v8, Lua/tehnika/monitor/MainActivity;->M:La/w;

    const-string v13, "serial"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "unit"

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v12, v13, v11}, La/w;->a(Ljava/lang/String;I)La/y;

    move-result-object v11

    aput-object v11, v6, v10
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v11, :cond_7

    goto :goto_1

    :cond_7
    add-int/2addr v10, v5

    goto/16 :goto_0

    :catch_0
    :cond_8
    :goto_1
    return-void

    :pswitch_0
    iget-object v0, v1, La/P0;->b:La/X0;

    iget-object v2, v1, La/P0;->c:Ljava/lang/String;

    iget-object v3, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v3, v3, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eqz v3, :cond_f

    if-eqz v2, :cond_f

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_f

    iget-object v3, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v6, v3, Lua/tehnika/monitor/MainActivity;->q:La/z;

    iget-object v3, v3, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-virtual {v6, v3}, La/z;->a(La/y;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    goto :goto_4

    :cond_9
    iget-object v3, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v3, v3, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-eqz v3, :cond_a

    move v4, v5

    :cond_a
    if-eqz v4, :cond_b

    iget-object v3, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v3}, Lua/tehnika/monitor/MainActivity;->t()Z

    move-result v3

    if-nez v3, :cond_b

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-virtual {v0, v2}, Lua/tehnika/monitor/MainActivity;->R(La/y;)V

    goto :goto_4

    :cond_b
    if-eqz v4, :cond_e

    iget-object v3, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v3, v3, Lua/tehnika/monitor/MainActivity;->q:La/z;

    monitor-enter v3

    :try_start_2
    iget-boolean v4, v3, La/z;->f:Z

    if-nez v4, :cond_d

    iget-object v4, v3, La/z;->a:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_d

    iget-object v4, v3, La/z;->a:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    iget-object v4, v3, La/z;->b:La/y;

    if-eqz v4, :cond_d

    iget-boolean v4, v3, La/z;->c:Z

    if-eqz v4, :cond_d

    iget-boolean v4, v3, La/z;->d:Z

    if-eqz v4, :cond_c

    goto :goto_2

    :cond_c
    iput-boolean v5, v3, La/z;->f:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v3

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-virtual {v0, v2, v3, v5}, Lua/tehnika/monitor/MainActivity;->k(Ljava/lang/String;La/y;Z)V

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_d
    :goto_2
    monitor-exit v3

    goto :goto_4

    :goto_3
    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    :cond_e
    iget-object v3, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v3, v3, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {v3, v2}, La/z;->d(Ljava/lang/String;)La/y;

    move-result-object v2

    if-eqz v2, :cond_f

    invoke-virtual {v0, v2}, La/X0;->a(La/y;)V

    :cond_f
    :goto_4
    return-void

    :pswitch_1
    iget-object v0, v1, La/P0;->b:La/X0;

    iget-object v2, v1, La/P0;->c:Ljava/lang/String;

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->d0:Z

    if-eqz v6, :cond_14

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v6, :cond_14

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v6

    if-nez v6, :cond_14

    if-nez v2, :cond_10

    goto :goto_5

    :cond_10
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_11

    invoke-static {v0}, La/Q;->a(Landroid/content/Context;)V

    goto :goto_5

    :cond_11
    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v6, :cond_14

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v6, :cond_14

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v6, :cond_12

    goto :goto_5

    :cond_12
    iget-object v6, v0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-eqz v6, :cond_13

    iget-object v3, v6, La/d1;->b:[La/y;

    aget-object v4, v3, v4

    aget-object v3, v3, v5

    iget-boolean v5, v6, La/d1;->e:Z

    invoke-static {v0, v2, v4, v3, v5}, La/Q;->h(Landroid/content/Context;Ljava/lang/String;La/y;La/y;Z)V

    goto :goto_5

    :cond_13
    iget-object v5, v0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eqz v5, :cond_14

    iget-object v5, v0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iget-object v6, v0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v6, v6, La/w;->a:Ljava/lang/Object;

    check-cast v6, La/y;

    if-ne v5, v6, :cond_14

    iget-object v5, v0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-static {v0, v2, v5, v3, v4}, La/Q;->h(Landroid/content/Context;Ljava/lang/String;La/y;La/y;Z)V

    :cond_14
    :goto_5
    return-void

    :pswitch_2
    iget-object v0, v1, La/P0;->b:La/X0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v2, Lua/tehnika/monitor/MainActivity;->e0:I

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v2, 0x22c3

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, La/P0;->c:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v5}, Lua/tehnika/monitor/MainActivity;->u(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :pswitch_3
    iget-object v0, v1, La/P0;->b:La/X0;

    iget-object v2, v1, La/P0;->c:Ljava/lang/String;

    iget-object v5, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v6, v5, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v6, :cond_15

    iget-object v6, v5, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    iget-wide v7, v5, Lua/tehnika/monitor/MainActivity;->J:J

    invoke-virtual {v6, v7, v8, v2}, La/G1;->d(JLjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    iget-object v2, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v2, v4}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    const-string v2, "cancelled"

    const-string v4, "\u041f\u043e\u0448\u0443\u043a \u0437\u0443\u043f\u0438\u043d\u0435\u043d\u043e"

    invoke-virtual {v0, v2, v4, v3, v3}, Lua/tehnika/monitor/MainActivity;->z(Ljava/lang/String;Ljava/lang/String;La/e0;La/f0;)V

    :cond_15
    return-void

    :pswitch_4
    iget-object v6, v1, La/P0;->b:La/X0;

    iget-object v7, v1, La/P0;->c:Ljava/lang/String;

    iget-object v8, v6, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v9, v8, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v9, :cond_33

    invoke-virtual {v8}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v8

    if-nez v8, :cond_33

    iget-object v6, v6, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    const-string v8, "quickId"

    const-string v9, "profileChoice"

    const-string v10, "fromSaved"

    const-string v11, "error"

    const-string v12, ""

    if-eqz v7, :cond_30

    :try_start_4
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v13

    if-gt v13, v2, :cond_30

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v13, "modbus-tcp"

    const-string v14, "transport"

    invoke-virtual {v2, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_5

    :try_start_5
    const-string v14, "attempt"

    invoke-virtual {v2, v14, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    :try_start_6
    invoke-virtual {v2, v10, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v15

    if-eqz v15, :cond_1a

    iget-object v7, v6, Lua/tehnika/monitor/MainActivity;->M:La/w;

    const-string v15, "serial"

    invoke-virtual {v2, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v3, "unit"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v7, v15, v3}, La/w;->a(Ljava/lang/String;I)La/y;

    move-result-object v3
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    if-eqz v3, :cond_19

    :try_start_7
    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_18

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v9, v3, La/y;->b:Ljava/lang/String;

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_16

    goto :goto_7

    :cond_16
    iget-boolean v9, v3, La/y;->c:Z

    if-eqz v9, :cond_17

    iget v9, v3, La/y;->e:I

    iget v15, v3, La/y;->f:I

    iget-object v5, v3, La/y;->a:Ljava/lang/String;

    new-instance v16, La/y;

    const/16 v18, 0x0

    const/16 v22, 0x1

    move-object/from16 v17, v5

    move-object/from16 v21, v7

    move/from16 v19, v9

    move/from16 v20, v15

    invoke-direct/range {v16 .. v22}, La/y;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    :goto_6
    move-object/from16 v3, v16

    goto :goto_7

    :cond_17
    move-object/from16 v21, v7

    new-instance v16, La/y;

    invoke-virtual {v3}, La/y;->d()Ljava/lang/String;

    move-result-object v18

    iget-object v5, v3, La/y;->a:Ljava/lang/String;

    iget v7, v3, La/y;->e:I

    iget v9, v3, La/y;->f:I

    const/16 v22, 0x0

    move-object/from16 v17, v5

    move/from16 v19, v7

    move/from16 v20, v9

    invoke-direct/range {v16 .. v22}, La/y;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    goto :goto_6

    :cond_18
    :goto_7
    move-object v5, v12

    goto :goto_a

    :goto_8
    move v4, v13

    move-object v12, v14

    goto/16 :goto_13

    :catch_1
    move-exception v0

    goto :goto_8

    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "\u0426\u0435\u0439 \u0456\u043d\u0432\u0435\u0440\u0442\u043e\u0440 \u0443\u0436\u0435 \u043d\u0435 \u0437\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u043e"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    :catch_2
    move-exception v0

    move v4, v13

    move-object v12, v14

    :goto_9
    const/4 v3, 0x0

    goto/16 :goto_13

    :cond_1a
    :try_start_8
    invoke-static {v7}, Lua/tehnika/monitor/MainActivity;->J(Ljava/lang/String;)La/y;

    move-result-object v3
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    :try_start_9
    const-string v5, "searchId"

    invoke-virtual {v2, v5, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_a
    const-string v7, "recoveryAttempt"

    invoke-virtual {v2, v7, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1

    const-string v9, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    if-eqz v7, :cond_1c

    :try_start_a
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_1b

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_1b

    invoke-virtual {v2, v10, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v15

    if-nez v15, :cond_1b

    const-string v15, "offer"

    invoke-virtual {v2, v15, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v6, v15, v3}, Lua/tehnika/monitor/MainActivity;->a(Ljava/lang/String;La/y;)La/V1;

    move-result-object v15

    goto :goto_b

    :cond_1b
    const/4 v15, 0x0

    :goto_b
    if-nez v15, :cond_1d

    iget-object v2, v6, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    invoke-virtual {v2, v0}, La/k0;->c(I)V

    invoke-virtual {v6, v11, v9, v3, v14}, Lua/tehnika/monitor/MainActivity;->Z(Ljava/lang/String;Ljava/lang/String;La/y;Ljava/lang/String;)V

    goto/16 :goto_15

    :cond_1c
    const/4 v15, 0x0

    :cond_1d
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1f

    if-nez v7, :cond_1f

    invoke-virtual {v2, v10, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1f

    iget-object v0, v6, Lua/tehnika/monitor/MainActivity;->n:La/l;

    if-eqz v0, :cond_1f

    iget-object v0, v0, La/l;->b:Ljava/lang/String;

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-virtual {v6}, Lua/tehnika/monitor/MainActivity;->A()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, v6, Lua/tehnika/monitor/MainActivity;->n:La/l;

    const-string v8, "quickRow"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v0, v8, v3}, La/l;->z(ILa/y;)La/V1;

    move-result-object v15

    if-nez v15, :cond_1e

    goto :goto_c

    :cond_1e
    move-object/from16 v17, v5

    move-object v0, v9

    move-object/from16 v32, v10

    goto/16 :goto_f

    :cond_1f
    :goto_c
    invoke-virtual {v6, v11, v9, v3, v14}, Lua/tehnika/monitor/MainActivity;->Z(Ljava/lang/String;Ljava/lang/String;La/y;Ljava/lang/String;)V

    goto/16 :goto_15

    :cond_20
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1e

    iget-object v0, v6, Lua/tehnika/monitor/MainActivity;->A:La/W1;

    iget-object v8, v6, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    if-eqz v8, :cond_22

    iget-object v8, v6, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    move-object/from16 v33, v9

    move-object/from16 v32, v10

    iget-wide v9, v6, Lua/tehnika/monitor/MainActivity;->J:J

    invoke-virtual {v8, v9, v10, v5}, La/G1;->d(JLjava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_23

    invoke-virtual {v6}, Lua/tehnika/monitor/MainActivity;->V()Z

    move-result v8

    if-eqz v8, :cond_23

    iget-object v0, v6, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    const-string v8, "route"

    invoke-virtual {v2, v8, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8, v3}, La/U1;->c(Ljava/lang/String;La/y;)La/V1;

    move-result-object v15

    :cond_21
    move-object/from16 v17, v5

    goto/16 :goto_e

    :cond_22
    move-object/from16 v33, v9

    move-object/from16 v32, v10

    :cond_23
    iget-object v8, v6, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    if-nez v8, :cond_21

    iget-boolean v8, v3, La/y;->c:Z

    iget-boolean v9, v6, Lua/tehnika/monitor/MainActivity;->L:Z

    if-ne v8, v9, :cond_21

    if-eqz v8, :cond_24

    iget v8, v3, La/y;->f:I

    const/4 v9, 0x1

    if-ne v8, v9, :cond_21

    :cond_24
    if-eqz v0, :cond_21

    invoke-virtual {v6}, Lua/tehnika/monitor/MainActivity;->V()Z

    move-result v8

    if-eqz v8, :cond_21

    iget-object v8, v6, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    iget-object v9, v0, La/W1;->e:Ljava/lang/String;

    iget-object v10, v0, La/W1;->c:La/f0;

    iget-object v12, v10, La/f0;->a:Ljava/lang/String;

    iget v10, v10, La/f0;->e:I

    iget-object v4, v3, La/y;->a:Ljava/lang/String;

    move-object/from16 v21, v4

    iget v4, v3, La/y;->e:I

    move/from16 v22, v4

    move-object/from16 v17, v5

    move-object/from16 v16, v8

    move-object/from16 v18, v9

    move/from16 v20, v10

    move-object/from16 v19, v12

    invoke-virtual/range {v16 .. v22}, La/G1;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Z

    move-result v4

    if-nez v4, :cond_25

    iget-object v5, v6, Lua/tehnika/monitor/MainActivity;->z:La/e0;

    if-eqz v5, :cond_25

    iget-boolean v5, v6, Lua/tehnika/monitor/MainActivity;->L:Z

    if-nez v5, :cond_25

    iget-object v4, v6, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    iget-wide v8, v6, Lua/tehnika/monitor/MainActivity;->J:J

    iget-object v5, v0, La/W1;->e:Ljava/lang/String;

    iget-object v10, v0, La/W1;->c:La/f0;

    iget-object v12, v10, La/f0;->a:Ljava/lang/String;

    iget v10, v10, La/f0;->e:I
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1

    move-object/from16 v30, v3

    :try_start_b
    iget-object v3, v6, Lua/tehnika/monitor/MainActivity;->z:La/e0;

    invoke-virtual {v3}, La/e0;->o()Ljava/util/ArrayList;

    move-result-object v31

    move-object/from16 v23, v4

    move-object/from16 v27, v5

    move-wide/from16 v24, v8

    move/from16 v29, v10

    move-object/from16 v28, v12

    move-object/from16 v26, v17

    invoke-virtual/range {v23 .. v31}, La/G1;->b(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILa/y;Ljava/util/ArrayList;)Z

    move-result v4
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3

    move-object/from16 v17, v26

    move-object/from16 v3, v30

    goto :goto_d

    :catch_3
    move-exception v0

    move-object/from16 v3, v30

    goto/16 :goto_8

    :cond_25
    :goto_d
    if-eqz v4, :cond_26

    :try_start_c
    new-instance v15, La/V1;

    iget-object v4, v3, La/y;->a:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {v15, v0, v4, v5}, La/V1;-><init>(La/W1;Ljava/lang/String;Z)V

    :cond_26
    :goto_e
    if-nez v15, :cond_27

    move-object/from16 v0, v33

    invoke-virtual {v6, v11, v0, v3, v14}, Lua/tehnika/monitor/MainActivity;->Z(Ljava/lang/String;Ljava/lang/String;La/y;Ljava/lang/String;)V

    invoke-virtual {v6}, Lua/tehnika/monitor/MainActivity;->F()V

    goto/16 :goto_15

    :cond_27
    move-object/from16 v0, v33

    :goto_f
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_29

    iget-object v4, v6, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-eqz v4, :cond_29

    iget-object v4, v6, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eqz v4, :cond_29

    iget-object v4, v6, Lua/tehnika/monitor/MainActivity;->q:La/z;

    iget-object v5, v6, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-virtual {v4, v5}, La/z;->a(La/y;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_29

    iget-object v4, v6, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iget-object v4, v4, La/y;->a:Ljava/lang/String;

    iget-object v5, v3, La/y;->a:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    iget-object v4, v6, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iget v4, v4, La/y;->e:I

    iget v5, v3, La/y;->e:I

    if-ne v4, v5, :cond_29

    iget-object v4, v6, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-virtual {v4}, La/y;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, La/y;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    invoke-virtual {v6}, Lua/tehnika/monitor/MainActivity;->t()Z

    move-result v4

    if-nez v4, :cond_28

    invoke-virtual {v6, v11, v0, v3, v14}, Lua/tehnika/monitor/MainActivity;->Z(Ljava/lang/String;Ljava/lang/String;La/y;Ljava/lang/String;)V

    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    goto/16 :goto_15

    :cond_28
    iget-object v15, v6, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    :cond_29
    invoke-virtual {v6}, Lua/tehnika/monitor/MainActivity;->q()V

    const/4 v5, 0x0

    invoke-virtual {v6, v5}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    iget-object v0, v6, Lua/tehnika/monitor/MainActivity;->q:La/z;

    const-string v4, "manualV5"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_2a

    move-object/from16 v4, v32

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_2b

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2b

    if-nez v15, :cond_2b

    const/4 v5, 0x1

    goto :goto_10

    :cond_2a
    move-object/from16 v4, v32

    :cond_2b
    const/4 v5, 0x0

    :goto_10
    invoke-virtual {v0, v14, v3, v5}, La/z;->b(Ljava/lang/String;La/y;Z)V

    iget-object v0, v6, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    if-eqz v7, :cond_2c

    const/16 v5, 0x23

    goto :goto_11

    :cond_2c
    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_2d

    const/16 v5, 0x8

    goto :goto_11

    :cond_2d
    if-eqz v15, :cond_2e

    const/16 v5, 0xa

    goto :goto_11

    :cond_2e
    const/16 v5, 0x9

    :goto_11
    invoke-virtual {v0, v5}, La/k0;->c(I)V

    iput-object v15, v6, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    const/4 v5, 0x0

    iput-boolean v5, v6, Lua/tehnika/monitor/MainActivity;->k:Z

    iget-object v0, v6, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v0}, La/m1;->n()V

    iget-object v0, v6, Lua/tehnika/monitor/MainActivity;->g:La/x;

    const/4 v7, 0x0

    iput-object v7, v0, La/x;->c:Ljava/lang/Object;

    new-array v7, v5, [Ljava/lang/String;

    iput-object v7, v0, La/x;->d:Ljava/lang/Object;

    iput-object v3, v6, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2f

    move-object v0, v3

    goto :goto_12

    :cond_2f
    iget-object v0, v6, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v0, v0, La/w;->a:Ljava/lang/Object;

    check-cast v0, La/y;

    :goto_12
    iput-object v0, v6, Lua/tehnika/monitor/MainActivity;->Y:La/y;

    const/4 v9, 0x1

    iput-boolean v9, v6, Lua/tehnika/monitor/MainActivity;->j:Z

    invoke-virtual {v6}, Lua/tehnika/monitor/MainActivity;->n()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_1

    goto :goto_15

    :catch_4
    move-exception v0

    move v4, v13

    goto/16 :goto_9

    :catch_5
    move-exception v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto :goto_13

    :cond_30
    :try_start_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "\u041d\u0435\u043a\u043e\u0440\u0435\u043a\u0442\u043d\u0456 \u043f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u0438 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044f"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_5

    :goto_13
    instance-of v2, v0, Ljava/lang/IllegalArgumentException;

    if-eqz v2, :cond_31

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    :cond_31
    if-eqz v4, :cond_32

    const-string v0, "\u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, \u043f\u043e\u0440\u0442 \u0456 Unit ID"

    goto :goto_14

    :cond_32
    const-string v0, "\u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, SN, \u043f\u043e\u0440\u0442 \u0456 Unit ID"

    :goto_14
    invoke-virtual {v6, v11, v0, v3, v12}, Lua/tehnika/monitor/MainActivity;->Z(Ljava/lang/String;Ljava/lang/String;La/y;Ljava/lang/String;)V

    :cond_33
    :goto_15
    return-void

    :pswitch_5
    iget-object v0, v1, La/P0;->b:La/X0;

    iget-object v2, v1, La/P0;->c:Ljava/lang/String;

    if-eqz v2, :cond_36

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    sget v3, Lua/tehnika/monitor/MainActivity;->e0:I

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v3, :cond_34

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    :goto_16
    move-object v3, v0

    goto :goto_17

    :cond_34
    iget-object v0, v3, La/d1;->c:[La/m1;

    const/16 v34, 0x0

    aget-object v0, v0, v34

    goto :goto_16

    :goto_17
    monitor-enter v3

    :try_start_e
    iget-object v0, v3, La/m1;->w:La/k1;

    if-eqz v0, :cond_35

    iget-object v0, v3, La/m1;->w:La/k1;

    iget-object v0, v0, La/k1;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    const/4 v7, 0x0

    iput-object v7, v3, La/m1;->w:La/k1;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    goto :goto_18

    :catchall_1
    move-exception v0

    goto :goto_19

    :cond_35
    :goto_18
    monitor-exit v3

    goto :goto_1a

    :goto_19
    :try_start_f
    monitor-exit v3
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    throw v0

    :cond_36
    :goto_1a
    return-void

    :pswitch_6
    move-object v7, v3

    iget-object v2, v1, La/P0;->b:La/X0;

    iget-object v3, v1, La/P0;->c:Ljava/lang/String;

    iget-object v4, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    sget v5, Lua/tehnika/monitor/MainActivity;->e0:I

    invoke-virtual {v4}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v4

    if-eqz v4, :cond_37

    goto/16 :goto_1f

    :cond_37
    if-eqz v3, :cond_3d

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3d

    iget-object v0, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->q:La/z;

    monitor-enter v4

    :try_start_10
    iget-boolean v0, v4, La/z;->f:Z

    if-eqz v0, :cond_38

    invoke-virtual {v4, v3}, La/z;->d(Ljava/lang/String;)La/y;

    move-result-object v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    goto :goto_1b

    :catchall_2
    move-exception v0

    goto :goto_1d

    :cond_38
    move-object v3, v7

    :goto_1b
    monitor-exit v4

    if-eqz v3, :cond_3f

    iget-object v0, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-ne v3, v0, :cond_3f

    iget-object v0, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-nez v0, :cond_39

    goto :goto_1f

    :cond_39
    iget-object v0, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v4, v0, Lua/tehnika/monitor/MainActivity;->R:Z

    if-eqz v4, :cond_3c

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->t()Z

    move-result v0

    if-nez v0, :cond_3a

    goto :goto_1c

    :cond_3a
    iget-object v0, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    iget-boolean v0, v0, La/V1;->e:Z

    if-eqz v0, :cond_3b

    iget-object v0, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/16 v4, 0x2e

    invoke-virtual {v0, v4}, La/k0;->c(I)V

    :cond_3b
    iget-object v0, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    const/4 v9, 0x1

    iput-boolean v9, v0, Lua/tehnika/monitor/MainActivity;->b0:Z

    invoke-virtual {v2, v3}, La/X0;->a(La/y;)V

    goto :goto_1e

    :cond_3c
    :goto_1c
    iget-object v0, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v0, v3}, Lua/tehnika/monitor/MainActivity;->R(La/y;)V

    goto :goto_1f

    :goto_1d
    :try_start_11
    monitor-exit v4
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_2

    throw v0

    :cond_3d
    iget-object v3, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v3, v3, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-eqz v3, :cond_3e

    iget-object v3, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v3, v3, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    iget-boolean v3, v3, La/V1;->e:Z

    if-eqz v3, :cond_3e

    iget-object v3, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v3, v3, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    invoke-virtual {v3, v0}, La/k0;->c(I)V

    :cond_3e
    :goto_1e
    iget-object v0, v2, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    const/4 v9, 0x1

    invoke-virtual {v0, v9}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    :cond_3f
    :goto_1f
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
