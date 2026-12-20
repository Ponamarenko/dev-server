.class public final synthetic La/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:La/l;

.field public final synthetic b:I

.field public final synthetic c:La/E1;


# direct methods
.method public synthetic constructor <init>(La/l;ILa/E1;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/e;->a:La/l;

    iput p2, p0, La/e;->b:I

    iput-object p3, p0, La/e;->c:La/E1;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 5

    check-cast p1, La/q1;

    iget-object v0, p0, La/e;->a:La/l;

    iget-object v1, v0, La/l;->i:Landroid/os/Handler;

    new-instance v2, La/h;

    iget-object v3, p0, La/e;->c:La/E1;

    iget v4, p0, La/e;->b:I

    invoke-direct {v2, v0, v4, v3, p1}, La/h;-><init>(La/l;ILa/E1;La/q1;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
