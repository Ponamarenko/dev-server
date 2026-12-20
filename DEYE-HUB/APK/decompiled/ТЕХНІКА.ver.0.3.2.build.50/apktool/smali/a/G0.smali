.class public final synthetic La/G0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/F0;

.field public final synthetic c:J

.field public final synthetic d:La/y;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/io/Serializable;


# direct methods
.method public synthetic constructor <init>(La/F0;JLa/y;Ljava/lang/Object;Ljava/io/Serializable;I)V
    .locals 0

    iput p7, p0, La/G0;->a:I

    iput-object p1, p0, La/G0;->b:La/F0;

    iput-wide p2, p0, La/G0;->c:J

    iput-object p4, p0, La/G0;->d:La/y;

    iput-object p5, p0, La/G0;->e:Ljava/lang/Object;

    iput-object p6, p0, La/G0;->f:Ljava/io/Serializable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    iget v0, p0, La/G0;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, La/G0;->b:La/F0;

    iget-object v0, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v0, Lua/tehnika/monitor/MainActivity;

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    iget-wide v2, p0, La/G0;->c:J

    iget-object v4, p0, La/G0;->d:La/y;

    invoke-virtual {v1, v2, v3, v4}, La/m1;->b(JLa/y;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->q:La/z;

    invoke-virtual {v1, v4}, La/z;->a(La/y;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, La/G0;->e:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, La/G0;->f:Ljava/io/Serializable;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v4, v1}, Lua/tehnika/monitor/MainActivity;->Z(Ljava/lang/String;Ljava/lang/String;La/y;Ljava/lang/String;)V

    :cond_0
    return-void

    :pswitch_0
    iget-object v0, p0, La/G0;->b:La/F0;

    iget-wide v1, p0, La/G0;->c:J

    iget-object v4, p0, La/G0;->d:La/y;

    iget-object v3, p0, La/G0;->e:Ljava/lang/Object;

    move-object v5, v3

    check-cast v5, La/B;

    iget-object v3, p0, La/G0;->f:Ljava/io/Serializable;

    move-object v6, v3

    check-cast v6, Ljava/util/LinkedHashMap;

    iget-object v3, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v3, Lua/tehnika/monitor/MainActivity;

    iget-object v3, v3, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v3, v1, v2, v4}, La/m1;->b(JLa/y;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v1, Lua/tehnika/monitor/MainActivity;

    iget-boolean v2, v1, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v2, :cond_1

    iget-boolean v2, v1, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v2, :cond_1

    iget-boolean v2, v1, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v2, :cond_1

    iget-object v1, v1, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-ne v1, v4, :cond_1

    iget-object v0, v0, La/F0;->a:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lua/tehnika/monitor/MainActivity;

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    invoke-virtual/range {v3 .. v9}, Lua/tehnika/monitor/MainActivity;->X(La/y;La/B;Ljava/util/LinkedHashMap;Ljava/lang/String;J)V

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
