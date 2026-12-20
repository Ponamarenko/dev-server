.class public final synthetic La/g1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BooleanSupplier;


# instance fields
.field public final synthetic a:La/m1;

.field public final synthetic b:J

.field public final synthetic c:La/y;


# direct methods
.method public synthetic constructor <init>(La/m1;JLa/y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/g1;->a:La/m1;

    iput-wide p2, p0, La/g1;->b:J

    iput-object p4, p0, La/g1;->c:La/y;

    return-void
.end method


# virtual methods
.method public final getAsBoolean()Z
    .locals 4

    iget-object v0, p0, La/g1;->a:La/m1;

    iget-wide v1, p0, La/g1;->b:J

    iget-object v3, p0, La/g1;->c:La/y;

    invoke-virtual {v0, v1, v2, v3}, La/m1;->b(JLa/y;)Z

    move-result v0

    return v0
.end method
