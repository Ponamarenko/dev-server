.class public final synthetic La/E0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BooleanSupplier;


# instance fields
.field public final synthetic a:La/L0;

.field public final synthetic b:J

.field public final synthetic c:La/a;


# direct methods
.method public synthetic constructor <init>(La/L0;JLa/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/E0;->a:La/L0;

    iput-wide p2, p0, La/E0;->b:J

    iput-object p4, p0, La/E0;->c:La/a;

    return-void
.end method


# virtual methods
.method public final getAsBoolean()Z
    .locals 4

    iget-object v0, p0, La/E0;->a:La/L0;

    iget-wide v1, p0, La/E0;->b:J

    iget-object v3, p0, La/E0;->c:La/a;

    invoke-virtual {v0, v1, v2, v3}, La/L0;->b(JLa/a;)Z

    move-result v0

    return v0
.end method
