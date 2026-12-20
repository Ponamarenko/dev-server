.class public final synthetic La/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(La/X0;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, La/g;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/g;->d:Ljava/lang/Object;

    iput-object p2, p0, La/g;->b:Ljava/lang/String;

    iput-object p3, p0, La/g;->e:Ljava/lang/Object;

    iput p4, p0, La/g;->c:I

    iput-object p5, p0, La/g;->f:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(La/l;ILa/E1;La/V1;Ljava/lang/String;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, La/g;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/g;->d:Ljava/lang/Object;

    iput p2, p0, La/g;->c:I

    iput-object p3, p0, La/g;->e:Ljava/lang/Object;

    iput-object p4, p0, La/g;->f:Ljava/lang/Object;

    iput-object p5, p0, La/g;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    iget v0, p0, La/g;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, La/g;->d:Ljava/lang/Object;

    check-cast v0, La/X0;

    iget-object v1, p0, La/g;->b:Ljava/lang/String;

    iget-object v2, p0, La/g;->e:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget v3, p0, La/g;->c:I

    iget-object v4, p0, La/g;->f:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v5, v0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v6, :cond_3

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v6, :cond_3

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v6, :cond_3

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v6, :cond_3

    if-eqz v5, :cond_3

    iget-object v6, v0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v6, :cond_0

    iget-object v6, v0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v6, v6, La/w;->a:Ljava/lang/Object;

    check-cast v6, La/y;

    if-ne v5, v6, :cond_3

    goto :goto_0

    :cond_0
    iget-object v6, v6, La/d1;->b:[La/y;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    if-ne v5, v6, :cond_3

    :goto_0
    invoke-virtual {v5}, La/y;->b()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    if-ltz v3, :cond_3

    invoke-virtual {v0, v5}, Lua/tehnika/monitor/MainActivity;->e0(La/y;)I

    move-result v1

    if-ge v3, v1, :cond_3

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {v4}, La/L;->k(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->Z:La/y;

    if-ne v1, v5, :cond_3

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->a0:La/B;

    if-eqz v1, :cond_3

    iget-object v1, v1, La/B;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "calculated_battery_time"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->a0:La/B;

    iget-object v1, v1, La/B;->d:Ljava/util/Map;

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/D;

    if-eqz v1, :cond_3

    iget-boolean v1, v1, La/D;->i:Z

    if-eqz v1, :cond_3

    :cond_2
    invoke-virtual {v0, v5}, Lua/tehnika/monitor/MainActivity;->E(La/y;)[Ljava/lang/String;

    move-result-object v1

    aput-object v4, v1, v3

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-static {v5}, Lua/tehnika/monitor/MainActivity;->C(La/y;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1}, Lua/tehnika/monitor/MainActivity;->b0([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {v0, v5}, Lua/tehnika/monitor/MainActivity;->Q(La/y;)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v5}, Lua/tehnika/monitor/MainActivity;->s(La/y;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "connection"

    invoke-static {v3, v5, v4}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "profile"

    invoke-static {v3, v4, v2}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1}, Lua/tehnika/monitor/MainActivity;->b0([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const-string v2, "slots"

    invoke-static {v3, v2, v1}, Lua/tehnika/monitor/MainActivity;->N(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v1, 0x0

    const-string v2, "onIndicatorBindings"

    invoke-virtual {v0, v2, v3, v1}, Lua/tehnika/monitor/MainActivity;->x(Ljava/lang/String;Ljava/lang/Object;La/t0;)V

    :cond_3
    :goto_1
    return-void

    :pswitch_0
    iget-object v0, p0, La/g;->d:Ljava/lang/Object;

    check-cast v0, La/l;

    iget v1, p0, La/g;->c:I

    invoke-virtual {v0, v1}, La/l;->k(I)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, La/g;->e:Ljava/lang/Object;

    check-cast v1, La/E1;

    iget-object v2, p0, La/g;->f:Ljava/lang/Object;

    check-cast v2, La/V1;

    iget-object v3, p0, La/g;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, La/l;->q(La/E1;La/V1;Ljava/lang/String;)V

    :cond_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
