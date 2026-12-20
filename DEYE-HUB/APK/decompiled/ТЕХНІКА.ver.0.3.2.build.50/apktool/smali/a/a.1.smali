.class public final synthetic La/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/l;

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(La/l;II)V
    .locals 0

    iput p3, p0, La/a;->a:I

    iput-object p1, p0, La/a;->b:La/l;

    iput p2, p0, La/a;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget v0, p0, La/a;->a:I

    packed-switch v0, :pswitch_data_0

    iget v0, p0, La/a;->c:I

    iget-object v1, p0, La/a;->b:La/l;

    invoke-virtual {v1, v0}, La/l;->k(I)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "serial"

    iget-object v2, v1, La/l;->r:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    const-string v2, "none"

    invoke-virtual {v1, v0, v2}, La/l;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v0, "skip"

    const-string v2, "skipped"

    invoke-virtual {v1, v0, v2}, La/l;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void

    :pswitch_0
    iget-object v0, p0, La/a;->b:La/l;

    iget v1, p0, La/a;->c:I

    invoke-virtual {v0, v1}, La/l;->k(I)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, La/l;->n()V

    :cond_2
    return-void

    :pswitch_1
    iget v0, p0, La/a;->c:I

    iget-object v1, p0, La/a;->b:La/l;

    invoke-virtual {v1, v0}, La/l;->k(I)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, v1, La/l;->y:Z

    if-eqz v0, :cond_3

    iget-boolean v0, v1, La/l;->z:Z

    if-nez v0, :cond_3

    invoke-virtual {v1}, La/l;->t()V

    :cond_3
    return-void

    :pswitch_2
    iget-object v0, p0, La/a;->b:La/l;

    iget v1, p0, La/a;->c:I

    invoke-virtual {v0, v1}, La/l;->k(I)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, v0, La/l;->d:La/I1;

    invoke-virtual {v1}, La/I1;->d()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0}, La/l;->l()V

    :cond_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
