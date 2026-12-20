.class public final synthetic La/U;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic a:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic b:La/b0;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;La/b0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/U;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, La/U;->b:La/b0;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    check-cast p1, Ljava/lang/String;

    check-cast p2, La/b0;

    iget-object p1, p0, La/U;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v0, p0, La/U;->b:La/b0;

    const/4 v1, 0x1

    if-nez p2, :cond_0

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-object v0

    :cond_0
    iget-object v2, v0, La/b0;->c:Ljava/lang/String;

    invoke-static {v2}, La/e0;->m(Ljava/lang/String;)I

    move-result v2

    iget-object v3, p2, La/b0;->c:Ljava/lang/String;

    invoke-static {v3}, La/e0;->m(Ljava/lang/String;)I

    move-result v4

    if-ge v2, v4, :cond_1

    iget-object v2, v0, La/b0;->c:Ljava/lang/String;

    move-object v7, v2

    goto :goto_0

    :cond_1
    move-object v7, v3

    :goto_0
    iget-object v2, v0, La/b0;->d:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    iget-object v5, p2, La/b0;->d:Ljava/lang/String;

    if-eqz v4, :cond_2

    move-object v8, v5

    goto :goto_1

    :cond_2
    move-object v8, v2

    :goto_1
    iget-object v2, v0, La/b0;->e:Ljava/lang/String;

    invoke-static {v2}, La/e0;->j(Ljava/lang/String;)I

    move-result v2

    iget-object v4, p2, La/b0;->e:Ljava/lang/String;

    invoke-static {v4}, La/e0;->j(Ljava/lang/String;)I

    move-result v6

    if-le v2, v6, :cond_3

    move-object v2, v0

    goto :goto_2

    :cond_3
    move-object v2, p2

    :goto_2
    iget-object v6, v2, La/b0;->b:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_4

    const-string v2, ""

    :goto_3
    move-object v9, v2

    goto :goto_4

    :cond_4
    iget-object v2, v2, La/b0;->e:Ljava/lang/String;

    goto :goto_3

    :goto_4
    iget v2, v0, La/b0;->f:I

    iget v10, p2, La/b0;->f:I

    invoke-static {v2, v10}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-ne v2, v10, :cond_6

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    iget-object v3, p2, La/b0;->b:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_5

    :cond_5
    return-object p2

    :cond_6
    :goto_5
    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    new-instance v4, La/b0;

    iget-object v5, v0, La/b0;->a:Ljava/lang/String;

    move v10, v2

    invoke-direct/range {v4 .. v10}, La/b0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v4
.end method
