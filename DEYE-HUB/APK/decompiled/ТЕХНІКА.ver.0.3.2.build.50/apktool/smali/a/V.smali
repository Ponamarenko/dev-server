.class public final synthetic La/V;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, La/V;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .locals 1

    iget v0, p0, La/V;->a:I

    check-cast p1, La/b0;

    packed-switch v0, :pswitch_data_0

    iget p1, p1, La/b0;->f:I

    const/16 v0, 0x22c3

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    :cond_0
    return p1

    :pswitch_0
    iget-object p1, p1, La/b0;->c:Ljava/lang/String;

    invoke-static {p1}, La/e0;->m(Ljava/lang/String;)I

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
