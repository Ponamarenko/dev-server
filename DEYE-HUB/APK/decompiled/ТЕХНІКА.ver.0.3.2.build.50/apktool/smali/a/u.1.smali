.class public final La/u;
.super Landroid/bluetooth/BluetoothGattCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:La/v;


# direct methods
.method public constructor <init>(La/v;)V
    .locals 0

    iput-object p1, p0, La/u;->a:La/v;

    invoke-direct {p0}, Landroid/bluetooth/BluetoothGattCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/bluetooth/BluetoothGatt;Ljava/lang/Runnable;)V
    .locals 3

    iget-object v0, p0, La/u;->a:La/v;

    iget-object v0, v0, La/v;->d:Landroid/os/Handler;

    new-instance v1, La/s;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, p2, v2}, La/s;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 1

    .line 1
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getValue()[B

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, p2, v0}, La/u;->onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[B)V

    :cond_0
    return-void
.end method

.method public final onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[B)V
    .locals 2

    .line 2
    invoke-virtual {p3}, [B->clone()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    new-instance v0, La/s;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p2, p3, v1}, La/s;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p0, p1, v0}, La/u;->a(Landroid/bluetooth/BluetoothGatt;Ljava/lang/Runnable;)V

    return-void
.end method

.method public final onCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .locals 1

    if-eqz p3, :cond_0

    new-instance p2, La/p;

    const/4 v0, 0x2

    invoke-direct {p2, p0, p3, v0}, La/p;-><init>(Ljava/lang/Object;II)V

    invoke-virtual {p0, p1, p2}, La/u;->a(Landroid/bluetooth/BluetoothGatt;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public final onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 1

    new-instance v0, La/t;

    invoke-direct {v0, p0, p2, p3, p1}, La/t;-><init>(La/u;IILandroid/bluetooth/BluetoothGatt;)V

    invoke-virtual {p0, p1, v0}, La/u;->a(Landroid/bluetooth/BluetoothGatt;Ljava/lang/Runnable;)V

    return-void
.end method

.method public final onDescriptorWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
    .locals 2

    new-instance v0, La/b;

    const/4 v1, 0x2

    invoke-direct {v0, p0, p2, p3, v1}, La/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    invoke-virtual {p0, p1, v0}, La/u;->a(Landroid/bluetooth/BluetoothGatt;Ljava/lang/Runnable;)V

    return-void
.end method

.method public final onMtuChanged(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 2

    new-instance v0, La/o;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p3, p2, v1}, La/o;-><init>(Ljava/lang/Object;III)V

    invoke-virtual {p0, p1, v0}, La/u;->a(Landroid/bluetooth/BluetoothGatt;Ljava/lang/Runnable;)V

    return-void
.end method

.method public final onServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V
    .locals 2

    new-instance v0, La/b;

    const/4 v1, 0x3

    invoke-direct {v0, p0, p2, p1, v1}, La/b;-><init>(Ljava/lang/Object;ILjava/lang/Object;I)V

    invoke-virtual {p0, p1, v0}, La/u;->a(Landroid/bluetooth/BluetoothGatt;Ljava/lang/Runnable;)V

    return-void
.end method
