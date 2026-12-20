.class public final synthetic La/u0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lua/tehnika/monitor/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;I)V
    .locals 0

    iput p2, p0, La/u0;->a:I

    iput-object p1, p0, La/u0;->b:Lua/tehnika/monitor/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget v2, p0, La/u0;->a:I

    packed-switch v2, :pswitch_data_0

    sget v0, Lua/tehnika/monitor/MainActivity;->e0:I

    iget-object v0, p0, La/u0;->b:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->P()V

    return-void

    :pswitch_0
    iget-object v2, p0, La/u0;->b:Lua/tehnika/monitor/MainActivity;

    iget-boolean v3, v2, Lua/tehnika/monitor/MainActivity;->R:Z

    if-eqz v3, :cond_5

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->H()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-eqz v3, :cond_0

    goto :goto_2

    :cond_0
    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    const/4 v4, 0x4

    if-nez v3, :cond_1

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    iget-object v1, v2, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-virtual {v0, v1}, La/m1;->i(La/y;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    invoke-virtual {v0, v4}, La/k0;->c(I)V

    goto :goto_2

    :cond_1
    iget-object v3, v3, La/d1;->c:[La/m1;

    aget-object v3, v3, v1

    monitor-enter v3

    :try_start_0
    iget-boolean v5, v3, La/m1;->q:Z

    if-eqz v5, :cond_4

    iget-boolean v5, v3, La/m1;->r:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v5, :cond_4

    monitor-exit v3

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    iget-object v3, v3, La/d1;->c:[La/m1;

    aget-object v5, v3, v0

    monitor-enter v5

    :try_start_1
    iget-boolean v3, v5, La/m1;->q:Z

    if-eqz v3, :cond_3

    iget-boolean v3, v5, La/m1;->r:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_3

    monitor-exit v5

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    iget-object v3, v3, La/d1;->c:[La/m1;

    aget-object v1, v3, v1

    invoke-virtual {v1}, La/m1;->h()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, v2, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    iget-object v1, v1, La/d1;->c:[La/m1;

    aget-object v0, v1, v0

    invoke-virtual {v0}, La/m1;->h()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_2
    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    invoke-virtual {v0, v4}, La/k0;->c(I)V

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    invoke-virtual {v0}, La/d1;->b()V

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->n()V

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_0

    :cond_3
    monitor-exit v5

    goto :goto_2

    :goto_0
    :try_start_2
    monitor-exit v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_1

    :cond_4
    monitor-exit v3

    goto :goto_2

    :goto_1
    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    :cond_5
    :goto_2
    return-void

    :pswitch_1
    iget-object v2, p0, La/u0;->b:Lua/tehnika/monitor/MainActivity;

    iget-boolean v3, v2, Lua/tehnika/monitor/MainActivity;->l:Z

    if-eqz v3, :cond_7

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->A:La/W1;

    if-nez v3, :cond_6

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->D:La/U1;

    if-eqz v3, :cond_7

    :cond_6
    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->V()Z

    move-result v3

    if-nez v3, :cond_7

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->F()V

    :cond_7
    const-string v3, "connectivity"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/ConnectivityManager;

    invoke-static {v3}, Lua/tehnika/monitor/MainActivity;->f0(Landroid/net/ConnectivityManager;)Landroid/net/Network;

    move-result-object v3

    iget-object v4, v2, Lua/tehnika/monitor/MainActivity;->H:La/n1;

    iget-object v5, v4, La/n1;->b:Landroid/net/Network;

    invoke-static {v5, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    goto/16 :goto_9

    :cond_8
    iput-object v3, v4, La/n1;->b:Landroid/net/Network;

    iget-object v4, v2, Lua/tehnika/monitor/MainActivity;->n:La/l;

    if-eqz v4, :cond_9

    invoke-virtual {v4}, La/l;->m()V

    :cond_9
    iget-object v4, v2, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    if-eqz v3, :cond_a

    move v3, v0

    goto :goto_3

    :cond_a
    move v3, v1

    :goto_3
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v3, :cond_b

    const/16 v3, 0x12

    goto :goto_4

    :cond_b
    const/16 v3, 0x13

    :goto_4
    invoke-virtual {v4, v3}, La/k0;->c(I)V

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->o()V

    iget-boolean v3, v2, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v3, :cond_10

    iget-boolean v3, v2, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v3, :cond_10

    iget-boolean v3, v2, Lua/tehnika/monitor/MainActivity;->j:Z

    if-eqz v3, :cond_10

    iget-boolean v3, v2, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v3, :cond_10

    iget-boolean v3, v2, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v3, :cond_10

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-eqz v3, :cond_c

    move v3, v0

    goto :goto_5

    :cond_c
    move v3, v1

    :goto_5
    iget-object v4, v2, Lua/tehnika/monitor/MainActivity;->X:La/y;

    iget-object v5, v2, Lua/tehnika/monitor/MainActivity;->Y:La/y;

    if-nez v3, :cond_d

    if-eqz v4, :cond_d

    if-ne v4, v5, :cond_d

    goto :goto_7

    :cond_d
    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->q:La/z;

    iget-object v4, v2, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-eqz v4, :cond_e

    goto :goto_6

    :cond_e
    move v0, v1

    :goto_6
    iget-object v1, v2, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-virtual {v3, v1, v0}, La/z;->e(La/y;Z)Z

    move-result v0

    if-eqz v0, :cond_10

    :goto_7
    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, La/d1;->b()V

    goto :goto_8

    :cond_f
    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v0}, La/m1;->n()V

    :goto_8
    iget-boolean v0, v2, Lua/tehnika/monitor/MainActivity;->R:Z

    if-eqz v0, :cond_10

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->g:La/x;

    iget-boolean v0, v0, La/x;->a:Z

    if-nez v0, :cond_10

    invoke-virtual {v2}, Lua/tehnika/monitor/MainActivity;->n()V

    :cond_10
    :goto_9
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
