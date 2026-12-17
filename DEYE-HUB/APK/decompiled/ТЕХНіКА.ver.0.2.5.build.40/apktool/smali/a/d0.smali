.class public final La/d0;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lua/tehnika/monitor/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;I)V
    .locals 0

    iput p2, p0, La/d0;->a:I

    iput-object p1, p0, La/d0;->b:Lua/tehnika/monitor/MainActivity;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAvailable(Landroid/net/Network;)V
    .locals 3

    iget v0, p0, La/d0;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object p1, p0, La/d0;->b:Lua/tehnika/monitor/MainActivity;

    iget-object v0, p1, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->C:La/i0;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :pswitch_0
    iget-object v0, p0, La/d0;->b:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->A:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, La/d0;->b:Lua/tehnika/monitor/MainActivity;

    iget-boolean v0, p1, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p1, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p1, Lua/tehnika/monitor/MainActivity;->j:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p1, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_0

    iget-boolean v0, p1, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v0, :cond_0

    iget-object v0, p1, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-nez v0, :cond_0

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->M:La/a;

    if-eqz p1, :cond_0

    iget-object p1, p0, La/d0;->b:Lua/tehnika/monitor/MainActivity;

    iget-object v0, p1, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->M:La/a;

    invoke-virtual {v0, p1}, La/H0;->f(La/a;)V

    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .locals 2

    iget p2, p0, La/d0;->a:I

    packed-switch p2, :pswitch_data_0

    iget-object p1, p0, La/d0;->b:Lua/tehnika/monitor/MainActivity;

    iget-object p2, p1, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->C:La/i0;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0xc8

    invoke-virtual {p2, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :pswitch_0
    iget-object p2, p0, La/d0;->b:Lua/tehnika/monitor/MainActivity;

    invoke-static {p2, p1}, Lua/tehnika/monitor/MainActivity;->c(Lua/tehnika/monitor/MainActivity;Landroid/net/Network;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V
    .locals 1

    iget v0, p0, La/d0;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1, p2}, Landroid/net/ConnectivityManager$NetworkCallback;->onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V

    return-void

    :pswitch_0
    iget-object p2, p0, La/d0;->b:Lua/tehnika/monitor/MainActivity;

    invoke-static {p2, p1}, Lua/tehnika/monitor/MainActivity;->c(Lua/tehnika/monitor/MainActivity;Landroid/net/Network;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onLost(Landroid/net/Network;)V
    .locals 3

    iget v0, p0, La/d0;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object p1, p0, La/d0;->b:Lua/tehnika/monitor/MainActivity;

    iget-object v0, p1, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->C:La/i0;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :pswitch_0
    iget-object v0, p0, La/d0;->b:Lua/tehnika/monitor/MainActivity;

    sget v1, Lua/tehnika/monitor/MainActivity;->Q:I

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->g()V

    iget-object v0, p0, La/d0;->b:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->A:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, La/d0;->b:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->w:La/W0;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/d0;->b:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->w:La/W0;

    iget-object v0, v0, La/W0;->a:Landroid/net/Network;

    invoke-virtual {p1, v0}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, La/d0;->b:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {p1}, Lua/tehnika/monitor/MainActivity;->v()V

    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
