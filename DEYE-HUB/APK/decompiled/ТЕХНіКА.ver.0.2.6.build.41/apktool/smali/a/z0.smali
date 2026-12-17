.class public final synthetic La/z0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/H;

.field public final synthetic b:I

.field public final synthetic c:J

.field public final synthetic d:La/a;


# direct methods
.method public synthetic constructor <init>(La/H;IJLa/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/z0;->a:La/H;

    iput p2, p0, La/z0;->b:I

    iput-wide p3, p0, La/z0;->c:J

    iput-object p5, p0, La/z0;->d:La/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, La/z0;->a:La/H;

    iget-object v0, v0, La/H;->b:Ljava/lang/Object;

    check-cast v0, La/B0;

    iget v1, p0, La/z0;->b:I

    iget-wide v2, p0, La/z0;->c:J

    invoke-virtual {v0, v1, v2, v3}, La/B0;->a(IJ)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, v0, La/B0;->a:Ljava/lang/String;

    iget-object v0, v0, La/B0;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v3, p0, La/z0;->d:La/a;

    invoke-static {v0, v3, v2, v1}, Lua/tehnika/monitor/MainActivity;->a(Lua/tehnika/monitor/MainActivity;La/a;Ljava/lang/String;I)Z

    :cond_0
    return-void
.end method
