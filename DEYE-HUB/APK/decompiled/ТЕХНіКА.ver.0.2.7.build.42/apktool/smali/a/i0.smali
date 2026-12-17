.class public final La/i0;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lua/tehnika/monitor/MainActivity;


# direct methods
.method public constructor <init>(Lua/tehnika/monitor/MainActivity;)V
    .locals 0

    iput-object p1, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAvailable(Landroid/net/Network;)V
    .locals 1

    iget-object v0, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->C:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->K:La/I;

    const/16 v0, 0xd

    invoke-virtual {p1, v0}, La/I;->f(I)V

    iget-object p1, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {p1}, Lua/tehnika/monitor/MainActivity;->m()V

    iget-object p1, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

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

    iget-object v0, p1, Lua/tehnika/monitor/MainActivity;->f:La/F0;

    if-nez v0, :cond_0

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-eqz p1, :cond_0

    iget-object p1, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, p1, Lua/tehnika/monitor/MainActivity;->e:La/O0;

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->O:La/a;

    invoke-virtual {v0, p1}, La/O0;->g(La/a;)V

    :cond_0
    return-void
.end method

.method public final onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .locals 0

    iget-object p2, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-static {p2, p1}, Lua/tehnika/monitor/MainActivity;->e(Lua/tehnika/monitor/MainActivity;Landroid/net/Network;)V

    return-void
.end method

.method public final onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V
    .locals 0

    iget-object p2, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-static {p2, p1}, Lua/tehnika/monitor/MainActivity;->e(Lua/tehnika/monitor/MainActivity;Landroid/net/Network;)V

    return-void
.end method

.method public final onLost(Landroid/net/Network;)V
    .locals 2

    iget-object v0, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    sget v1, Lua/tehnika/monitor/MainActivity;->T:I

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->j()V

    iget-object v0, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->C:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, La/I;->f(I)V

    iget-object v0, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->w:La/i1;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->w:La/i1;

    iget-object v0, v0, La/i1;->a:Landroid/net/Network;

    invoke-virtual {p1, v0}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {p1}, Lua/tehnika/monitor/MainActivity;->A()V

    :cond_0
    return-void
.end method
