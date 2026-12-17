.class public final synthetic La/n0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/r0;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(La/r0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/n0;->a:La/r0;

    iput-object p2, p0, La/n0;->b:Ljava/lang/String;

    iput-object p3, p0, La/n0;->c:Ljava/lang/String;

    iput-object p4, p0, La/n0;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    iget-object v0, p0, La/n0;->a:La/r0;

    iget-object v1, p0, La/n0;->b:Ljava/lang/String;

    iget-object v4, p0, La/n0;->c:Ljava/lang/String;

    iget-object v5, p0, La/n0;->d:Ljava/lang/String;

    iget-object v2, v0, La/r0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v3, v2, Lua/tehnika/monitor/MainActivity;->M:La/a;

    if-eqz v5, :cond_2

    const-string v0, "[0-9]{1,16}"

    invoke-virtual {v5, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, v2, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v0, :cond_2

    iget-boolean v0, v2, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v0, :cond_2

    iget-boolean v0, v2, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v0, :cond_2

    iget-boolean v0, v2, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v0, :cond_2

    if-eqz v3, :cond_2

    invoke-virtual {v3}, La/a;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->O:La/a;

    if-ne v0, v3, :cond_2

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->P:La/e;

    if-eqz v0, :cond_2

    iget-object v0, v0, La/e;->a:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->f:La/x0;

    if-nez v0, :cond_1

    iget-object v0, v2, Lua/tehnika/monitor/MainActivity;->e:La/H0;

    goto :goto_0

    :cond_1
    iget-object v0, v0, La/x0;->c:[La/H0;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    :goto_0
    const/4 v1, 0x0

    invoke-virtual {v0, v3, v4, v5, v1}, La/H0;->i(La/a;Ljava/lang/String;Ljava/lang/String;Ljava/util/LinkedHashSet;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v6, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const/4 v7, 0x1

    invoke-virtual/range {v2 .. v7}, Lua/tehnika/monitor/MainActivity;->H(La/a;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    :cond_2
    :goto_1
    return-void
.end method
