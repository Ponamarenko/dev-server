.class public final synthetic La/N;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# virtual methods
.method public final run()V
    .locals 3

    sget-object v0, La/Q;->g:Landroid/content/Context;

    if-eqz v0, :cond_0

    new-instance v1, La/O;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, La/O;-><init>(Ljava/lang/Object;I)V

    sget-object v0, La/Q;->b:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
