.class public final La/K0;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lua/tehnika/monitor/MainActivity;


# direct methods
.method public constructor <init>(Lua/tehnika/monitor/MainActivity;)V
    .locals 0

    iput-object p1, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAvailable(Landroid/net/Network;)V
    .locals 1

    iget-object v0, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->G:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/16 v0, 0xf

    invoke-virtual {p1, v0}, La/k0;->c(I)V

    iget-object p1, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {p1}, Lua/tehnika/monitor/MainActivity;->r()V

    iget-object p1, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v0, p1, Lua/tehnika/monitor/MainActivity;->R:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lua/tehnika/monitor/MainActivity;->H()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, p1, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v0, :cond_0

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->B:La/V1;

    if-nez p1, :cond_0

    iget-object p1, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {p1}, La/m1;->h()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, p1, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->X:La/y;

    invoke-virtual {v0, p1}, La/m1;->g(La/y;)V

    :cond_0
    iget-object p1, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->h(Lua/tehnika/monitor/MainActivity;)V

    return-void
.end method

.method public final onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .locals 0

    iget-object p2, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-static {p2, p1}, Lua/tehnika/monitor/MainActivity;->i(Lua/tehnika/monitor/MainActivity;Landroid/net/Network;)V

    return-void
.end method

.method public final onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V
    .locals 3

    iget-object v0, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-static {v0, p1}, Lua/tehnika/monitor/MainActivity;->i(Lua/tehnika/monitor/MainActivity;Landroid/net/Network;)V

    invoke-virtual {p2}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->U:Ljava/util/HashSet;

    if-nez v1, :cond_1

    invoke-virtual {v2, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    return-void

    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/RouteInfo;

    invoke-virtual {v1}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    instance-of v1, v1, Ljava/net/Inet4Address;

    if-eqz v1, :cond_0

    iget-object p2, v0, Lua/tehnika/monitor/MainActivity;->G:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {p2, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {v2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {v0}, Lua/tehnika/monitor/MainActivity;->h(Lua/tehnika/monitor/MainActivity;)V

    :cond_2
    return-void
.end method

.method public final onLost(Landroid/net/Network;)V
    .locals 2

    iget-object v0, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    sget v1, Lua/tehnika/monitor/MainActivity;->e0:I

    invoke-virtual {v0}, Lua/tehnika/monitor/MainActivity;->o()V

    iget-object v0, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->G:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->U:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->n:La/l;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, La/l;->m()V

    :cond_0
    iget-object v0, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, La/k0;->c(I)V

    iget-object v0, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->A:La/W1;

    if-eqz v0, :cond_1

    iget-object v0, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->A:La/W1;

    iget-object v0, v0, La/W1;->a:Landroid/net/Network;

    invoke-virtual {p1, v0}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, La/K0;->a:Lua/tehnika/monitor/MainActivity;

    invoke-virtual {p1}, Lua/tehnika/monitor/MainActivity;->F()V

    :cond_1
    return-void
.end method
