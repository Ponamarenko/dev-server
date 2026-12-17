.class public final synthetic La/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BooleanSupplier;


# instance fields
.field public final synthetic a:La/B;


# direct methods
.method public synthetic constructor <init>(La/B;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/z;->a:La/B;

    return-void
.end method


# virtual methods
.method public final getAsBoolean()Z
    .locals 1

    iget-object v0, p0, La/z;->a:La/B;

    invoke-virtual {v0}, La/B;->k()Z

    move-result v0

    return v0
.end method
