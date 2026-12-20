.class public final synthetic La/Y0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:La/l0;

.field public final synthetic b:I

.field public final synthetic c:J

.field public final synthetic d:La/y;

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Ljava/lang/String;

.field public final synthetic g:Ljava/util/Map;

.field public final synthetic h:Z


# direct methods
.method public synthetic constructor <init>(La/l0;IJLa/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/Y0;->a:La/l0;

    iput p2, p0, La/Y0;->b:I

    iput-wide p3, p0, La/Y0;->c:J

    iput-object p5, p0, La/Y0;->d:La/y;

    iput-object p6, p0, La/Y0;->e:Ljava/lang/String;

    iput-object p7, p0, La/Y0;->f:Ljava/lang/String;

    iput-object p8, p0, La/Y0;->g:Ljava/util/Map;

    iput-boolean p9, p0, La/Y0;->h:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    iget-object v0, p0, La/Y0;->a:La/l0;

    iget-object v0, v0, La/l0;->b:Ljava/lang/Object;

    check-cast v0, La/d1;

    iget v1, p0, La/Y0;->b:I

    iget-wide v2, p0, La/Y0;->c:J

    invoke-virtual {v0, v1, v2, v3}, La/d1;->a(IJ)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v2, v0, La/d1;->f:Lua/tehnika/monitor/MainActivity;

    iget-object v3, p0, La/Y0;->d:La/y;

    iget-object v4, p0, La/Y0;->e:Ljava/lang/String;

    iget-object v5, p0, La/Y0;->f:Ljava/lang/String;

    iget-object v6, p0, La/Y0;->g:Ljava/util/Map;

    iget-boolean v7, p0, La/Y0;->h:Z

    invoke-virtual/range {v2 .. v7}, Lua/tehnika/monitor/MainActivity;->W(La/y;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    :cond_0
    return-void
.end method
