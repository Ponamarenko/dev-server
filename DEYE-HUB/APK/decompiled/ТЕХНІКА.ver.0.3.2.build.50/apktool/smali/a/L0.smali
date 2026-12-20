.class public final La/L0;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "SourceFile"


# instance fields
.field public a:I

.field public final synthetic b:Lua/tehnika/monitor/MainActivity;


# direct methods
.method public constructor <init>(Lua/tehnika/monitor/MainActivity;)V
    .locals 0

    iput-object p1, p0, La/L0;->b:Lua/tehnika/monitor/MainActivity;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAvailable(Landroid/net/Network;)V
    .locals 2

    iget-object p1, p0, La/L0;->b:Lua/tehnika/monitor/MainActivity;

    const/16 v0, 0x14

    iget-object v1, p1, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    invoke-virtual {v1, v0}, La/k0;->c(I)V

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->j(Lua/tehnika/monitor/MainActivity;)V

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->h(Lua/tehnika/monitor/MainActivity;)V

    return-void
.end method

.method public final onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .locals 1

    const/4 p1, 0x4

    invoke-virtual {p2, p1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x19

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x17

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 p1, 0x18

    goto :goto_0

    :cond_2
    const/16 p1, 0x1a

    :goto_0
    iget p2, p0, La/L0;->a:I

    iget-object v0, p0, La/L0;->b:Lua/tehnika/monitor/MainActivity;

    if-eq p1, p2, :cond_3

    iput p1, p0, La/L0;->a:I

    iget-object p2, v0, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    invoke-virtual {p2, p1}, La/k0;->c(I)V

    :cond_3
    invoke-static {v0}, Lua/tehnika/monitor/MainActivity;->j(Lua/tehnika/monitor/MainActivity;)V

    return-void
.end method

.method public final onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V
    .locals 0

    iget-object p1, p0, La/L0;->b:Lua/tehnika/monitor/MainActivity;

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->j(Lua/tehnika/monitor/MainActivity;)V

    return-void
.end method

.method public final onLost(Landroid/net/Network;)V
    .locals 2

    const/4 p1, 0x0

    iput p1, p0, La/L0;->a:I

    iget-object p1, p0, La/L0;->b:Lua/tehnika/monitor/MainActivity;

    const/16 v0, 0x15

    iget-object v1, p1, Lua/tehnika/monitor/MainActivity;->O:La/k0;

    invoke-virtual {v1, v0}, La/k0;->c(I)V

    invoke-static {p1}, Lua/tehnika/monitor/MainActivity;->j(Lua/tehnika/monitor/MainActivity;)V

    return-void
.end method
