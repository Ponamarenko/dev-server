.class public final synthetic La/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/k;

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:La/e0;

.field public final synthetic f:I


# direct methods
.method public synthetic constructor <init>(La/k;ILjava/lang/String;Ljava/lang/String;La/e0;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/j;->a:La/k;

    iput p2, p0, La/j;->b:I

    iput-object p3, p0, La/j;->c:Ljava/lang/String;

    iput-object p4, p0, La/j;->d:Ljava/lang/String;

    iput-object p5, p0, La/j;->e:La/e0;

    iput p6, p0, La/j;->f:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, La/j;->a:La/k;

    iget-object v0, v0, La/k;->b:La/l;

    iget v1, p0, La/j;->b:I

    invoke-virtual {v0, v1}, La/l;->k(I)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "addresses"

    iget-object v2, p0, La/j;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v2, p0, La/j;->d:Ljava/lang/String;

    :cond_0
    iget-object v1, p0, La/j;->e:La/e0;

    invoke-virtual {v1}, La/e0;->h()I

    move-result v1

    iget v3, p0, La/j;->f:I

    invoke-virtual {v0, v2, v1, v3}, La/l;->A(Ljava/lang/String;II)V

    :cond_1
    return-void
.end method
