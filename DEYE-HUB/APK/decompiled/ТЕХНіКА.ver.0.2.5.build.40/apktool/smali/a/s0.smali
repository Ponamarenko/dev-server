.class public final synthetic La/s0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La/B0;


# instance fields
.field public final synthetic a:La/x0;

.field public final synthetic b:La/a;


# direct methods
.method public synthetic constructor <init>(La/x0;La/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/s0;->a:La/x0;

    iput-object p2, p0, La/s0;->b:La/a;

    return-void
.end method


# virtual methods
.method public final h()Ljava/net/Socket;
    .locals 3

    iget-object v0, p0, La/s0;->a:La/x0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v1, Lua/tehnika/monitor/MainActivity;->Q:I

    iget-object v0, v0, La/x0;->f:Lua/tehnika/monitor/MainActivity;

    const/4 v1, 0x0

    iget-object v2, p0, La/s0;->b:La/a;

    invoke-virtual {v0, v2, v2, v1}, Lua/tehnika/monitor/MainActivity;->R(La/a;La/a;La/W0;)Ljava/net/Socket;

    move-result-object v0

    return-object v0
.end method
