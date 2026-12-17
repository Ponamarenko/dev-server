.class public final La/G;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:J

.field public final f:J


# direct methods
.method public constructor <init>(IIIIJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, La/G;->a:I

    iput p2, p0, La/G;->b:I

    iput p3, p0, La/G;->c:I

    iput p4, p0, La/G;->d:I

    iput-wide p5, p0, La/G;->e:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, La/G;->f:J

    return-void
.end method
