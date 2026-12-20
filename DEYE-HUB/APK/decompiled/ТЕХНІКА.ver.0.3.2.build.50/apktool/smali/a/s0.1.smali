.class public final synthetic La/s0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# instance fields
.field public final synthetic a:Lua/tehnika/monitor/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/s0;->a:Lua/tehnika/monitor/MainActivity;

    return-void
.end method


# virtual methods
.method public final onBackInvoked()V
    .locals 4

    iget-object v0, p0, La/s0;->a:Lua/tehnika/monitor/MainActivity;

    sget v1, Lua/tehnika/monitor/MainActivity;->e0:I

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->b:Landroid/webkit/WebView;

    if-nez v1, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_0
    new-instance v2, La/t0;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, La/t0;-><init>(Ljava/lang/Object;I)V

    const-string v0, "window.handleBack ? window.handleBack() : false"

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
