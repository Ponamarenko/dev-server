.class public final La/n0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La/B;


# instance fields
.field public final a:Ljava/util/concurrent/atomic/AtomicLong;

.field public final synthetic b:Lua/tehnika/monitor/MainActivity;

.field public final synthetic c:La/g1;


# direct methods
.method public constructor <init>(Lua/tehnika/monitor/MainActivity;La/g1;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/n0;->b:Lua/tehnika/monitor/MainActivity;

    iput-object p2, p0, La/n0;->c:La/g1;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object p1, p0, La/n0;->a:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, La/n0;->a:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    sub-long v5, v0, v3

    const-wide/16 v7, 0xfa

    cmp-long v5, v5, v7

    if-ltz v5, :cond_0

    invoke-virtual {v2, v3, v4, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, La/n0;->b:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/V;

    iget-object v2, p0, La/n0;->c:La/g1;

    const/4 v3, 0x1

    invoke-direct {v1, p0, v2, v3}, La/V;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public final b(II)V
    .locals 2

    iget-object p1, p0, La/n0;->a:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    invoke-virtual {p0}, La/n0;->a()V

    return-void
.end method
