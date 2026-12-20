.class public final synthetic La/w0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lua/tehnika/monitor/MainActivity;

.field public final synthetic b:J

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lua/tehnika/monitor/MainActivity;JLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/w0;->a:Lua/tehnika/monitor/MainActivity;

    iput-wide p2, p0, La/w0;->b:J

    iput-object p4, p0, La/w0;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, La/w0;->a:Lua/tehnika/monitor/MainActivity;

    iget-boolean v1, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v1, :cond_0

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->r:La/G1;

    iget-wide v2, p0, La/w0;->b:J

    iget-object v4, p0, La/w0;->c:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, v4}, La/G1;->d(JLjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, v2, v3, v4}, Lua/tehnika/monitor/MainActivity;->c0(JLjava/lang/String;)V

    :cond_0
    return-void
.end method
