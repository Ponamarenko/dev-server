.class public final synthetic La/U0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/X0;

.field public final synthetic b:Z

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(La/X0;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/U0;->a:La/X0;

    iput-boolean p2, p0, La/U0;->b:Z

    iput-object p3, p0, La/U0;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, La/U0;->a:La/X0;

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v1, :cond_7

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget-boolean v1, p0, La/U0;->b:Z

    const-string v2, "simple"

    if-eqz v1, :cond_2

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v3, :cond_1

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v3, :cond_2

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->M:La/w;

    iget-object v3, v3, La/w;->a:Ljava/lang/Object;

    check-cast v3, La/y;

    if-nez v3, :cond_2

    :cond_1
    const-string v1, "changed"

    invoke-virtual {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->v(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    const-string v3, "5555"

    iget-object v4, p0, La/U0;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v1, "pin"

    invoke-virtual {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->v(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3
    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->a0()Z

    move-result v3

    if-eq v1, v3, :cond_6

    if-eqz v1, :cond_4

    iget-boolean v3, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v3, :cond_4

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v3, :cond_4

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lua/tehnika/monitor/MainActivity;->p(Z)V

    :cond_4
    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "simpleMode"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "simpleScope"

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->L()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_5
    invoke-interface {v3, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :goto_0
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_6
    const-string v1, ""

    invoke-virtual {v0, v2, v1}, Lua/tehnika/monitor/MainActivity;->v(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_1
    return-void
.end method
