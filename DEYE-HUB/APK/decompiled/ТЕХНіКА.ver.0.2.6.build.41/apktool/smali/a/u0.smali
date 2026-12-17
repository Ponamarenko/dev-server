.class public final La/u0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lua/tehnika/monitor/MainActivity;


# direct methods
.method public constructor <init>(Lua/tehnika/monitor/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    return-void
.end method


# virtual methods
.method public cancelPermission()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/l0;

    const/4 v2, 0x4

    invoke-direct {v1, p0, v2}, La/l0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public confirmConnection(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/k0;

    const/4 v2, 0x4

    invoke-direct {v1, p0, p1, v2}, La/k0;-><init>(La/u0;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public connect(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/k0;

    const/4 v2, 0x2

    invoke-direct {v1, p0, p1, v2}, La/k0;-><init>(La/u0;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public deleteSavedConnection(Ljava/lang/String;I)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/o0;

    invoke-direct {v1, p0, p1, p2}, La/o0;-><init>(La/u0;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public discover(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/v;

    const/4 v2, 0x2

    invoke-direct {v1, p0, p1, p2, v2}, La/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public discoverModbus(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/k0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, La/k0;-><init>(La/u0;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public discoverSubnet(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/q0;

    const/4 v2, 0x1

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, La/q0;-><init>(ILa/u0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public grantLocalNetwork()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/l0;

    const/4 v2, 0x5

    invoke-direct {v1, p0, v2}, La/l0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public openWifiSettings()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/l0;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, La/l0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public previewDiagnostics(Z)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/n0;

    const/4 v2, 0x2

    invoke-direct {v1, p0, p1, v2}, La/n0;-><init>(La/u0;ZI)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public ready()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/l0;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, La/l0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public refreshReadings(Ljava/lang/String;I)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/o0;

    invoke-direct {v1, p0, p2, p1}, La/o0;-><init>(La/u0;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public repairSimpleConnection()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/l0;

    const/4 v2, 0x6

    invoke-direct {v1, p0, v2}, La/l0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public resumeMonitoring()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/l0;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2}, La/l0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setAppFontSize(I)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_1

    const/16 v0, 0x4b

    if-lt p1, v0, :cond_0

    const/16 v0, 0xc8

    if-gt p1, v0, :cond_0

    rem-int/lit8 v0, p1, 0x5

    if-eqz v0, :cond_1

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/t0;

    invoke-direct {v1, p0, p1}, La/t0;-><init>(La/u0;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setDemo(Z)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/n0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, La/n0;-><init>(La/u0;ZI)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setDisplayNumber(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/r0;

    invoke-direct {v1, p0, p1, p2, p3}, La/r0;-><init>(La/u0;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setIndicatorTile(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/m0;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move v2, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, La/m0;-><init>(ILa/u0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setLightSystemBars(Z)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/n0;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, v2}, La/n0;-><init>(La/u0;ZI)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setSimpleMode(ZLjava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/p0;

    invoke-direct {v1, p0, p1, p2}, La/p0;-><init>(La/u0;ZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public startGroup(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/k0;

    const/4 v2, 0x5

    invoke-direct {v1, p0, p1, v2}, La/k0;-><init>(La/u0;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public startIndicatorPreview(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/q0;

    const/4 v2, 0x0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, La/q0;-><init>(ILa/u0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public startSettingsPreview(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/s0;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, La/s0;-><init>(La/u0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public stopDiscovery(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/k0;

    const/4 v2, 0x3

    invoke-direct {v1, p0, p1, v2}, La/k0;-><init>(La/u0;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public stopGroup()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/l0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, La/l0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public stopIndicatorPreview(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, La/u0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/k0;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, v2}, La/k0;-><init>(La/u0;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
