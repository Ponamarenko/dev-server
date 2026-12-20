.class public final La/E0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La/c0;


# instance fields
.field public final a:Ljava/util/concurrent/atomic/AtomicLong;

.field public final synthetic b:Lua/tehnika/monitor/MainActivity;

.field public final synthetic c:La/U1;


# direct methods
.method public constructor <init>(Lua/tehnika/monitor/MainActivity;La/U1;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/E0;->b:Lua/tehnika/monitor/MainActivity;

    iput-object p2, p0, La/E0;->c:La/U1;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object p1, p0, La/E0;->a:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object p1, p0, La/E0;->a:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    sub-long v4, v0, v2

    const-wide/16 v6, 0xfa

    cmp-long v4, v4, v6

    if-ltz v4, :cond_0

    invoke-virtual {p1, v2, v3, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, La/E0;->b:Lua/tehnika/monitor/MainActivity;

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v0, La/q;

    iget-object v1, p0, La/E0;->c:La/U1;

    const/4 v2, 0x2

    invoke-direct {v0, p0, v1, v2}, La/q;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public final b(II)V
    .locals 2

    iget-object p1, p0, La/E0;->a:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    invoke-virtual {p0, p2}, La/E0;->a(I)V

    return-void
.end method
