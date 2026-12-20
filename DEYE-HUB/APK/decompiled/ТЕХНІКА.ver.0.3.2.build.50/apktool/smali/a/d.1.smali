.class public final synthetic La/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BooleanSupplier;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La/l;

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(La/l;II)V
    .locals 0

    iput p3, p0, La/d;->a:I

    iput-object p1, p0, La/d;->b:La/l;

    iput p2, p0, La/d;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getAsBoolean()Z
    .locals 2

    iget v0, p0, La/d;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, La/d;->b:La/l;

    iget v1, p0, La/d;->c:I

    invoke-virtual {v0, v1}, La/l;->k(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0

    :pswitch_0
    iget-object v0, p0, La/d;->b:La/l;

    iget v1, p0, La/d;->c:I

    invoke-virtual {v0, v1}, La/l;->k(I)Z

    move-result v0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
