.class public final La/B1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:Z

.field public final c:J


# direct methods
.method public constructor <init>(IZJ)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, La/B1;->b:Z

    const-wide/16 p1, 0x3e7

    add-long/2addr p1, p3

    const-wide/16 v0, 0x3e8

    div-long/2addr p1, v0

    long-to-int p1, p1

    iput p1, p0, La/B1;->a:I

    const-wide/16 p1, 0x0

    cmp-long v2, p3, p1

    if-lez v2, :cond_1

    const-wide/16 p1, 0x1

    sub-long/2addr p3, p1

    rem-long/2addr p3, v0

    add-long/2addr p1, p3

    :cond_1
    iput-wide p1, p0, La/B1;->c:J

    return-void
.end method
