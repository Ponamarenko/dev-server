.class public final La/i0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:J

.field public final h:J

.field public final i:J

.field public final j:J

.field public final k:J


# direct methods
.method public constructor <init>(IIIIIJIJJJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, La/i0;->a:I

    iput p2, p0, La/i0;->b:I

    iput p3, p0, La/i0;->c:I

    iput p4, p0, La/i0;->d:I

    iput p5, p0, La/i0;->e:I

    iput-wide p6, p0, La/i0;->g:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, La/i0;->h:J

    iput p8, p0, La/i0;->f:I

    iput-wide p9, p0, La/i0;->i:J

    iput-wide p11, p0, La/i0;->j:J

    iput-wide p13, p0, La/i0;->k:J

    return-void
.end method
