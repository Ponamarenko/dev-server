.class public final synthetic La/t0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, La/t0;->a:I

    iput-object p1, p0, La/t0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, La/t0;->b:Ljava/lang/Object;

    iget v1, p0, La/t0;->a:I

    check-cast p1, Ljava/lang/String;

    packed-switch v1, :pswitch_data_0

    check-cast v0, La/X0;

    iget-object p1, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/S0;

    const/4 v2, 0x5

    invoke-direct {v1, v0, v2}, La/S0;-><init>(La/X0;I)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :pswitch_0
    sget v1, Lua/tehnika/monitor/MainActivity;->e0:I

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "true"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
