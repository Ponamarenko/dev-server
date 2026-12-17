.class public final synthetic La/C0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/J;

.field public final synthetic b:I

.field public final synthetic c:J

.field public final synthetic d:La/a;

.field public final synthetic e:La/G;


# direct methods
.method public synthetic constructor <init>(La/J;IJLa/a;La/G;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/C0;->a:La/J;

    iput p2, p0, La/C0;->b:I

    iput-wide p3, p0, La/C0;->c:J

    iput-object p5, p0, La/C0;->d:La/a;

    iput-object p6, p0, La/C0;->e:La/G;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, La/C0;->a:La/J;

    iget-object v0, v0, La/J;->b:Ljava/lang/Object;

    check-cast v0, La/F0;

    iget-wide v1, p0, La/C0;->c:J

    iget v3, p0, La/C0;->b:I

    invoke-virtual {v0, v3, v1, v2}, La/F0;->a(IJ)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, v0, La/F0;->f:Lua/tehnika/monitor/MainActivity;

    if-nez v3, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    const/4 v1, 0x3

    :goto_0
    iget-object v2, p0, La/C0;->d:La/a;

    iget-boolean v2, v2, La/a;->c:Z

    iget-object v3, p0, La/C0;->e:La/G;

    iget-object v0, v0, Lua/tehnika/monitor/MainActivity;->K:La/I;

    invoke-virtual {v0, v1, v2, v3}, La/I;->d(IZLa/G;)V

    :cond_1
    return-void
.end method
