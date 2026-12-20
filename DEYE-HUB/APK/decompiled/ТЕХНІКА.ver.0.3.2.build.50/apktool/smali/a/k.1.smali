.class public final La/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La/c0;


# instance fields
.field public final a:Ljava/util/concurrent/atomic/AtomicLong;

.field public final synthetic b:La/l;

.field public final synthetic c:La/e0;

.field public final synthetic d:I

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public constructor <init>(La/l;La/e0;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/k;->b:La/l;

    iput-object p2, p0, La/k;->c:La/e0;

    iput p3, p0, La/k;->d:I

    iput-object p4, p0, La/k;->e:Ljava/lang/String;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object p1, p0, La/k;->a:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 8

    iget-object v0, p0, La/k;->a:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long v4, v2, v0

    const-wide/16 v6, 0xc8

    cmp-long v4, v4, v6

    if-ltz v4, :cond_1

    iget-object v4, p0, La/k;->a:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4, v0, v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, La/k;->c:La/e0;

    iget-object v4, v0, La/e0;->s:Ljava/lang/String;

    iget-object v0, p0, La/k;->b:La/l;

    iget-object v0, v0, La/l;->i:Landroid/os/Handler;

    iget v3, p0, La/k;->d:I

    iget-object v5, p0, La/k;->e:Ljava/lang/String;

    iget-object v6, p0, La/k;->c:La/e0;

    new-instance v1, La/j;

    move-object v2, p0

    move v7, p1

    invoke-direct/range {v1 .. v7}, La/j;-><init>(La/k;ILjava/lang/String;Ljava/lang/String;La/e0;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method
