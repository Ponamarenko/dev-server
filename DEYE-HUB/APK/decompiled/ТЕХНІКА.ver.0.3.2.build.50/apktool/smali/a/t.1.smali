.class public final synthetic La/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/u;

.field public final synthetic b:I

.field public final synthetic c:I

.field public final synthetic d:Landroid/bluetooth/BluetoothGatt;


# direct methods
.method public synthetic constructor <init>(La/u;IILandroid/bluetooth/BluetoothGatt;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/t;->a:La/u;

    iput p2, p0, La/t;->b:I

    iput p3, p0, La/t;->c:I

    iput-object p4, p0, La/t;->d:Landroid/bluetooth/BluetoothGatt;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, La/t;->a:La/u;

    iget-object v0, v0, La/u;->a:La/v;

    iget v1, p0, La/t;->b:I

    if-nez v1, :cond_3

    const/4 v2, 0x2

    iget v3, p0, La/t;->c:I

    if-eq v3, v2, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, v0, La/v;->r:Ljava/lang/String;

    const-string v2, "connect"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "mtu"

    invoke-virtual {v0, v1}, La/v;->i(Ljava/lang/String;)V

    const/16 v1, 0x1f40

    invoke-virtual {v0, v1}, La/v;->k(I)V

    const/16 v1, 0xb9

    iget-object v2, p0, La/t;->d:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v2, v1}, Landroid/bluetooth/BluetoothGatt;->requestMtu(I)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "services"

    invoke-virtual {v0, v1}, La/v;->i(Ljava/lang/String;)V

    const/16 v1, 0x2710

    invoke-virtual {v0, v1}, La/v;->k(I)V

    iget-object v1, v0, La/v;->i:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothGatt;->discoverServices()Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "services_start"

    invoke-virtual {v0, v1}, La/v;->c(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void

    :cond_3
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "link_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, La/v;->f(Ljava/lang/String;)V

    return-void
.end method
