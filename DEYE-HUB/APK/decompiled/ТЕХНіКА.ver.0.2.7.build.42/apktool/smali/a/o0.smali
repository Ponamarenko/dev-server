.class public final synthetic La/o0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/y0;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(La/y0;Ljava/lang/String;I)V
    .locals 0

    iput p3, p0, La/o0;->a:I

    iput-object p1, p0, La/o0;->b:La/y0;

    iput-object p2, p0, La/o0;->c:Ljava/lang/String;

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

    iget v5, v1, La/o0;->a:I

    packed-switch v5, :pswitch_data_0

    iget-object v5, v1, La/o0;->b:La/y0;

    iget-object v6, v1, La/o0;->c:Ljava/lang/String;

    iget-object v8, v5, La/y0;->a:Lua/tehnika/monitor/MainActivity;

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

    invoke-virtual {v8}, Lua/tehnika/monitor/MainActivity;->R()Z

    move-result v5
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, ""

    if-eqz v5, :cond_2

    :try_start_1
    aget-object v5, v6, v2

    aget-object v10, v6, v4

    invoke-static {v5, v10}, Lua/tehnika/monitor/MainActivity;->w(La/a;La/a;)Ljava/lang/String;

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
    iget-object v5, v8, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-eqz v5, :cond_3

    iget-object v5, v5, La/F0;->a:Ljava/lang/String;

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v5, v8, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    iget-object v5, v5, La/F0;->b:[La/a;

    aget-object v10, v5, v2

    aget-object v11, v6, v2

    if-ne v10, v11, :cond_3

    aget-object v5, v5, v4

    aget-object v10, v6, v4

    if-ne v5, v10, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v8}, Lua/tehnika/monitor/MainActivity;->l()V

    invoke-virtual {v8, v2}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    iget-object v5, v8, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {v5}, La/b;->c()V

    iget-object v5, v8, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    invoke-virtual {v5}, La/O0;->k()V

    iget-object v5, v8, Lua/tehnika/monitor/MainActivity;->K:La/I;

    const/16 v10, 0x9

    invoke-virtual {v5, v10}, La/I;->f(I)V

    new-instance v5, La/F0;

    aget-object v10, v6, v2

    aget-object v11, v6, v4

    const-string v12, "sum"

    const-string v13, "mode"

    invoke-virtual {v0, v13, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, La/F0;-><init>(Lua/tehnika/monitor/MainActivity;Ljava/lang/String;La/a;La/a;Z)V

    iput-object v7, v8, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    iput-object v3, v8, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    aget-object v0, v6, v2

    iput-object v0, v8, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iput-object v0, v8, Lua/tehnika/monitor/MainActivity;->P:La/a;

    iput-boolean v4, v8, Lua/tehnika/monitor/MainActivity;->j:Z

    iput-boolean v2, v8, Lua/tehnika/monitor/MainActivity;->k:Z

    iput-object v3, v8, Lua/tehnika/monitor/MainActivity;->Q:La/a;

    iput-object v3, v8, Lua/tehnika/monitor/MainActivity;->R:La/e;

    invoke-virtual {v8}, Lua/tehnika/monitor/MainActivity;->i()V

    goto :goto_1

    :cond_4
    invoke-virtual {v5, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    iget-object v12, v8, Lua/tehnika/monitor/MainActivity;->I:La/I;

    const-string v13, "serial"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "unit"

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v12, v13, v11}, La/I;->e(Ljava/lang/String;I)La/a;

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
    iget-object v0, v1, La/o0;->b:La/y0;

    iget-object v2, v1, La/o0;->c:Ljava/lang/String;

    iget-object v5, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v5, v5, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-eqz v5, :cond_7

    if-eqz v2, :cond_7

    iget-object v5, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v6, v5, Lua/tehnika/monitor/MainActivity;->o:La/b;

    iget-object v5, v5, Lua/tehnika/monitor/MainActivity;->O:La/a;

    invoke-virtual {v6, v5}, La/b;->a(La/a;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    iget-object v5, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v5}, Lua/tehnika/monitor/MainActivity;->o()Z

    move-result v5

    if-nez v5, :cond_7

    iget-object v0, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    const/16 v3, 0x14

    iget-object v5, v0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    invoke-virtual {v5, v3}, La/I;->f(I)V

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->o:La/b;

    invoke-virtual {v3, v2}, La/b;->a(La/a;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "error"

    const-string v6, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    invoke-virtual {v0, v5, v6, v2, v3}, Lua/tehnika/monitor/MainActivity;->Q(Ljava/lang/String;Ljava/lang/String;La/a;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    goto :goto_4

    :cond_7
    iget-object v5, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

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

    iget-object v4, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v4, v4, Lua/tehnika/monitor/MainActivity;->I:La/I;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, La/a;->b()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v4, La/I;->a:Ljava/lang/Object;

    check-cast v6, Ljava/util/LinkedHashMap;

    invoke-interface {v6, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v2, v4, La/I;->b:Ljava/lang/Object;

    iget-object v4, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iput-object v2, v4, Lua/tehnika/monitor/MainActivity;->P:La/a;

    iget-object v2, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iput-object v3, v2, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    iget-object v2, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->I:La/I;

    invoke-virtual {v2, v3}, Lua/tehnika/monitor/MainActivity;->K(La/I;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    const-string v2, "onSavedConnections"

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->I:La/I;

    invoke-static {v3}, Lua/tehnika/monitor/MainActivity;->L(La/I;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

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
    iget-object v0, v1, La/o0;->b:La/y0;

    iget-object v0, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v4, v0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    iget-object v5, v1, La/o0;->c:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-virtual {v0, v2}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    const-string v2, "cancelled"

    const-string v4, "\u041f\u043e\u0448\u0443\u043a \u0437\u0443\u043f\u0438\u043d\u0435\u043d\u043e"

    invoke-virtual {v0, v2, v4, v3, v3}, Lua/tehnika/monitor/MainActivity;->u(Ljava/lang/String;Ljava/lang/String;La/D;La/E;)V

    :cond_b
    return-void

    :pswitch_2
    iget-object v5, v1, La/o0;->b:La/y0;

    iget-object v6, v1, La/o0;->c:Ljava/lang/String;

    iget-object v7, v5, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v8, v7, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v8, :cond_22

    invoke-virtual {v7}, Lua/tehnika/monitor/MainActivity;->R()Z

    move-result v7

    if-nez v7, :cond_22

    iget-object v5, v5, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    const-string v7, "profileChoice"

    const-string v8, "fromSaved"

    const-string v9, "error"

    const-string v10, ""

    if-eqz v6, :cond_1f

    :try_start_4
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v11

    if-gt v11, v0, :cond_1f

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
    iget-object v6, v5, Lua/tehnika/monitor/MainActivity;->I:La/I;

    const-string v13, "serial"

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "unit"

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v6, v13, v14}, La/I;->e(Ljava/lang/String;I)La/a;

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
    move-object v14, v10

    goto :goto_a

    :goto_8
    move-object v3, v6

    :goto_9
    move v2, v11

    move-object v10, v12

    goto/16 :goto_13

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
    invoke-static {v6}, Lua/tehnika/monitor/MainActivity;->D(Ljava/lang/String;)La/a;

    move-result-object v6
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_4

    :try_start_a
    const-string v7, "searchId"

    invoke-virtual {v0, v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object v14, v7

    :goto_a
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v7
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1

    const-string v13, "\u041c\u0435\u0440\u0435\u0436\u0430 \u0437\u043c\u0456\u043d\u0438\u043b\u0430\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438 \u043f\u043e\u0448\u0443\u043a"

    if-nez v7, :cond_16

    :try_start_b
    iget-object v7, v5, Lua/tehnika/monitor/MainActivity;->w:La/i1;

    iget-object v15, v5, Lua/tehnika/monitor/MainActivity;->z:La/g1;

    if-eqz v15, :cond_11

    iget-object v15, v5, Lua/tehnika/monitor/MainActivity;->p:La/a1;

    iget-wide v2, v5, Lua/tehnika/monitor/MainActivity;->F:J

    invoke-virtual {v15, v2, v3, v14}, La/a1;->d(JLjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-virtual {v5}, Lua/tehnika/monitor/MainActivity;->M()Z

    move-result v2

    if-eqz v2, :cond_11

    iget-object v2, v5, Lua/tehnika/monitor/MainActivity;->z:La/g1;

    const-string v3, "route"

    invoke-virtual {v0, v3, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v6}, La/g1;->c(Ljava/lang/String;La/a;)La/h1;

    move-result-object v2

    move-object v3, v2

    move-object v2, v13

    move-object/from16 v16, v14

    goto/16 :goto_e

    :cond_11
    iget-object v2, v5, Lua/tehnika/monitor/MainActivity;->z:La/g1;

    if-nez v2, :cond_12

    iget-boolean v2, v6, La/a;->c:Z

    iget-boolean v3, v5, Lua/tehnika/monitor/MainActivity;->H:Z

    if-ne v2, v3, :cond_12

    if-eqz v2, :cond_13

    iget v2, v6, La/a;->f:I

    if-ne v2, v4, :cond_12

    goto :goto_b

    :cond_12
    move-object v2, v13

    move-object/from16 v16, v14

    goto/16 :goto_d

    :cond_13
    :goto_b
    if-eqz v7, :cond_12

    invoke-virtual {v5}, Lua/tehnika/monitor/MainActivity;->M()Z

    move-result v2

    if-eqz v2, :cond_12

    move-object v2, v13

    iget-object v13, v5, Lua/tehnika/monitor/MainActivity;->p:La/a1;

    iget-object v15, v7, La/i1;->e:Ljava/lang/String;

    iget-object v3, v7, La/i1;->c:La/E;

    iget-object v10, v3, La/E;->a:Ljava/lang/String;

    iget v3, v3, La/E;->e:I

    iget-object v4, v6, La/a;->a:Ljava/lang/String;

    move-object/from16 v16, v2

    iget v2, v6, La/a;->e:I

    move/from16 v19, v2

    move/from16 v17, v3

    move-object/from16 v18, v4

    move-object/from16 v2, v16

    move-object/from16 v16, v10

    invoke-virtual/range {v13 .. v19}, La/a1;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Z

    move-result v3

    move-object/from16 v16, v14

    if-nez v3, :cond_14

    iget-object v4, v5, Lua/tehnika/monitor/MainActivity;->v:La/D;

    if-eqz v4, :cond_14

    iget-boolean v4, v5, Lua/tehnika/monitor/MainActivity;->H:Z

    if-nez v4, :cond_14

    iget-object v13, v5, Lua/tehnika/monitor/MainActivity;->p:La/a1;

    iget-wide v14, v5, Lua/tehnika/monitor/MainActivity;->F:J

    iget-object v3, v7, La/i1;->e:Ljava/lang/String;

    iget-object v4, v7, La/i1;->c:La/E;

    iget-object v10, v4, La/E;->a:Ljava/lang/String;

    iget v4, v4, La/E;->e:I

    move-object/from16 v17, v3

    iget-object v3, v5, Lua/tehnika/monitor/MainActivity;->v:La/D;

    invoke-virtual {v3}, La/D;->j()Ljava/util/ArrayList;

    move-result-object v21
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1

    move/from16 v19, v4

    move-object/from16 v20, v6

    move-object/from16 v18, v10

    :try_start_c
    invoke-virtual/range {v13 .. v21}, La/a1;->b(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILa/a;Ljava/util/ArrayList;)Z

    move-result v3
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_3

    move-object/from16 v6, v20

    goto :goto_c

    :catch_3
    move-exception v0

    move-object/from16 v6, v20

    goto/16 :goto_8

    :cond_14
    :goto_c
    if-eqz v3, :cond_15

    :try_start_d
    new-instance v3, La/h1;

    iget-object v4, v6, La/a;->a:Ljava/lang/String;

    invoke-direct {v3, v7, v4}, La/h1;-><init>(La/i1;Ljava/lang/String;)V

    goto :goto_e

    :cond_15
    :goto_d
    const/4 v3, 0x0

    :goto_e
    if-nez v3, :cond_17

    invoke-virtual {v5, v9, v2, v6, v12}, Lua/tehnika/monitor/MainActivity;->Q(Ljava/lang/String;Ljava/lang/String;La/a;Ljava/lang/String;)V

    invoke-virtual {v5}, Lua/tehnika/monitor/MainActivity;->A()V

    goto/16 :goto_15

    :cond_16
    move-object v2, v13

    move-object/from16 v16, v14

    const/4 v3, 0x0

    :cond_17
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_19

    iget-object v4, v5, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    if-eqz v4, :cond_19

    iget-object v4, v5, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-eqz v4, :cond_19

    iget-object v4, v5, Lua/tehnika/monitor/MainActivity;->o:La/b;

    iget-object v7, v5, Lua/tehnika/monitor/MainActivity;->O:La/a;

    invoke-virtual {v4, v7}, La/b;->a(La/a;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_19

    iget-object v4, v5, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iget-object v4, v4, La/a;->a:Ljava/lang/String;

    iget-object v7, v6, La/a;->a:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    iget-object v4, v5, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iget v4, v4, La/a;->e:I

    iget v7, v6, La/a;->e:I

    if-ne v4, v7, :cond_19

    iget-object v4, v5, Lua/tehnika/monitor/MainActivity;->O:La/a;

    invoke-virtual {v4}, La/a;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6}, La/a;->b()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    invoke-virtual {v5}, Lua/tehnika/monitor/MainActivity;->o()Z

    move-result v3

    if-nez v3, :cond_18

    invoke-virtual {v5, v9, v2, v6, v12}, Lua/tehnika/monitor/MainActivity;->Q(Ljava/lang/String;Ljava/lang/String;La/a;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    goto/16 :goto_15

    :cond_18
    iget-object v3, v5, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    :cond_19
    invoke-virtual {v5}, Lua/tehnika/monitor/MainActivity;->l()V

    const/4 v2, 0x0

    invoke-virtual {v5, v2}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    iget-object v4, v5, Lua/tehnika/monitor/MainActivity;->o:La/b;

    const-string v7, "manualV5"

    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_1a

    invoke-virtual {v0, v8, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_1a

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1a

    if-nez v3, :cond_1a

    const/4 v2, 0x1

    goto :goto_f

    :cond_1a
    const/4 v2, 0x0

    :goto_f
    invoke-virtual {v4, v12, v6, v2}, La/b;->b(Ljava/lang/String;La/a;Z)V

    iget-object v2, v5, Lua/tehnika/monitor/MainActivity;->K:La/I;

    const/4 v4, 0x0

    invoke-virtual {v0, v8, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_1b

    const/4 v7, 0x6

    goto :goto_10

    :cond_1b
    if-eqz v3, :cond_1c

    const/16 v7, 0x8

    goto :goto_10

    :cond_1c
    const-string v7, "recoveryAttempt"

    invoke-virtual {v0, v7, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_1d

    const/16 v7, 0x21

    goto :goto_10

    :cond_1d
    const/4 v7, 0x7

    :goto_10
    invoke-virtual {v2, v7}, La/I;->f(I)V

    iput-object v3, v5, Lua/tehnika/monitor/MainActivity;->x:La/h1;

    iput-boolean v4, v5, Lua/tehnika/monitor/MainActivity;->k:Z

    iget-object v2, v5, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    invoke-virtual {v2}, La/O0;->k()V

    iget-object v2, v5, Lua/tehnika/monitor/MainActivity;->g:La/P0;

    const/4 v3, 0x0

    iput-object v3, v2, La/P0;->c:Ljava/lang/Object;

    new-array v3, v4, [Ljava/lang/String;

    iput-object v3, v2, La/P0;->d:Ljava/lang/Object;

    iput-object v6, v5, Lua/tehnika/monitor/MainActivity;->O:La/a;

    invoke-virtual {v0, v8, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1e

    move-object v0, v6

    goto :goto_11

    :cond_1e
    iget-object v0, v5, Lua/tehnika/monitor/MainActivity;->I:La/I;

    iget-object v0, v0, La/I;->b:Ljava/lang/Object;

    check-cast v0, La/a;

    :goto_11
    iput-object v0, v5, Lua/tehnika/monitor/MainActivity;->P:La/a;

    const/4 v0, 0x1

    iput-boolean v0, v5, Lua/tehnika/monitor/MainActivity;->j:Z

    invoke-virtual {v5}, Lua/tehnika/monitor/MainActivity;->i()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_1

    goto :goto_15

    :catch_4
    move-exception v0

    move v2, v11

    move-object v10, v12

    :goto_12
    const/4 v3, 0x0

    goto :goto_13

    :catch_5
    move-exception v0

    move v2, v11

    goto :goto_12

    :catch_6
    move-exception v0

    const/4 v2, 0x0

    goto :goto_12

    :cond_1f
    :try_start_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "\u041d\u0435\u043a\u043e\u0440\u0435\u043a\u0442\u043d\u0456 \u043f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u0438 \u043f\u0456\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044f"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_6

    :goto_13
    instance-of v4, v0, Ljava/lang/IllegalArgumentException;

    if-eqz v4, :cond_20

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    :cond_20
    if-eqz v2, :cond_21

    const-string v0, "\u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, \u043f\u043e\u0440\u0442 \u0456 Unit ID"

    goto :goto_14

    :cond_21
    const-string v0, "\u041f\u0435\u0440\u0435\u0432\u0456\u0440 IP, SN, \u043f\u043e\u0440\u0442 \u0456 Unit ID"

    :goto_14
    invoke-virtual {v5, v9, v0, v3, v10}, Lua/tehnika/monitor/MainActivity;->Q(Ljava/lang/String;Ljava/lang/String;La/a;Ljava/lang/String;)V

    :cond_22
    :goto_15
    return-void

    :pswitch_3
    iget-object v0, v1, La/o0;->b:La/y0;

    iget-object v2, v1, La/o0;->c:Ljava/lang/String;

    if-eqz v2, :cond_25

    iget-object v0, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    sget v3, Lua/tehnika/monitor/MainActivity;->T:I

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-nez v3, :cond_23

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    :goto_16
    move-object v3, v0

    goto :goto_17

    :cond_23
    iget-object v0, v3, La/F0;->c:[La/O0;

    const/16 v22, 0x0

    aget-object v0, v0, v22

    goto :goto_16

    :goto_17
    monitor-enter v3

    :try_start_f
    iget-object v0, v3, La/O0;->r:La/M0;

    if-eqz v0, :cond_24

    iget-object v0, v3, La/O0;->r:La/M0;

    iget-object v0, v0, La/M0;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    const/4 v2, 0x0

    iput-object v2, v3, La/O0;->r:La/M0;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    goto :goto_18

    :catchall_1
    move-exception v0

    goto :goto_19

    :cond_24
    :goto_18
    monitor-exit v3

    goto :goto_1a

    :goto_19
    :try_start_10
    monitor-exit v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    throw v0

    :cond_25
    :goto_1a
    return-void

    :pswitch_4
    iget-object v0, v1, La/o0;->b:La/y0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v2, Lua/tehnika/monitor/MainActivity;->T:I

    iget-object v0, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v2, 0x22c3

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, La/o0;->c:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-virtual {v0, v2, v3, v4}, Lua/tehnika/monitor/MainActivity;->p(Ljava/lang/String;Ljava/lang/String;Z)V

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
