.class public final synthetic La/h0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/r0;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(La/r0;Ljava/lang/String;I)V
    .locals 0

    iput p3, p0, La/h0;->a:I

    iput-object p1, p0, La/h0;->b:La/r0;

    iput-object p2, p0, La/h0;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 23

    move-object/from16 v1, p0

    const/16 v0, 0x800

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    iget v5, v1, La/h0;->a:I

    packed-switch v5, :pswitch_data_0

    iget-object v5, v1, La/h0;->b:La/r0;

    iget-object v6, v1, La/h0;->c:Ljava/lang/String;

    iget-object v8, v5, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v5, v8, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v5, :cond_6

    iget-boolean v5, v8, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v5, :cond_6

    if-eqz v6, :cond_6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v0, :cond_0

    goto/16 :goto_1

    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "id"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v5, "members"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    const-string v6, "[0-9]{1,15}"

    invoke-virtual {v9, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v7, 0x2

    if-eq v6, v7, :cond_1

    goto/16 :goto_1

    :cond_1
    new-array v6, v7, [La/a;

    move v10, v2

    :goto_0
    if-lt v10, v7, :cond_4

    aget-object v5, v6, v2

    aget-object v7, v6, v4

    if-eq v5, v7, :cond_6

    invoke-virtual {v8}, Lua/tehnika/monitor/MainActivity;->L()Z

    move-result v5
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, ""

    if-eqz v5, :cond_2

    :try_start_1
    aget-object v5, v6, v2

    aget-object v10, v6, v4

    invoke-static {v5, v10}, Lua/tehnika/monitor/MainActivity;->r(La/a;La/a;)Ljava/lang/String;

    move-result-object v5

    iget-object v10, v8, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    const-string v11, "simpleScope"

    invoke-interface {v10, v11, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    goto/16 :goto_1

    :cond_2
    iget-object v5, v8, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-eqz v5, :cond_3

    iget-object v5, v5, La/x0;->a:Ljava/lang/String;

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v5, v8, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    iget-object v5, v5, La/x0;->b:[La/a;

    aget-object v10, v5, v2

    aget-object v11, v6, v2

    if-ne v10, v11, :cond_3

    aget-object v5, v5, v4

    aget-object v10, v6, v4

    if-ne v5, v10, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v8}, Lua/tehnika/monitor/MainActivity;->i()V

    invoke-virtual {v8, v2}, Lua/tehnika/monitor/MainActivity;->h(Z)V

    iget-object v5, v8, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {v5}, La/b;->c()V

    iget-object v5, v8, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    invoke-virtual {v5}, La/H0;->j()V

    new-instance v5, La/x0;

    aget-object v10, v6, v2

    aget-object v11, v6, v4

    const-string v12, "sum"

    const-string v13, "mode"

    invoke-virtual {v0, v13, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, La/x0;-><init>(Lua/tehnika/monitor/MainActivity;Ljava/lang/String;La/a;La/a;Z)V

    iput-object v7, v8, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    iput-object v3, v8, Lua/tehnika/monitor/MainActivity;->x:La/W0;

    aget-object v0, v6, v2

    iput-object v0, v8, Lua/tehnika/monitor/MainActivity;->M:La/a;

    iput-object v0, v8, Lua/tehnika/monitor/MainActivity;->N:La/a;

    iput-boolean v4, v8, Lua/tehnika/monitor/MainActivity;->j:Z

    iput-boolean v2, v8, Lua/tehnika/monitor/MainActivity;->k:Z

    iput-object v3, v8, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iput-object v3, v8, Lua/tehnika/monitor/MainActivity;->P:La/e;

    invoke-virtual {v8}, Lua/tehnika/monitor/MainActivity;->f()V

    goto :goto_1

    :cond_4
    invoke-virtual {v5, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    iget-object v12, v8, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    const-string v13, "serial"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "unit"

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v12, v13, v11}, La/D0;->a(Ljava/lang/String;I)La/a;

    move-result-object v11

    aput-object v11, v6, v10
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v11, :cond_5

    goto :goto_1

    :cond_5
    add-int/2addr v10, v4

    goto/16 :goto_0

    :catch_0
    :cond_6
    :goto_1
    return-void

    :pswitch_0
    iget-object v0, v1, La/h0;->b:La/r0;

    iget-object v2, v1, La/h0;->c:Ljava/lang/String;

    iget-object v5, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v5, v5, Lua/tehnika/monitor/MainActivity;->M:La/a;

    if-eqz v5, :cond_7

    if-eqz v2, :cond_7

    iget-object v5, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v6, v5, Lua/tehnika/monitor/MainActivity;->o:La/b;

    iget-object v5, v5, Lua/tehnika/monitor/MainActivity;->M:La/a;

    invoke-virtual {v6, v5}, La/b;->a(La/a;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    iget-object v5, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v5}, Lua/tehnika/monitor/MainActivity;->k()Z

    move-result v5

    if-nez v5, :cond_7

    iget-object v0, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->M:La/a;

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {v3, v2}, La/b;->a(La/a;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "error"

    const-string v6, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-virtual {v0, v5, v6, v2, v3}, Lua/tehnika/monitor/MainActivity;->K(Ljava/lang/String;Ljava/lang/String;La/a;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lua/tehnika/monitor/MainActivity;->h(Z)V

    goto :goto_4

    :cond_7
    iget-object v5, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v5, v5, Lua/tehnika/monitor/MainActivity;->o:La/b;

    monitor-enter v5

    :try_start_2
    iget-object v6, v5, La/b;->a:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_9

    iget-object v6, v5, La/b;->a:Ljava/lang/String;

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    iget-object v2, v5, La/b;->b:La/a;

    if-eqz v2, :cond_9

    iget-boolean v6, v5, La/b;->c:Z

    if-eqz v6, :cond_9

    iget-boolean v6, v5, La/b;->d:Z

    if-eqz v6, :cond_8

    goto :goto_2

    :cond_8
    iput-boolean v4, v5, La/b;->d:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v5

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_5

    :cond_9
    :goto_2
    monitor-exit v5

    move-object v2, v3

    :goto_3
    if-eqz v2, :cond_a

    iget-object v4, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v4, v4, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, La/a;->b()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v4, La/D0;->b:Ljava/lang/Object;

    check-cast v6, Ljava/util/LinkedHashMap;

    invoke-interface {v6, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v2, v4, La/D0;->a:La/a;

    iget-object v4, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iput-object v2, v4, Lua/tehnika/monitor/MainActivity;->N:La/a;

    iget-object v2, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iput-object v3, v2, Lua/tehnika/monitor/MainActivity;->x:La/W0;

    iget-object v2, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    invoke-virtual {v2, v3}, Lua/tehnika/monitor/MainActivity;->E(La/D0;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    const-string v2, "onSavedConnections"

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    invoke-static {v3}, Lua/tehnika/monitor/MainActivity;->F(La/D0;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_a
    :goto_4
    return-void

    :goto_5
    :try_start_3
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    :pswitch_1
    iget-object v0, v1, La/h0;->b:La/r0;

    iget-object v0, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    iget-object v5, v1, La/h0;->c:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-virtual {v0, v2}, Lua/tehnika/monitor/MainActivity;->h(Z)V

    const-string v2, "cancelled"

    const-string v4, "\u041f\u043e\u0448\u0443\u043a \u0437\u0443\u043f\u0438\u043d\u0435\u043d\u043e"

    invoke-virtual {v0, v2, v4, v3, v3}, Lua/tehnika/monitor/MainActivity;->p(Ljava/lang/String;Ljava/lang/String;La/B;La/C;)V

    :cond_b
    return-void

    :pswitch_2
    iget-object v5, v1, La/h0;->b:La/r0;

    iget-object v6, v1, La/h0;->c:Ljava/lang/String;

    iget-object v7, v5, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v8, v7, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v8, :cond_1c

    invoke-virtual {v7}, Lua/tehnika/monitor/MainActivity;->L()Z

    move-result v7

    if-nez v7, :cond_1c

    iget-object v5, v5, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    const-string v7, "profileChoice"

    const-string v8, "fromSaved"

    const-string v9, "error"

    const-string v10, ""

    if-eqz v6, :cond_19

    :try_start_4
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v11

    if-gt v11, v0, :cond_19

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v11, "modbus-tcp"

    const-string v12, "transport"

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_6

    :try_start_5
    const-string v12, "attempt"

    invoke-virtual {v0, v12, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    :try_start_6
    invoke-virtual {v0, v8, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v13
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    if-eqz v13, :cond_10

    :try_start_7
    iget-object v6, v5, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    const-string v13, "serial"

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "unit"

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v6, v13, v14}, La/D0;->a(Ljava/lang/String;I)La/a;

    move-result-object v6
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    if-eqz v6, :cond_f

    :try_start_8
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_e

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v13, v6, La/a;->b:Ljava/lang/String;

    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_c

    goto :goto_7

    :cond_c
    iget-boolean v13, v6, La/a;->c:Z

    if-eqz v13, :cond_d

    iget v13, v6, La/a;->e:I

    iget v14, v6, La/a;->f:I

    iget-object v15, v6, La/a;->a:Ljava/lang/String;

    move/from16 v18, v14

    new-instance v14, La/a;

    const/16 v16, 0x0

    const/16 v20, 0x1

    move-object/from16 v19, v7

    move/from16 v17, v13

    invoke-direct/range {v14 .. v20}, La/a;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    :goto_6
    move-object v6, v14

    goto :goto_7

    :cond_d
    move-object/from16 v19, v7

    new-instance v14, La/a;

    invoke-virtual {v6}, La/a;->d()Ljava/lang/String;

    move-result-object v16

    iget-object v15, v6, La/a;->a:Ljava/lang/String;

    iget v7, v6, La/a;->e:I

    iget v13, v6, La/a;->f:I

    const/16 v20, 0x0

    move/from16 v17, v7

    move/from16 v18, v13

    invoke-direct/range {v14 .. v20}, La/a;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    goto :goto_6

    :cond_e
    :goto_7
    move-object/from16 v16, v10

    goto :goto_a

    :goto_8
    move-object v3, v6

    :goto_9
    move v2, v11

    move-object v10, v12

    goto/16 :goto_e

    :catch_1
    move-exception v0

    goto :goto_8

    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "\u0426\u0435\u0439 \u0456\u043d\u0432\u0435\u0440\u0442\u043e\u0440 \u0443\u0436\u0435 \u043d\u0435 \u0437\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u043e"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    :catch_2
    move-exception v0

    goto :goto_9

    :cond_10
    :try_start_9
    invoke-static {v6}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;)La/a;

    move-result-object v6
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_4

    :try_start_a
    const-string v7, "searchId"

    invoke-virtual {v0, v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_7

    :goto_a
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v7
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1

    const-string v10, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    if-nez v7, :cond_14

    :try_start_b
    iget-object v7, v5, Lua/tehnika/monitor/MainActivity;->w:La/W0;

    iget-boolean v13, v6, La/a;->c:Z

    iget-boolean v14, v5, Lua/tehnika/monitor/MainActivity;->F:Z

    if-ne v13, v14, :cond_12

    if-eqz v13, :cond_11

    iget v13, v6, La/a;->f:I

    if-ne v13, v4, :cond_12

    :cond_11
    if-eqz v7, :cond_12

    invoke-virtual {v5}, Lua/tehnika/monitor/MainActivity;->G()Z

    move-result v13

    if-eqz v13, :cond_12

    iget-object v13, v5, Lua/tehnika/monitor/MainActivity;->p:La/T0;

    iget-object v15, v7, La/W0;->e:Ljava/lang/String;

    iget-object v14, v7, La/W0;->c:La/C;

    iget-object v3, v14, La/C;->a:Ljava/lang/String;

    iget v14, v14, La/C;->d:I

    iget-object v2, v6, La/a;->a:Ljava/lang/String;

    iget v4, v6, La/a;->e:I

    move-object/from16 v18, v2

    move/from16 v19, v4

    move/from16 v17, v14

    move-object/from16 v14, v16

    move-object/from16 v16, v3

    invoke-virtual/range {v13 .. v19}, La/T0;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Z

    move-result v2

    move-object/from16 v16, v14

    if-nez v2, :cond_13

    iget-object v3, v5, Lua/tehnika/monitor/MainActivity;->v:La/B;

    if-eqz v3, :cond_13

    iget-boolean v3, v5, Lua/tehnika/monitor/MainActivity;->F:Z

    if-nez v3, :cond_13

    iget-object v13, v5, Lua/tehnika/monitor/MainActivity;->p:La/T0;

    iget-wide v14, v5, Lua/tehnika/monitor/MainActivity;->D:J

    iget-object v2, v7, La/W0;->e:Ljava/lang/String;

    iget-object v3, v7, La/W0;->c:La/C;

    iget-object v4, v3, La/C;->a:Ljava/lang/String;

    iget v3, v3, La/C;->d:I

    move-object/from16 v17, v2

    iget-object v2, v5, Lua/tehnika/monitor/MainActivity;->v:La/B;

    invoke-virtual {v2}, La/B;->h()Ljava/util/ArrayList;

    move-result-object v21
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1

    move/from16 v19, v3

    move-object/from16 v18, v4

    move-object/from16 v20, v6

    :try_start_c
    invoke-virtual/range {v13 .. v21}, La/T0;->b(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILa/a;Ljava/util/ArrayList;)Z

    move-result v2
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_3

    move-object/from16 v6, v20

    goto :goto_b

    :catch_3
    move-exception v0

    move-object/from16 v6, v20

    goto/16 :goto_8

    :cond_12
    const/4 v2, 0x0

    :cond_13
    :goto_b
    if-nez v2, :cond_15

    :try_start_d
    invoke-virtual {v5, v9, v10, v6, v12}, Lua/tehnika/monitor/MainActivity;->K(Ljava/lang/String;Ljava/lang/String;La/a;Ljava/lang/String;)V

    invoke-virtual {v5}, Lua/tehnika/monitor/MainActivity;->v()V

    goto/16 :goto_10

    :cond_14
    const/4 v7, 0x0

    :cond_15
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_17

    iget-object v2, v5, Lua/tehnika/monitor/MainActivity;->x:La/W0;

    if-eqz v2, :cond_17

    iget-object v2, v5, Lua/tehnika/monitor/MainActivity;->M:La/a;

    if-eqz v2, :cond_17

    iget-object v2, v5, Lua/tehnika/monitor/MainActivity;->o:La/b;

    iget-object v3, v5, Lua/tehnika/monitor/MainActivity;->M:La/a;

    invoke-virtual {v2, v3}, La/b;->a(La/a;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_17

    iget-object v2, v5, Lua/tehnika/monitor/MainActivity;->M:La/a;

    iget-object v2, v2, La/a;->a:Ljava/lang/String;

    iget-object v3, v6, La/a;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    iget-object v2, v5, Lua/tehnika/monitor/MainActivity;->M:La/a;

    iget v2, v2, La/a;->e:I

    iget v3, v6, La/a;->e:I

    if-ne v2, v3, :cond_17

    iget-object v2, v5, Lua/tehnika/monitor/MainActivity;->M:La/a;

    invoke-virtual {v2}, La/a;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6}, La/a;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-virtual {v5}, Lua/tehnika/monitor/MainActivity;->k()Z

    move-result v2

    if-nez v2, :cond_16

    invoke-virtual {v5, v9, v10, v6, v12}, Lua/tehnika/monitor/MainActivity;->K(Ljava/lang/String;Ljava/lang/String;La/a;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Lua/tehnika/monitor/MainActivity;->h(Z)V

    goto :goto_10

    :cond_16
    iget-object v7, v5, Lua/tehnika/monitor/MainActivity;->x:La/W0;

    :cond_17
    invoke-virtual {v5}, Lua/tehnika/monitor/MainActivity;->i()V

    const/4 v2, 0x0

    invoke-virtual {v5, v2}, Lua/tehnika/monitor/MainActivity;->h(Z)V

    iget-object v3, v5, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {v3, v12, v6}, La/b;->b(Ljava/lang/String;La/a;)V

    iput-object v7, v5, Lua/tehnika/monitor/MainActivity;->x:La/W0;

    iput-boolean v2, v5, Lua/tehnika/monitor/MainActivity;->k:Z

    iget-object v3, v5, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    invoke-virtual {v3}, La/H0;->j()V

    iget-object v3, v5, Lua/tehnika/monitor/MainActivity;->g:La/I0;

    const/4 v4, 0x0

    iput-object v4, v3, La/I0;->b:Ljava/lang/Runnable;

    new-array v4, v2, [Ljava/lang/String;

    iput-object v4, v3, La/I0;->c:[Ljava/lang/String;

    iput-object v6, v5, Lua/tehnika/monitor/MainActivity;->M:La/a;

    invoke-virtual {v0, v8, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_18

    move-object v0, v6

    goto :goto_c

    :cond_18
    iget-object v0, v5, Lua/tehnika/monitor/MainActivity;->G:La/D0;

    iget-object v0, v0, La/D0;->a:La/a;

    :goto_c
    iput-object v0, v5, Lua/tehnika/monitor/MainActivity;->N:La/a;

    const/4 v0, 0x1

    iput-boolean v0, v5, Lua/tehnika/monitor/MainActivity;->j:Z

    invoke-virtual {v5}, Lua/tehnika/monitor/MainActivity;->f()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_1

    goto :goto_10

    :catch_4
    move-exception v0

    move v2, v11

    move-object v10, v12

    :goto_d
    const/4 v3, 0x0

    goto :goto_e

    :catch_5
    move-exception v0

    move v2, v11

    goto :goto_d

    :catch_6
    move-exception v0

    const/4 v2, 0x0

    goto :goto_d

    :cond_19
    :try_start_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "\u041d\u0435\u043a\u043e\u0440\u0435\u043a\u0442\u043d\u0456 \u043f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u0438 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044f"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_6

    :goto_e
    instance-of v4, v0, Ljava/lang/IllegalArgumentException;

    if-eqz v4, :cond_1a

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_1a
    if-eqz v2, :cond_1b

    const-string v0, "\u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, \u043f\u043e\u0440\u0442 \u0456 Unit ID"

    goto :goto_f

    :cond_1b
    const-string v0, "\u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, SN, \u043f\u043e\u0440\u0442 \u0456 Unit ID"

    :goto_f
    invoke-virtual {v5, v9, v0, v3, v10}, Lua/tehnika/monitor/MainActivity;->K(Ljava/lang/String;Ljava/lang/String;La/a;Ljava/lang/String;)V

    :cond_1c
    :goto_10
    return-void

    :pswitch_3
    iget-object v0, v1, La/h0;->b:La/r0;

    iget-object v2, v1, La/h0;->c:Ljava/lang/String;

    if-eqz v2, :cond_1f

    iget-object v0, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    sget v3, Lua/tehnika/monitor/MainActivity;->Q:I

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-nez v3, :cond_1d

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    :goto_11
    move-object v3, v0

    goto :goto_12

    :cond_1d
    iget-object v0, v3, La/x0;->c:[La/H0;

    const/16 v22, 0x0

    aget-object v0, v0, v22

    goto :goto_11

    :goto_12
    monitor-enter v3

    :try_start_f
    iget-object v0, v3, La/H0;->n:La/F0;

    if-eqz v0, :cond_1e

    iget-object v0, v3, La/H0;->n:La/F0;

    iget-object v0, v0, La/F0;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 v4, 0x0

    iput-object v4, v3, La/H0;->n:La/F0;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    goto :goto_13

    :catchall_1
    move-exception v0

    goto :goto_14

    :cond_1e
    :goto_13
    monitor-exit v3

    goto :goto_15

    :goto_14
    :try_start_10
    monitor-exit v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    throw v0

    :cond_1f
    :goto_15
    return-void

    :pswitch_4
    iget-object v0, v1, La/h0;->b:La/r0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v2, Lua/tehnika/monitor/MainActivity;->Q:I

    iget-object v0, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v2, 0x22c3

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, La/h0;->c:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-virtual {v0, v2, v3, v4}, Lua/tehnika/monitor/MainActivity;->l(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
