.class public final synthetic La/s0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/y0;

.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(La/y0;ILjava/lang/String;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, La/s0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/s0;->b:La/y0;

    iput p2, p0, La/s0;->c:I

    iput-object p3, p0, La/s0;->d:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(La/y0;Ljava/lang/String;I)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, La/s0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/s0;->b:La/y0;

    iput-object p2, p0, La/s0;->d:Ljava/lang/String;

    iput p3, p0, La/s0;->c:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 17

    move-object/from16 v0, p0

    iget v1, v0, La/s0;->a:I

    packed-switch v1, :pswitch_data_0

    iget-object v1, v0, La/s0;->b:La/y0;

    iget v2, v0, La/s0;->c:I

    iget-object v3, v0, La/s0;->d:Ljava/lang/String;

    iget-object v4, v1, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v5, v4, Lua/tehnika/monitor/MainActivity;->I:La/I;

    iget-object v5, v5, La/I;->b:Ljava/lang/Object;

    check-cast v5, La/a;

    iget-boolean v6, v4, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v6, :cond_0

    iget-boolean v6, v4, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v6, :cond_0

    iget-boolean v6, v4, Lua/tehnika/monitor/MainActivity;->j:Z

    if-eqz v6, :cond_0

    iget-boolean v6, v4, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v6, :cond_0

    iget-boolean v6, v4, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v6, :cond_0

    iget-object v6, v4, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-nez v6, :cond_0

    if-eqz v5, :cond_0

    iget-object v4, v4, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-ne v5, v4, :cond_0

    iget v4, v5, La/a;->f:I

    if-ne v4, v2, :cond_0

    invoke-virtual {v5}, La/a;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, v1, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->v()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v1, v1, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v1, v1, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    invoke-virtual {v1, v5}, La/O0;->g(La/a;)V

    :cond_0
    return-void

    :pswitch_0
    iget-object v1, v0, La/s0;->b:La/y0;

    iget-object v2, v0, La/s0;->d:Ljava/lang/String;

    iget v3, v0, La/s0;->c:I

    iget-object v4, v1, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v5, v4, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v5, :cond_10

    invoke-virtual {v4}, Lua/tehnika/monitor/MainActivity;->R()Z

    move-result v4

    if-nez v4, :cond_10

    iget-object v1, v1, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v4, v1, Lua/tehnika/monitor/MainActivity;->I:La/I;

    invoke-virtual {v4, v2, v3}, La/I;->e(Ljava/lang/String;I)La/a;

    move-result-object v4

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "serial"

    invoke-static {v5, v6, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v7, "unit"

    invoke-static {v5, v7, v6}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "message"

    const-string v7, "onSavedConnectionDeleted"

    const-string v8, "removed"

    if-nez v4, :cond_1

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v5, v8, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "\u0426\u0435\u0439 \u0456\u043d\u0432\u0435\u0440\u0442\u043e\u0440 \u0443\u0436\u0435 \u043d\u0435 \u0437\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u043e"

    invoke-static {v5, v6, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, v7, v5}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_1
    iget-object v9, v1, Lua/tehnika/monitor/MainActivity;->I:La/I;

    iget-object v10, v9, La/I;->b:Ljava/lang/Object;

    check-cast v10, La/a;

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-ne v10, v4, :cond_2

    move v10, v11

    goto :goto_0

    :cond_2
    move v10, v12

    :goto_0
    new-instance v13, La/I;

    invoke-virtual {v9}, La/I;->j()Ljava/util/ArrayList;

    move-result-object v9

    iget-object v14, v1, Lua/tehnika/monitor/MainActivity;->I:La/I;

    iget-object v14, v14, La/I;->b:Ljava/lang/Object;

    check-cast v14, La/a;

    invoke-direct {v13, v9, v14}, La/I;-><init>(Ljava/util/ArrayList;La/a;)V

    iget-object v9, v13, La/I;->a:Ljava/lang/Object;

    check-cast v9, Ljava/util/LinkedHashMap;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v14, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, ":"

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La/a;

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    iget-object v9, v13, La/I;->b:Ljava/lang/Object;

    check-cast v9, La/a;

    if-ne v2, v9, :cond_3

    iput-object v3, v13, La/I;->b:Ljava/lang/Object;

    :cond_3
    invoke-static {v4}, Lua/tehnika/monitor/MainActivity;->x(La/a;)Ljava/lang/String;

    move-result-object v2

    iget-object v9, v1, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v9, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    iget-object v14, v1, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v14}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_1
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-nez v15, :cond_d

    invoke-virtual {v1, v13}, Lua/tehnika/monitor/MainActivity;->K(La/I;)Landroid/content/SharedPreferences$Editor;

    move-result-object v14

    invoke-interface {v14, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v15

    invoke-virtual {v9}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_2
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-nez v14, :cond_c

    invoke-interface {v15}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v14

    if-nez v14, :cond_6

    iget-object v4, v1, Lua/tehnika/monitor/MainActivity;->I:La/I;

    invoke-virtual {v1, v4}, Lua/tehnika/monitor/MainActivity;->K(La/I;)Landroid/content/SharedPreferences$Editor;

    move-result-object v14

    if-eqz v3, :cond_4

    invoke-interface {v14, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_4
    invoke-virtual {v9}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-interface {v14}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v5, v8, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "\u041d\u0435 \u0432\u0434\u0430\u043b\u043e\u0441\u044f \u0432\u0438\u0434\u0430\u043b\u0438\u0442\u0438 \u0456\u043d\u0432\u0435\u0440\u0442\u043e\u0440. \u0421\u043f\u0440\u043e\u0431\u0443\u0439 \u0449\u0435 \u0440\u0430\u0437"

    invoke-static {v5, v6, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, v7, v5}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_5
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

    invoke-interface {v14, v4, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    :cond_6
    iput-object v13, v1, Lua/tehnika/monitor/MainActivity;->I:La/I;

    iget-object v2, v1, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-eqz v2, :cond_9

    iget-object v3, v2, La/F0;->b:[La/a;

    aget-object v6, v3, v12

    if-eq v6, v4, :cond_7

    aget-object v3, v3, v11

    if-ne v3, v4, :cond_9

    :cond_7
    if-nez v2, :cond_8

    goto :goto_4

    :cond_8
    invoke-virtual {v1}, Lua/tehnika/monitor/MainActivity;->l()V

    invoke-virtual {v1, v11}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    goto :goto_4

    :cond_9
    if-nez v2, :cond_b

    if-nez v10, :cond_a

    iget-object v2, v1, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-eqz v2, :cond_b

    iget-object v2, v1, Lua/tehnika/monitor/MainActivity;->O:La/a;

    invoke-virtual {v2}, La/a;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4}, La/a;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    :cond_a
    invoke-virtual {v1, v11}, Lua/tehnika/monitor/MainActivity;->k(Z)V

    :cond_b
    :goto_4
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v8, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "activeRemoved"

    invoke-static {v5, v3, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v2, v1, Lua/tehnika/monitor/MainActivity;->I:La/I;

    invoke-static {v2}, Lua/tehnika/monitor/MainActivity;->L(La/I;)Lorg/json/JSONArray;

    move-result-object v2

    const-string v3, "connections"

    invoke-static {v5, v3, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v1, v7, v5}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "devices"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lua/tehnika/monitor/MainActivity;->q(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    :cond_c
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-interface {v15, v14}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_2

    :cond_d
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/Map$Entry;

    invoke-interface {v15}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v11, v16

    check-cast v11, Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v0, "tiles."

    invoke-direct {v12, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, La/a;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "poll."

    invoke-virtual {v11, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x5

    invoke-virtual {v11, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v12, "\\|"

    invoke-virtual {v0, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v4}, La/a;->b()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v0, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_6

    :cond_e
    :goto_5
    move-object/from16 v0, p0

    const/4 v11, 0x1

    const/4 v12, 0x0

    goto/16 :goto_1

    :cond_f
    :goto_6
    invoke-interface {v15}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v9, v11, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_10
    :goto_7
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
