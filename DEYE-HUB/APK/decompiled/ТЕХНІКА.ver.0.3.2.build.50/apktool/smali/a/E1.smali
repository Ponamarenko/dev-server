.class public final La/E1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:I

.field public final c:La/y;

.field public final d:Ljava/lang/String;

.field public e:I

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public j:J

.field public k:J

.field public l:Ljava/lang/String;

.field public m:Ljava/lang/String;

.field public n:Ljava/lang/String;

.field public o:Ljava/lang/String;

.field public p:I

.field public q:I

.field public r:Ljava/lang/String;

.field public s:Ljava/lang/String;

.field public t:Ljava/lang/String;

.field public u:Ljava/lang/String;

.field public v:Ljava/lang/Double;

.field public w:Z


# direct methods
.method public constructor <init>(IILa/y;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "wifi"

    iput-object v0, p0, La/E1;->l:Ljava/lang/String;

    const-string v0, "none"

    iput-object v0, p0, La/E1;->m:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, La/E1;->n:Ljava/lang/String;

    iput-object v0, p0, La/E1;->o:Ljava/lang/String;

    iput-object v0, p0, La/E1;->r:Ljava/lang/String;

    iput-object v0, p0, La/E1;->s:Ljava/lang/String;

    const-string v1, "pending"

    iput-object v1, p0, La/E1;->t:Ljava/lang/String;

    iput-object v0, p0, La/E1;->u:Ljava/lang/String;

    iput p1, p0, La/E1;->a:I

    iput p1, p0, La/E1;->e:I

    iput p2, p0, La/E1;->b:I

    iput-object p3, p0, La/E1;->c:La/y;

    iput-object p4, p0, La/E1;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    iget v0, p0, La/E1;->g:I

    if-nez v0, :cond_0

    iget-object v0, p0, La/E1;->s:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, La/E1;->v:Ljava/lang/Double;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public final b(La/q1;)V
    .locals 6

    iget-object v0, p1, La/q1;->d:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_0
    iput-object v0, p0, La/E1;->r:Ljava/lang/String;

    iget-object v0, p1, La/q1;->e:Ljava/lang/Double;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isFinite(D)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmpl-double v2, v2, v4

    if-lez v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iput-object v0, p0, La/E1;->v:Ljava/lang/Double;

    const/4 v0, 0x1

    iget v2, p1, La/q1;->a:I

    if-eq v2, v0, :cond_3

    const/4 v0, 0x3

    if-ne v2, v0, :cond_2

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :cond_3
    :goto_2
    iput v2, p0, La/E1;->g:I

    iget-object v0, p1, La/q1;->c:Ljava/lang/String;

    if-nez v0, :cond_4

    goto :goto_3

    :cond_4
    move-object v1, v0

    :goto_3
    iput-object v1, p0, La/E1;->s:Ljava/lang/String;

    iget p1, p1, La/q1;->b:I

    iput p1, p0, La/E1;->f:I

    const-string p1, "micro-2250-4"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, La/E1;->w:Z

    return-void
.end method

.method public final c()Z
    .locals 2

    const-string v0, "ok"

    iget-object v1, p0, La/E1;->t:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final d(La/q1;)Z
    .locals 6

    if-eqz p1, :cond_4

    iget-object v0, p0, La/E1;->r:Ljava/lang/String;

    const-string v1, ""

    iget-object v2, p1, La/q1;->d:Ljava/lang/String;

    if-nez v2, :cond_0

    move-object v2, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, La/E1;->v:Ljava/lang/Double;

    if-eqz v0, :cond_1

    iget-object v0, p1, La/q1;->e:Ljava/lang/Double;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    iget-object v0, p0, La/E1;->v:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    sub-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v4, 0x3fb999999999999aL    # 0.1

    cmpg-double v0, v2, v4

    if-gez v0, :cond_4

    :cond_1
    iget v0, p0, La/E1;->g:I

    if-eqz v0, :cond_2

    iget v2, p1, La/q1;->a:I

    if-ne v2, v0, :cond_4

    :cond_2
    iget v0, p0, La/E1;->f:I

    iget v2, p1, La/q1;->b:I

    if-ne v0, v2, :cond_4

    iget-object v0, p0, La/E1;->s:Ljava/lang/String;

    iget-object p1, p1, La/q1;->c:Ljava/lang/String;

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    move-object v1, p1

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    const/4 p1, 0x0

    return p1
.end method
