.class public final La/O0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La/c0;


# instance fields
.field public final synthetic a:Lua/tehnika/monitor/MainActivity;

.field public final synthetic b:Ljava/util/concurrent/atomic/AtomicLong;

.field public final synthetic c:J

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:La/e0;

.field public final synthetic f:La/f0;


# direct methods
.method public constructor <init>(Lua/tehnika/monitor/MainActivity;Ljava/util/concurrent/atomic/AtomicLong;JLjava/lang/String;La/e0;La/f0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/O0;->a:Lua/tehnika/monitor/MainActivity;

    iput-object p2, p0, La/O0;->b:Ljava/util/concurrent/atomic/AtomicLong;

    iput-wide p3, p0, La/O0;->c:J

    iput-object p5, p0, La/O0;->d:Ljava/lang/String;

    iput-object p6, p0, La/O0;->e:La/e0;

    iput-object p7, p0, La/O0;->f:La/f0;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object p1, p0, La/O0;->b:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    sub-long v4, v0, v2

    const-wide/16 v6, 0xfa

    cmp-long v4, v4, v6

    if-ltz v4, :cond_1

    invoke-virtual {p1, v2, v3, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, La/O0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v0, La/N0;

    iget-object v5, p0, La/O0;->e:La/e0;

    iget-object v6, p0, La/O0;->f:La/f0;

    iget-wide v2, p0, La/O0;->c:J

    iget-object v4, p0, La/O0;->d:Ljava/lang/String;

    const/4 v7, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, La/N0;-><init>(La/O0;JLjava/lang/String;La/e0;La/f0;I)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public final b(II)V
    .locals 8

    iget-object p1, p0, La/O0;->b:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    iget-object p1, p0, La/O0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v0, La/N0;

    iget-object v5, p0, La/O0;->e:La/e0;

    iget-object v6, p0, La/O0;->f:La/f0;

    iget-wide v2, p0, La/O0;->c:J

    iget-object v4, p0, La/O0;->d:Ljava/lang/String;

    const/4 v7, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, La/N0;-><init>(La/O0;JLjava/lang/String;La/e0;La/f0;I)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
