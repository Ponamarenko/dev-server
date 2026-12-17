.class public final La/i0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La/B;


# instance fields
.field public final synthetic a:Lua/tehnika/monitor/MainActivity;

.field public final synthetic b:Ljava/util/concurrent/atomic/AtomicLong;

.field public final synthetic c:J

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:La/D;

.field public final synthetic f:La/E;


# direct methods
.method public constructor <init>(Lua/tehnika/monitor/MainActivity;Ljava/util/concurrent/atomic/AtomicLong;JLjava/lang/String;La/D;La/E;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    iput-object p2, p0, La/i0;->b:Ljava/util/concurrent/atomic/AtomicLong;

    iput-wide p3, p0, La/i0;->c:J

    iput-object p5, p0, La/i0;->d:Ljava/lang/String;

    iput-object p6, p0, La/i0;->e:La/D;

    iput-object p7, p0, La/i0;->f:La/E;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, La/i0;->b:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    sub-long v5, v0, v3

    const-wide/16 v7, 0xfa

    cmp-long v5, v5, v7

    if-ltz v5, :cond_1

    invoke-virtual {v2, v3, v4, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v1, La/h0;

    iget-object v6, p0, La/i0;->e:La/D;

    iget-object v7, p0, La/i0;->f:La/E;

    iget-wide v3, p0, La/i0;->c:J

    iget-object v5, p0, La/i0;->d:Ljava/lang/String;

    const/4 v8, 0x1

    move-object v2, p0

    invoke-direct/range {v1 .. v8}, La/h0;-><init>(La/i0;JLjava/lang/String;La/D;La/E;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public final b(II)V
    .locals 8

    iget-object p1, p0, La/i0;->b:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    iget-object p1, p0, La/i0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object p1, p1, Lua/tehnika/monitor/MainActivity;->a:Landroid/os/Handler;

    new-instance v0, La/h0;

    iget-object v5, p0, La/i0;->e:La/D;

    iget-object v6, p0, La/i0;->f:La/E;

    iget-wide v2, p0, La/i0;->c:J

    iget-object v4, p0, La/i0;->d:Ljava/lang/String;

    const/4 v7, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, La/h0;-><init>(La/i0;JLjava/lang/String;La/D;La/E;I)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
