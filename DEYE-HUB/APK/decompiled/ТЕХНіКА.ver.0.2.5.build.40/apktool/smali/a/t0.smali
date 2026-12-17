.class public final synthetic La/t0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/F;

.field public final synthetic b:I

.field public final synthetic c:J

.field public final synthetic d:J

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(La/F;IJJLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/t0;->a:La/F;

    iput p2, p0, La/t0;->b:I

    iput-wide p3, p0, La/t0;->c:J

    iput-wide p5, p0, La/t0;->d:J

    iput-object p7, p0, La/t0;->e:Ljava/lang/String;

    iput-object p8, p0, La/t0;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget-object v0, p0, La/t0;->a:La/F;

    iget-object v1, v0, La/F;->b:Ljava/lang/Object;

    check-cast v1, La/x0;

    iget-wide v2, p0, La/t0;->c:J

    iget v4, p0, La/t0;->b:I

    invoke-virtual {v1, v4, v2, v3}, La/x0;->a(IJ)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, La/t0;->e:Ljava/lang/String;

    iget-object v0, v0, La/F;->b:Ljava/lang/Object;

    check-cast v0, La/x0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iget-wide v5, p0, La/t0;->d:J

    invoke-virtual {v0, v2, v4, v5, v6}, La/x0;->c(Lorg/json/JSONObject;IJ)V

    const-string v3, "kind"

    invoke-static {v2, v3, v1}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "message"

    iget-object v3, p0, La/t0;->f:Ljava/lang/String;

    invoke-static {v2, v1, v3}, Lua/tehnika/monitor/MainActivity;->B(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, v0, La/x0;->f:Lua/tehnika/monitor/MainActivity;

    const-string v1, "onGroupStatus"

    invoke-virtual {v0, v1, v2}, Lua/tehnika/monitor/MainActivity;->o(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
