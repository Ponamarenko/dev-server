.class public final synthetic La/D0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/J;

.field public final synthetic b:I

.field public final synthetic c:J

.field public final synthetic d:La/a;


# direct methods
.method public synthetic constructor <init>(La/J;IJLa/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/D0;->a:La/J;

    iput p2, p0, La/D0;->b:I

    iput-wide p3, p0, La/D0;->c:J

    iput-object p5, p0, La/D0;->d:La/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, La/D0;->a:La/J;

    iget-object v0, v0, La/J;->b:Ljava/lang/Object;

    check-cast v0, La/F0;

    iget v1, p0, La/D0;->b:I

    iget-wide v2, p0, La/D0;->c:J

    invoke-virtual {v0, v1, v2, v3}, La/F0;->a(IJ)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, v0, La/F0;->a:Ljava/lang/String;

    iget-object v0, v0, La/F0;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v3, p0, La/D0;->d:La/a;

    invoke-static {v0, v3, v2, v1}, Lua/tehnika/monitor/MainActivity;->b(Lua/tehnika/monitor/MainActivity;La/a;Ljava/lang/String;I)Z

    :cond_0
    return-void
.end method
