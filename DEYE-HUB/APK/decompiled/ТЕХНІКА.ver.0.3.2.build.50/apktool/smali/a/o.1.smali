.class public final synthetic La/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;III)V
    .locals 0

    iput p4, p0, La/o;->a:I

    iput-object p1, p0, La/o;->d:Ljava/lang/Object;

    iput p2, p0, La/o;->b:I

    iput p3, p0, La/o;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget v0, p0, La/o;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, La/o;->d:Ljava/lang/Object;

    check-cast v0, La/u;

    iget v1, p0, La/o;->b:I

    iget-object v0, v0, La/u;->a:La/v;

    if-nez v1, :cond_0

    iget v1, p0, La/o;->c:I

    iput v1, v0, La/v;->l:I

    :cond_0
    iget-object v1, v0, La/v;->r:Ljava/lang/String;

    const-string v2, "mtu"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "services"

    invoke-virtual {v0, v1}, La/v;->i(Ljava/lang/String;)V

    const/16 v1, 0x2710

    invoke-virtual {v0, v1}, La/v;->k(I)V

    iget-object v1, v0, La/v;->i:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothGatt;->discoverServices()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "services_start"

    invoke-virtual {v0, v1}, La/v;->c(Ljava/lang/String;)V

    :cond_1
    return-void

    :pswitch_0
    iget-object v0, p0, La/o;->d:Ljava/lang/Object;

    check-cast v0, La/v;

    iget v1, v0, La/v;->n:I

    iget v2, p0, La/o;->b:I

    if-ne v2, v1, :cond_2

    iget-object v1, v0, La/v;->i:Landroid/bluetooth/BluetoothGatt;

    if-eqz v1, :cond_2

    new-instance v1, La/p;

    iget v2, p0, La/o;->c:I

    const/4 v3, 0x0

    invoke-direct {v1, v0, v2, v3}, La/p;-><init>(Ljava/lang/Object;II)V

    invoke-virtual {v0, v1}, La/v;->e(Ljava/lang/Runnable;)V

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
