.class public final synthetic La/T0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/X0;

.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(La/X0;ILjava/lang/String;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, La/T0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/T0;->b:La/X0;

    iput p2, p0, La/T0;->c:I

    iput-object p3, p0, La/T0;->d:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(La/X0;Ljava/lang/String;I)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, La/T0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/T0;->b:La/X0;

    iput-object p2, p0, La/T0;->d:Ljava/lang/String;

    iput p3, p0, La/T0;->c:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 18

    move-object/from16 v0, p0

    iget v1, v0, La/T0;->a:I

    packed-switch v1, :pswitch_data_0

    iget-object v1, v0, La/T0;->b:La/X0;

    iget v2, v0, La/T0;->c:I

    iget-object v3, v0, La/T0;->d:Ljava/lang/String;

    iget-object v4, v1, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v5, v4, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v5, v5, La/w;->a:Ljava/lang/Object;

    check-cast v5, La/y;

    iget-boolean v6, v4, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v6, :cond_1

    iget-boolean v6, v4, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v6, :cond_1

    iget-boolean v6, v4, Lua/tehnika/monitor/MainActivity;->j:Z

    if-eqz v6, :cond_1

    iget-boolean v6, v4, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v6, :cond_1

    iget-boolean v6, v4, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v6, :cond_1

    iget-object v6, v4, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v6, :cond_1

    if-eqz v5, :cond_1

    iget-object v4, v4, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-ne v5, v4, :cond_1

    iget v4, v5, La/y;->f:I

    if-ne v4, v2, :cond_1

    invoke-virtual {v5}, La/y;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v1, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->A()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v1, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v2, v2, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v2}, La/m1;->h()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, v1, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v2, v2, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/16 v3, 0x36

    invoke-virtual {v2, v3}, La/k0;->c(I)V

    :cond_0
    iget-object v1, v1, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v1, v1, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v1, v5}, La/m1;->g(La/y;)V

    :cond_1
    return-void

    :pswitch_0
    iget-object v1, v0, La/T0;->b:La/X0;

    iget-object v2, v0, La/T0;->d:Ljava/lang/String;

    iget v3, v0, La/T0;->c:I

    iget-object v4, v1, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v5, v4, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v5, :cond_13

    invoke-virtual {v4}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v4

    if-nez v4, :cond_13

    iget-object v1, v1, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v4, v1, Lua/tehnika/monitor/MainActivity;->M:La/w;

    invoke-virtual {v4, v2, v3}, La/w;->a(Ljava/lang/String;I)La/y;

    move-result-object v4

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "serial"

    invoke-static {v5, v6, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v7, "unit"

    invoke-static {v5, v7, v6}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "message"

    const-string v7, "onSavedConnectionDeleted"

    const-string v8, "removed"

    const/4 v9, 0x0

    if-nez v4, :cond_2

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v5, v8, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "\u0426\u0435\u0439 \u0456\u043d\u0432\u0435\u0440\u0442\u043e\u0440 \u0443\u0436\u0435 \u043d\u0435 \u0437\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u043e"

    invoke-static {v5, v6, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, v7, v5, v9}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    goto/16 :goto_8

    :cond_2
    iget-object v10, v1, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v11, v10, La/w;->a:Ljava/lang/Object;

    check-cast v11, La/y;

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-ne v11, v4, :cond_3

    move v11, v12

    goto :goto_0

    :cond_3
    move v11, v13

    :goto_0
    new-instance v14, La/w;

    invoke-virtual {v10}, La/w;->h()Ljava/util/ArrayList;

    move-result-object v10

    iget-object v15, v1, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v15, v15, La/w;->a:Ljava/lang/Object;

    check-cast v15, La/y;

    invoke-direct {v14, v15, v10}, La/w;-><init>(La/y;Ljava/util/ArrayList;)V

    iget-object v10, v14, La/w;->b:Ljava/lang/Object;

    check-cast v10, Ljava/util/LinkedHashMap;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v15, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, ":"

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v10, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/y;

    if-eqz v2, :cond_4

    iget-object v3, v14, La/w;->a:Ljava/lang/Object;

    check-cast v3, La/y;

    if-ne v2, v3, :cond_4

    iput-object v9, v14, La/w;->a:Ljava/lang/Object;

    :cond_4
    invoke-static {v4}, Lua/tehnika/monitor/MainActivity;->C(La/y;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v3, v2, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    iget-object v15, v1, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v15}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_1
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-nez v16, :cond_10

    invoke-virtual {v1, v14}, Lua/tehnika/monitor/MainActivity;->T(La/w;)Landroid/content/SharedPreferences$Editor;

    move-result-object v15

    invoke-interface {v15, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v15

    invoke-virtual {v10}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_2
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-nez v17, :cond_f

    invoke-interface {v15}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v15

    if-nez v15, :cond_7

    iget-object v4, v1, Lua/tehnika/monitor/MainActivity;->M:La/w;

    invoke-virtual {v1, v4}, Lua/tehnika/monitor/MainActivity;->T(La/w;)Landroid/content/SharedPreferences$Editor;

    move-result-object v15

    if-eqz v3, :cond_5

    invoke-interface {v15, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_5
    invoke-virtual {v10}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_6

    invoke-interface {v15}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v5, v8, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "\u041d\u0435 \u0432\u0434\u0430\u043b\u043e\u0441\u044f \u0432\u0438\u0434\u0430\u043b\u0438\u0442\u0438 \u0456\u043d\u0432\u0435\u0440\u0442\u043e\u0440. \u0421\u043f\u0440\u043e\u0431\u0443\u0439 \u0449\u0435 \u0440\u0430\u0437"

    invoke-static {v5, v6, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, v7, v5, v9}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    goto/16 :goto_8

    :cond_6
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v15, v4, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    :cond_7
    iput-object v14, v1, Lua/tehnika/monitor/MainActivity;->M:La/w;

    const-string v2, ""

    if-nez v11, :cond_9

    sget-object v3, La/Q;->a:[Ljava/lang/Class;

    const-string v3, "glass-display"

    invoke-virtual {v1, v3, v13}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v6, "latest"

    invoke-interface {v3, v6, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_8

    goto :goto_4

    :cond_8
    :try_start_0
    invoke-static {v4}, La/Q;->c(La/y;)Ljava/lang/String;

    move-result-object v6

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "a"

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    const-string v3, "b"

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v3, :cond_9

    goto :goto_4

    :catch_0
    :cond_9
    invoke-static {v1}, La/Q;->a(Landroid/content/Context;)V

    :goto_4
    iget-object v3, v1, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-eqz v3, :cond_c

    iget-object v6, v3, La/d1;->b:[La/y;

    aget-object v10, v6, v13

    if-eq v10, v4, :cond_a

    aget-object v6, v6, v12

    if-ne v6, v4, :cond_c

    :cond_a
    if-nez v3, :cond_b

    goto :goto_5

    :cond_b
    invoke-virtual {v1}, Lua/tehnika/monitor/MainActivity;->q()V

    invoke-virtual {v1, v12}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    goto :goto_5

    :cond_c
    if-nez v3, :cond_e

    if-nez v11, :cond_d

    iget-object v3, v1, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eqz v3, :cond_e

    iget-object v3, v1, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-virtual {v3}, La/y;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4}, La/y;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    :cond_d
    invoke-virtual {v1, v12}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    :cond_e
    :goto_5
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v8, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "activeRemoved"

    invoke-static {v5, v4, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v3, v1, Lua/tehnika/monitor/MainActivity;->M:La/w;

    invoke-static {v3}, Lua/tehnika/monitor/MainActivity;->U(La/w;)Lorg/json/JSONArray;

    move-result-object v3

    const-string v4, "connections"

    invoke-static {v5, v4, v3}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, v7, v5, v9}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    const-string v3, "devices"

    invoke-virtual {v1, v3, v2}, Lua/tehnika/monitor/MainActivity;->v(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    :cond_f
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v9, v17

    check-cast v9, Ljava/lang/String;

    invoke-interface {v15, v9}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const/4 v9, 0x0

    goto/16 :goto_2

    :cond_10
    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v12, v16

    check-cast v12, Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v0, "tiles."

    invoke-direct {v13, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, La/y;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "poll."

    invoke-virtual {v12, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x5

    invoke-virtual {v12, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v13, "\\|"

    invoke-virtual {v0, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v4}, La/y;->b()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v0, v13}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_7

    :cond_11
    :goto_6
    move-object/from16 v0, p0

    const/4 v9, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    goto/16 :goto_1

    :cond_12
    :goto_7
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v10, v12, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_13
    :goto_8
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
