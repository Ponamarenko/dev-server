.class public final synthetic La/q0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/u0;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ILa/u0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput p1, p0, La/q0;->a:I

    iput-object p2, p0, La/q0;->b:La/u0;

    iput-object p3, p0, La/q0;->c:Ljava/lang/String;

    iput-object p4, p0, La/q0;->d:Ljava/lang/String;

    iput-object p5, p0, La/q0;->e:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    iget v0, p0, La/q0;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, La/q0;->b:La/u0;

    iget-object v0, v0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v1, :cond_5

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->Q()Z

    move-result v1

    if-nez v1, :cond_5

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v1, :cond_5

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->z:La/d1;

    if-eqz v1, :cond_5

    iget-boolean v1, v1, La/d1;->h:Z

    if-eqz v1, :cond_5

    iget-object v1, p0, La/q0;->c:Ljava/lang/String;

    if-eqz v1, :cond_5

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    iget-object v3, p0, La/q0;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v1}, La/M0;->b(Ljava/lang/String;)La/b1;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->z:La/d1;

    invoke-virtual {v2}, La/d1;->b()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    move v5, v4

    :cond_1
    if-lt v5, v3, :cond_4

    iget-object v2, p0, La/q0;->e:Ljava/lang/String;

    if-eqz v2, :cond_5

    const-string v3, "[0-9]{1,15}"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->z:La/d1;

    invoke-virtual {v3, v0}, La/d1;->a(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_3

    iput-object v2, v0, Lua/tehnika/monitor/MainActivity;->m:Ljava/lang/String;

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->z()V

    goto :goto_0

    :cond_3
    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v5, "vpnLan"

    invoke-interface {v3, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget v1, v0, Lua/tehnika/monitor/MainActivity;->G:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2, v4}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_4
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, La/c1;

    iget-object v6, v6, La/c1;->b:La/A;

    invoke-virtual {v6}, La/A;->a()Z

    move-result v6

    if-eqz v6, :cond_1

    :cond_5
    :goto_0
    return-void

    :pswitch_0
    iget-object v0, p0, La/q0;->b:La/u0;

    iget-object v1, p0, La/q0;->c:Ljava/lang/String;

    iget-object v4, p0, La/q0;->d:Ljava/lang/String;

    iget-object v5, p0, La/q0;->e:Ljava/lang/String;

    iget-object v2, v0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-eqz v5, :cond_8

    const-string v0, "[0-9]{1,16}"

    invoke-virtual {v5, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-boolean v0, v2, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v0, :cond_8

    iget-boolean v0, v2, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v0, :cond_8

    iget-boolean v0, v2, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_8

    iget-boolean v0, v2, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v0, :cond_8

    if-eqz v3, :cond_8

    invoke-virtual {v3}, La/a;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->Q:La/a;

    if-ne v0, v3, :cond_8

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->R:La/e;

    if-eqz v0, :cond_8

    iget-object v0, v0, La/e;->a:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_2

    :cond_6
    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->f:La/B0;

    if-nez v0, :cond_7

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->e:La/L0;

    goto :goto_1

    :cond_7
    iget-object v0, v0, La/B0;->c:[La/L0;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    :goto_1
    const/4 v1, 0x0

    invoke-virtual {v0, v3, v4, v5, v1}, La/L0;->i(La/a;Ljava/lang/String;Ljava/lang/String;Ljava/util/LinkedHashSet;)Z

    move-result v0

    if-nez v0, :cond_8

    sget-object v6, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const/4 v7, 0x1

    invoke-virtual/range {v2 .. v7}, Lua/tehnika/monitor/MainActivity;->M(La/a;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    :cond_8
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
