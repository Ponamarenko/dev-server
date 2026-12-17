.class public final synthetic La/q0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/y0;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:I

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ILa/y0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, La/q0;->a:La/y0;

    iput-object p3, p0, La/q0;->b:Ljava/lang/String;

    iput-object p4, p0, La/q0;->c:Ljava/lang/String;

    iput p1, p0, La/q0;->d:I

    iput-object p5, p0, La/q0;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    iget-object v0, p0, La/q0;->a:La/y0;

    iget-object v1, p0, La/q0;->b:Ljava/lang/String;

    iget-object v2, p0, La/q0;->c:Ljava/lang/String;

    iget v3, p0, La/q0;->d:I

    iget-object v4, p0, La/q0;->e:Ljava/lang/String;

    iget-object v0, v0, La/y0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v5, v0, Lua/tehnika/monitor/MainActivity;->O:La/a;

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v6, :cond_4

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v6, :cond_4

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v6, :cond_4

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v6, :cond_4

    if-eqz v5, :cond_4

    iget-object v6, v0, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-nez v6, :cond_0

    iget-object v6, v0, Lua/tehnika/monitor/MainActivity;->I:La/I;

    iget-object v6, v6, La/I;->b:Ljava/lang/Object;

    check-cast v6, La/a;

    if-ne v5, v6, :cond_4

    goto :goto_0

    :cond_0
    iget-object v6, v6, La/F0;->b:[La/a;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    if-ne v5, v6, :cond_4

    :goto_0
    invoke-virtual {v5}, La/a;->b()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    if-ltz v3, :cond_4

    invoke-virtual {v0, v5}, Lua/tehnika/monitor/MainActivity;->W(La/a;)I

    move-result v1

    if-ge v3, v1, :cond_4

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->R()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {v4}, La/o;->j(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->Q:La/a;

    if-ne v1, v5, :cond_4

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->R:La/e;

    if-eqz v1, :cond_4

    iget-object v1, v1, La/e;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "calculated_battery_time"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->R:La/e;

    iget-object v1, v1, La/e;->d:Ljava/util/Map;

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/g;

    if-eqz v1, :cond_2

    iget-boolean v1, v1, La/g;->i:Z

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    return-void

    :cond_3
    :goto_1
    invoke-virtual {v0, v5}, Lua/tehnika/monitor/MainActivity;->z(La/a;)[Ljava/lang/String;

    move-result-object v1

    aput-object v4, v1, v3

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-static {v5}, Lua/tehnika/monitor/MainActivity;->x(La/a;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1}, Lua/tehnika/monitor/MainActivity;->S([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {v0, v5}, Lua/tehnika/monitor/MainActivity;->J(La/a;)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v5}, Lua/tehnika/monitor/MainActivity;->n(La/a;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "connection"

    invoke-static {v3, v5, v4}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v4, "profile"

    invoke-static {v3, v4, v2}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1}, Lua/tehnika/monitor/MainActivity;->S([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const-string v2, "slots"

    invoke-static {v3, v2, v1}, Lua/tehnika/monitor/MainActivity;->H(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "onIndicatorBindings"

    invoke-virtual {v0, v1, v3}, Lua/tehnika/monitor/MainActivity;->s(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_4
    :goto_2
    return-void
.end method
