.class public final La/r;
.super Landroid/bluetooth/le/ScanCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:La/v;


# direct methods
.method public constructor <init>(La/v;)V
    .locals 0

    iput-object p1, p0, La/r;->a:La/v;

    invoke-direct {p0}, Landroid/bluetooth/le/ScanCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onScanFailed(I)V
    .locals 3

    iget-object v0, p0, La/r;->a:La/v;

    iget-object v0, v0, La/v;->d:Landroid/os/Handler;

    new-instance v1, La/p;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, v2}, La/p;-><init>(Ljava/lang/Object;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final onScanResult(ILandroid/bluetooth/le/ScanResult;)V
    .locals 2

    iget-object p1, p0, La/r;->a:La/v;

    iget-object p1, p1, La/v;->d:Landroid/os/Handler;

    new-instance v0, La/q;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p2, v1}, La/q;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
