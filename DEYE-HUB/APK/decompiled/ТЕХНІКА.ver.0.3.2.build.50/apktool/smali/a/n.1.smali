.class public final synthetic La/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/v;


# direct methods
.method public synthetic constructor <init>(La/v;I)V
    .locals 0

    iput p2, p0, La/n;->a:I

    iput-object p1, p0, La/n;->b:La/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget v0, p0, La/n;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, La/n;->b:La/v;

    iget-object v1, v0, La/v;->r:Ljava/lang/String;

    const-string v2, "wait"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "timeout"

    invoke-virtual {v0, v1}, La/v;->f(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "timeout_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, La/v;->r:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, La/v;->c(Ljava/lang/String;)V

    :goto_0
    return-void

    :pswitch_0
    iget-object v0, p0, La/n;->b:La/v;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, La/n;

    const/4 v2, 0x4

    invoke-direct {v1, v0, v2}, La/n;-><init>(La/v;I)V

    invoke-virtual {v0, v1}, La/v;->e(Ljava/lang/Runnable;)V

    return-void

    :pswitch_1
    iget-object v0, p0, La/n;->b:La/v;

    invoke-virtual {v0}, La/v;->j()V

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, v0, La/v;->c:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v0, v0, La/v;->b:La/l;

    iget-object v2, v0, La/l;->d:La/I1;

    invoke-virtual {v2}, La/I1;->d()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2}, La/I1;->b()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    goto :goto_1

    :cond_1
    iput-object v1, v0, La/l;->m:Ljava/util/List;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v1, "fail"

    const-string v2, "none"

    invoke-virtual {v0, v1, v2}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_3

    invoke-virtual {v0, v3}, La/l;->d(I)V

    goto :goto_1

    :cond_3
    const-string v1, "choose"

    invoke-virtual {v0, v1, v3}, La/l;->b(Ljava/lang/String;I)V

    :cond_4
    :goto_1
    return-void

    :pswitch_2
    iget-object v0, p0, La/n;->b:La/v;

    invoke-virtual {v0}, La/v;->j()V

    const/16 v1, 0x17

    iput v1, v0, La/v;->l:I

    new-instance v1, La/x;

    invoke-direct {v1}, La/x;-><init>()V

    iput-object v1, v0, La/v;->q:La/x;

    const/4 v1, 0x0

    iput v1, v0, La/v;->o:I

    iput-boolean v1, v0, La/v;->p:Z

    const-string v2, "connect"

    invoke-virtual {v0, v2}, La/v;->i(Ljava/lang/String;)V

    iput-object v2, v0, La/v;->r:Ljava/lang/String;

    const/16 v2, 0x2ee0

    invoke-virtual {v0, v2}, La/v;->k(I)V

    iget-object v2, v0, La/v;->h:Landroid/bluetooth/BluetoothDevice;

    new-instance v3, La/u;

    invoke-direct {v3, v0}, La/u;-><init>(La/v;)V

    const/4 v4, 0x2

    iget-object v5, v0, La/v;->a:Landroid/app/Activity;

    invoke-virtual {v2, v5, v1, v3, v4}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;I)Landroid/bluetooth/BluetoothGatt;

    move-result-object v1

    iput-object v1, v0, La/v;->i:Landroid/bluetooth/BluetoothGatt;

    if-nez v1, :cond_5

    const-string v1, "gatt_open"

    invoke-virtual {v0, v1}, La/v;->c(Ljava/lang/String;)V

    :cond_5
    return-void

    :pswitch_3
    iget-object v0, p0, La/n;->b:La/v;

    iget-object v1, v0, La/v;->a:Landroid/app/Activity;

    const-class v2, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/BluetoothManager;

    if-nez v2, :cond_6

    const/4 v2, 0x0

    goto :goto_2

    :cond_6
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v2

    :goto_2
    if-eqz v2, :cond_9

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v2

    iput-object v2, v0, La/v;->f:Landroid/bluetooth/le/BluetoothLeScanner;

    if-nez v2, :cond_7

    goto :goto_3

    :cond_7
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-ge v2, v3, :cond_8

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "location_mode"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "location"

    invoke-virtual {v0, v1}, La/v;->c(Ljava/lang/String;)V

    goto :goto_4

    :cond_8
    const-string v1, "scan"

    invoke-virtual {v0, v1}, La/v;->i(Ljava/lang/String;)V

    new-instance v1, La/r;

    invoke-direct {v1, v0}, La/r;-><init>(La/v;)V

    iput-object v1, v0, La/v;->g:La/r;

    iget-object v2, v0, La/v;->f:Landroid/bluetooth/le/BluetoothLeScanner;

    invoke-virtual {v2, v1}, Landroid/bluetooth/le/BluetoothLeScanner;->startScan(Landroid/bluetooth/le/ScanCallback;)V

    new-instance v1, La/n;

    const/4 v2, 0x2

    invoke-direct {v1, v0, v2}, La/n;-><init>(La/v;I)V

    iput-object v1, v0, La/v;->t:Ljava/lang/Runnable;

    iget-object v0, v0, La/v;->d:Landroid/os/Handler;

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_4

    :cond_9
    :goto_3
    const-string v1, "off"

    invoke-virtual {v0, v1}, La/v;->c(Ljava/lang/String;)V

    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
