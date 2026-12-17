.class public final La/M0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:La/a;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:J

.field public final e:La/h;

.field public f:Z

.field public g:I

.field public h:I


# direct methods
.method public constructor <init>(La/a;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashSet;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, La/h;

    invoke-direct {v0, p6}, La/h;-><init>(Ljava/util/LinkedHashSet;)V

    iput-object v0, p0, La/M0;->e:La/h;

    iput-object p1, p0, La/M0;->a:La/a;

    iput-object p2, p0, La/M0;->b:Ljava/lang/String;

    iput-object p3, p0, La/M0;->c:Ljava/lang/String;

    iput-wide p4, p0, La/M0;->d:J

    return-void
.end method
