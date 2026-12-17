.class public final La/F;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field public b:I

.field public c:J

.field public d:I


# virtual methods
.method public final a(I)V
    .locals 2

    iput p1, p0, La/F;->b:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, La/F;->c:J

    const/4 p1, 0x0

    iput p1, p0, La/F;->d:I

    return-void
.end method

.method public final b(ILjava/lang/Exception;)La/G;
    .locals 9

    new-instance v0, La/G;

    iget v2, p0, La/F;->a:I

    iget v3, p0, La/F;->b:I

    if-nez p2, :cond_0

    const/4 p2, 0x0

    :goto_0
    move v4, p2

    goto :goto_1

    :cond_0
    iget v1, p0, La/F;->d:I

    if-eqz v1, :cond_1

    move v4, v1

    goto :goto_1

    :cond_1
    invoke-static {p2}, La/I;->g(Ljava/lang/Exception;)I

    move-result p2

    goto :goto_0

    :goto_1
    sget-object p2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    iget-wide v7, p0, La/F;->c:J

    sub-long/2addr v5, v7

    invoke-virtual {p2, v5, v6}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    move v1, p1

    invoke-direct/range {v0 .. v6}, La/G;-><init>(IIIIJ)V

    return-object v0
.end method
