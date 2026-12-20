.class public final synthetic La/W0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/X0;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(La/X0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/W0;->a:La/X0;

    iput-object p2, p0, La/W0;->b:Ljava/lang/String;

    iput-object p3, p0, La/W0;->c:Ljava/lang/String;

    iput-object p4, p0, La/W0;->d:Ljava/lang/String;

    iput-object p5, p0, La/W0;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    iget-object v0, p0, La/W0;->a:La/X0;

    iget-object v1, p0, La/W0;->b:Ljava/lang/String;

    iget-object v4, p0, La/W0;->c:Ljava/lang/String;

    iget-object v5, p0, La/W0;->d:Ljava/lang/String;

    iget-object v2, p0, La/W0;->e:Ljava/lang/String;

    iget-object v0, v0, La/X0;->a:Lua/tehnika/monitor/MainActivity;

    iget-object v3, v0, Lua/tehnika/monitor/MainActivity;->X:La/y;

    if-eqz v3, :cond_6

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->i:Z

    if-eqz v6, :cond_6

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->h:Z

    if-eqz v6, :cond_6

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->k:Z

    if-nez v6, :cond_6

    iget-boolean v6, v0, Lua/tehnika/monitor/MainActivity;->l:Z

    if-nez v6, :cond_6

    iget-object v6, v0, Lua/tehnika/monitor/MainActivity;->Z:La/y;

    if-ne v6, v3, :cond_6

    iget-object v6, v0, Lua/tehnika/monitor/MainActivity;->a0:La/B;

    if-eqz v6, :cond_6

    invoke-virtual {v3}, La/y;->b()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, v0, Lua/tehnika/monitor/MainActivity;->a0:La/B;

    iget-object v1, v1, La/B;->a:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    if-eqz v5, :cond_6

    const-string v1, "s[0-9]{1,16}"

    invoke-virtual {v5, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_3

    :cond_0
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    const/4 v6, 0x0

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0x1000

    if-gt v7, v8, :cond_3

    const-string v7, ","

    invoke-virtual {v2, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v7, v2

    move v8, v6

    :goto_0
    if-lt v8, v7, :cond_1

    goto :goto_1

    :cond_1
    aget-object v9, v2, v8

    iget-object v10, v0, Lua/tehnika/monitor/MainActivity;->a0:La/B;

    iget-object v10, v10, La/B;->d:Ljava/util/Map;

    invoke-interface {v10, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, La/D;

    if-eqz v10, :cond_2

    iget-boolean v10, v10, La/D;->i:Z

    if-eqz v10, :cond_2

    invoke-interface {v1, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v2

    const/16 v7, 0x30

    if-gt v2, v7, :cond_5

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->f:La/d1;

    if-nez v2, :cond_4

    iget-object v2, v0, Lua/tehnika/monitor/MainActivity;->e:La/m1;

    goto :goto_2

    :cond_4
    iget-object v2, v2, La/d1;->c:[La/m1;

    aget-object v2, v2, v6

    :goto_2
    invoke-virtual {v2, v3, v4, v5, v1}, La/m1;->m(La/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/LinkedHashSet;)Z

    move-result v1

    if-nez v1, :cond_6

    :cond_5
    sget-object v6, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const/4 v7, 0x1

    move-object v2, v0

    invoke-virtual/range {v2 .. v7}, Lua/tehnika/monitor/MainActivity;->W(La/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    :cond_6
    :goto_3
    return-void
.end method
