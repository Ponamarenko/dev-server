.class public final La/k1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:La/y;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:J

.field public final e:La/E;

.field public f:Z

.field public g:I

.field public h:I


# direct methods
.method public constructor <init>(La/y;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashSet;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, La/E;

    invoke-direct {v0, p6}, La/E;-><init>(Ljava/util/Set;)V

    iput-object v0, p0, La/k1;->e:La/E;

    iput-object p1, p0, La/k1;->a:La/y;

    iput-object p2, p0, La/k1;->b:Ljava/lang/String;

    iput-object p3, p0, La/k1;->c:Ljava/lang/String;

    iput-wide p4, p0, La/k1;->d:J

    return-void
.end method
