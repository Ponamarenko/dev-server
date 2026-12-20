.class public final La/h0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:J

.field public e:I

.field public f:I

.field public g:J

.field public h:J

.field public i:J

.field public j:J


# virtual methods
.method public final a(I)V
    .locals 6

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne p1, v3, :cond_0

    iget v4, p0, La/h0;->c:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_0

    invoke-virtual {p0, v0, v1}, La/h0;->b(J)J

    move-result-wide v3

    iput-wide v3, p0, La/h0;->g:J

    goto :goto_0

    :cond_0
    const/4 v4, 0x3

    if-ne p1, v4, :cond_1

    iget v5, p0, La/h0;->c:I

    if-ne v5, v3, :cond_1

    invoke-virtual {p0, v0, v1}, La/h0;->b(J)J

    move-result-wide v3

    iput-wide v3, p0, La/h0;->h:J

    goto :goto_0

    :cond_1
    const/4 v3, 0x4

    if-ne p1, v3, :cond_2

    iget v3, p0, La/h0;->c:I

    if-ne v3, v4, :cond_2

    invoke-virtual {p0, v0, v1}, La/h0;->b(J)J

    move-result-wide v3

    iput-wide v3, p0, La/h0;->i:J

    goto :goto_0

    :cond_2
    const-wide/16 v3, -0x1

    iput-wide v3, p0, La/h0;->i:J

    iput-wide v3, p0, La/h0;->h:J

    iput-wide v3, p0, La/h0;->g:J

    iput v2, p0, La/h0;->e:I

    :goto_0
    iput p1, p0, La/h0;->c:I

    iput-wide v0, p0, La/h0;->d:J

    iput v2, p0, La/h0;->e:I

    return-void
.end method

.method public final b(J)J
    .locals 3

    sget-object v0, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    iget-wide v1, p0, La/h0;->d:J

    sub-long/2addr p1, v1

    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p1

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final c(Ljava/lang/Exception;)V
    .locals 2

    iget v0, p0, La/h0;->e:I

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, La/h0;->b(J)J

    move-result-wide v0

    iput-wide v0, p0, La/h0;->j:J

    invoke-static {p1}, La/k0;->d(Ljava/lang/Exception;)I

    move-result p1

    iput p1, p0, La/h0;->e:I

    return-void
.end method

.method public final d(ILjava/lang/Exception;)La/i0;
    .locals 18

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    iget v2, v0, La/h0;->e:I

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    new-instance v3, La/i0;

    iget v5, v0, La/h0;->a:I

    iget v6, v0, La/h0;->b:I

    iget v7, v0, La/h0;->c:I

    if-nez p2, :cond_1

    :goto_1
    move v8, v1

    goto :goto_2

    :cond_1
    if-eqz v2, :cond_2

    iget v1, v0, La/h0;->e:I

    goto :goto_1

    :cond_2
    invoke-static/range {p2 .. p2}, La/k0;->d(Ljava/lang/Exception;)I

    move-result v1

    goto :goto_1

    :goto_2
    if-eqz v2, :cond_3

    iget-wide v1, v0, La/h0;->j:J

    :goto_3
    move-wide v9, v1

    goto :goto_4

    :cond_3
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, La/h0;->b(J)J

    move-result-wide v1

    goto :goto_3

    :goto_4
    iget v11, v0, La/h0;->f:I

    iget-wide v12, v0, La/h0;->g:J

    iget-wide v14, v0, La/h0;->h:J

    iget-wide v1, v0, La/h0;->i:J

    move/from16 v4, p1

    move-wide/from16 v16, v1

    invoke-direct/range {v3 .. v17}, La/i0;-><init>(IIIIIJIJJJ)V

    return-object v3
.end method
