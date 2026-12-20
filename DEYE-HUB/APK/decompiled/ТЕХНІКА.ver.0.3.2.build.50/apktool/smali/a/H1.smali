.class public final La/H1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:J

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:J


# direct methods
.method public constructor <init>(IJ)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v0, "run"

    iput-object v0, p0, La/H1;->c:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, La/H1;->d:Ljava/lang/String;

    iput p1, p0, La/H1;->a:I

    iput-wide p2, p0, La/H1;->b:J

    return-void
.end method
