.class public final synthetic La/J0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/F0;

.field public final synthetic b:J

.field public final synthetic c:La/y;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Ljava/util/Map;

.field public final synthetic g:Z


# direct methods
.method public synthetic constructor <init>(La/F0;JLa/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/J0;->a:La/F0;

    iput-wide p2, p0, La/J0;->b:J

    iput-object p4, p0, La/J0;->c:La/y;

    iput-object p5, p0, La/J0;->d:Ljava/lang/String;

    iput-object p6, p0, La/J0;->e:Ljava/lang/String;

    iput-object p7, p0, La/J0;->f:Ljava/util/Map;

    iput-boolean p8, p0, La/J0;->g:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    iget-object v0, p0, La/J0;->a:La/F0;

    iget-wide v1, p0, La/J0;->b:J

    iget-object v4, p0, La/J0;->c:La/y;

    iget-object v5, p0, La/J0;->d:Ljava/lang/String;

    iget-object v6, p0, La/J0;->e:Ljava/lang/String;

    iget-object v7, p0, La/J0;->f:Ljava/util/Map;

    iget-boolean v8, p0, La/J0;->g:Z

    iget-object v3, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v3, Lua/tehnika/monitor/MainActivity;

    iget-object v3, v3, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    invoke-virtual {v3, v1, v2, v4}, La/m1;->b(JLa/y;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, La/F0;->a:Ljava/lang/Object;

    check-cast v1, Lua/tehnika/monitor/MainActivity;

    iget-boolean v2, v1, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v2, :cond_0

    iget-boolean v2, v1, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v2, :cond_0

    iget-boolean v2, v1, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v2, :cond_0

    iget-object v1, v1, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-ne v1, v4, :cond_0

    iget-object v0, v0, La/F0;->a:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lua/tehnika/monitor/MainActivity;

    invoke-virtual/range {v3 .. v8}, Lua/tehnika/monitor/MainActivity;->W(La/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    :cond_0
    return-void
.end method
