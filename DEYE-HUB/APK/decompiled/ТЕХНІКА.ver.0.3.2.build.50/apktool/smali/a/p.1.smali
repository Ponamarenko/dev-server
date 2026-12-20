.class public final synthetic La/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;II)V
    .locals 0

    iput p3, p0, La/p;->a:I

    iput-object p1, p0, La/p;->c:Ljava/lang/Object;

    iput p2, p0, La/p;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget v0, p0, La/p;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, La/p;->c:Ljava/lang/Object;

    check-cast v0, La/u;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "tx_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, La/p;->b:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, La/u;->a:La/v;

    invoke-virtual {v0, v1}, La/v;->f(Ljava/lang/String;)V

    return-void

    :pswitch_0
    iget-object v0, p0, La/p;->c:Ljava/lang/Object;

    check-cast v0, La/r;

    iget-object v1, v0, La/r;->a:La/v;

    iget-object v2, v1, La/v;->g:La/r;

    if-ne v2, v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "scan_"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, La/p;->b:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, La/v;->c(Ljava/lang/String;)V

    :cond_0
    return-void

    :pswitch_1
    iget-object v0, p0, La/p;->c:Ljava/lang/Object;

    check-cast v0, La/v;

    iget v1, p0, La/p;->b:I

    invoke-virtual {v0, v1}, La/v;->h(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
