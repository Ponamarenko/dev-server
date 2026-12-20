.class public final La/y1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:J

.field public final b:Ljava/lang/String;

.field public final c:La/y;

.field public final d:La/y;

.field public final e:J


# direct methods
.method public constructor <init>(JJLa/y;Ljava/lang/String;J)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, La/y1;->a:J

    invoke-static {p3, p4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, La/y1;->b:Ljava/lang/String;

    iput-object p5, p0, La/y1;->c:La/y;

    const-wide/16 p1, 0x1388

    add-long/2addr p7, p1

    iput-wide p7, p0, La/y1;->e:J

    new-instance v0, La/y;

    invoke-virtual {p5}, La/y;->d()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x0

    iget v3, p5, La/y;->e:I

    iget v4, p5, La/y;->f:I

    iget-object v5, p5, La/y;->b:Ljava/lang/String;

    move-object v1, p6

    invoke-direct/range {v0 .. v6}, La/y;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Z)V

    iput-object v0, p0, La/y1;->d:La/y;

    return-void
.end method
