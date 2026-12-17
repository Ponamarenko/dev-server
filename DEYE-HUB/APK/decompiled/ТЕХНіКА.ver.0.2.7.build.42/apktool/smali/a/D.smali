.class public final La/D;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final y:[Ljava/lang/String;

.field public static final z:[I


# instance fields
.field public final a:La/C;

.field public final b:Ljava/util/ArrayList;

.field public final c:Ljava/util/HashSet;

.field public final d:Ljava/lang/String;

.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:I

.field public final j:I

.field public final k:Ljava/util/concurrent/ConcurrentHashMap;

.field public final l:Ljava/util/Set;

.field public final m:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final n:Ljava/util/concurrent/atomic/AtomicInteger;

.field public volatile o:Ljava/net/DatagramSocket;

.field public volatile p:Ljava/util/concurrent/ExecutorService;

.field public volatile q:J

.field public volatile r:Z

.field public volatile s:Ljava/lang/String;

.field public final t:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final u:La/K;

.field public v:Z

.field public w:La/P0;

.field public final x:Ljava/util/concurrent/ConcurrentHashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "WIFIKIT-214028-READ"

    const-string v1, "HF-A11ASSISTHREAD"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/D;->y:[Ljava/lang/String;

    const/16 v0, 0x22c3

    const/16 v1, 0x1f6

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, La/D;->z:[I

    return-void
.end method

.method public constructor <init>(La/E;ILjava/util/List;La/C;)V
    .locals 10

    .line 1
    invoke-virtual {p1}, La/E;->e()Ljava/util/ArrayList;

    move-result-object v1

    new-instance v8, La/K;

    invoke-direct {v8, p3, p4}, La/K;-><init>(Ljava/util/List;La/C;)V

    const/16 v6, 0xfa

    const/16 v7, 0x4b0

    iget-object v2, p1, La/E;->c:Ljava/lang/String;

    const/16 v4, 0x50

    const/16 v5, 0x1bb

    move-object v0, p0

    move v3, p2

    move-object v9, p4

    invoke-direct/range {v0 .. v9}, La/D;-><init>(Ljava/util/ArrayList;Ljava/lang/String;IIIIILa/K;La/C;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Ljava/lang/String;IIIIILa/K;La/C;)V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, La/D;->k:Ljava/util/concurrent/ConcurrentHashMap;

    .line 4
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, La/D;->l:Ljava/util/Set;

    .line 5
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, La/D;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, La/D;->r:Z

    const-string v0, "addresses"

    iput-object v0, p0, La/D;->s:Ljava/lang/String;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/D;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 7
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, La/D;->x:Ljava/util/concurrent/ConcurrentHashMap;

    .line 8
    iput-object p9, p0, La/D;->a:La/C;

    iput-object p8, p0, La/D;->u:La/K;

    new-instance p8, Ljava/util/ArrayList;

    invoke-direct {p8, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p8, p0, La/D;->b:Ljava/util/ArrayList;

    new-instance p8, Ljava/util/HashSet;

    invoke-direct {p8, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p8, p0, La/D;->c:Ljava/util/HashSet;

    iput-object p2, p0, La/D;->d:Ljava/lang/String;

    iput p3, p0, La/D;->e:I

    const p1, 0xbf03

    iput p1, p0, La/D;->f:I

    iput p4, p0, La/D;->g:I

    iput p5, p0, La/D;->h:I

    iput p6, p0, La/D;->i:I

    iput p7, p0, La/D;->j:I

    return-void
.end method

.method public static f(Ljava/lang/String;)I
    .locals 1

    const-string v0, "udp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x3

    return p0

    :cond_0
    const-string v0, "tcp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_1
    const-string v0, "dns"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static i(Ljava/lang/String;)I
    .locals 1

    const-string v0, "logger"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const-string v0, "possible"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x2

    return p0
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 10

    iget-object v0, p0, La/D;->c:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, La/D;->m()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static {p1, p2}, La/o;->s(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    if-nez v0, :cond_3

    iget-boolean v3, p0, La/D;->v:Z

    if-eqz v3, :cond_5

    const-string v3, "\u0000"

    const-string v4, ""

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v3, ","

    const/4 v4, -0x1

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    array-length v3, p1

    const/4 v4, 0x3

    if-eq v3, v4, :cond_1

    goto :goto_0

    :cond_1
    aget-object v3, p1, v1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "0.0.0.0"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    :cond_2
    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v4, "(?i)([0-9a-f]{2}[:-]?){5}[0-9a-f]{2}"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 v3, 0x2

    aget-object p1, p1, v3

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v3, "(?i)d[0-9a-f]{11}"

    invoke-virtual {p1, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_3
    iget-boolean p1, p0, La/D;->v:Z

    if-eqz p1, :cond_4

    new-instance v3, La/A;

    const-string v8, "logger-hint"

    const/16 v9, 0x22c3

    const-string v5, ""

    const-string v6, "possible"

    const-string v7, ""

    move-object v4, p2

    invoke-direct/range {v3 .. v9}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iget-object p1, p0, La/D;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, v4, v3}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_5

    return v2

    :cond_4
    new-instance p1, La/A;

    aget-object p2, v0, v1

    aget-object v0, v0, v2

    const-string v1, "logger"

    invoke-direct {p1, p2, v0, v1}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, La/D;->e(La/A;)Z

    move-result p1

    return p1

    :cond_5
    :goto_0
    return v1
.end method

.method public final b()V
    .locals 2

    iget-object v0, p0, La/D;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, La/D;->u:La/K;

    invoke-virtual {v0}, La/K;->b()V

    invoke-virtual {p0}, La/D;->c()V

    iget-object v0, p0, La/D;->p:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_0
    return-void
.end method

.method public final c()V
    .locals 2

    iget-object v0, p0, La/D;->o:Ljava/net/DatagramSocket;

    const/4 v1, 0x0

    iput-object v1, p0, La/D;->o:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    :cond_0
    iget-object v0, p0, La/D;->l:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/Socket;

    :try_start_0
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0
.end method

.method public final d(La/B;)V
    .locals 13

    iget-object v0, p0, La/D;->o:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_d

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_6

    invoke-virtual {p0}, La/D;->m()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    :cond_0
    iget-object v2, p0, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v0

    :cond_1
    :goto_1
    if-lt v4, v3, :cond_3

    const-wide/16 v2, 0x226

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    iget-object v2, p0, La/D;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v2

    iget-object v3, p0, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ne v2, v3, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p0}, La/D;->m()Z

    move-result v6

    if-eqz v6, :cond_4

    goto/16 :goto_7

    :cond_4
    iget-object v6, p0, La/D;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v6, v5}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    invoke-virtual {p0, v5}, La/D;->h(Ljava/lang/String;)V

    const-wide/16 v5, 0x3

    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    :cond_5
    if-nez v1, :cond_1

    iget-object v5, p0, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iget-object v5, p0, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    invoke-interface {p1}, La/B;->a()V

    goto :goto_1

    :cond_6
    :goto_2
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x4

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v2

    add-long v9, v2, v0

    iget-object v0, p0, La/D;->w:La/P0;

    iget-object v0, v0, La/P0;->e:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashSet;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_8

    goto/16 :goto_7

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p0}, La/D;->m()Z

    move-result v1

    if-nez v1, :cond_c

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    cmp-long v1, v1, v9

    if-ltz v1, :cond_9

    goto :goto_7

    :cond_9
    iget-object v1, p0, La/D;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_3

    :cond_a
    iget-object v1, p0, La/D;->a:La/C;

    iget v6, p0, La/D;->e:I

    iget-object v11, p0, La/D;->l:Ljava/util/Set;

    new-instance v12, La/z;

    invoke-direct {v12, p0}, La/z;-><init>(La/D;)V

    invoke-virtual {v12}, La/z;->getAsBoolean()Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_5

    :cond_b
    :try_start_0
    invoke-interface {v1}, La/C;->g()Ljava/net/Socket;

    move-result-object v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1

    const/16 v7, 0x28a

    const/16 v8, 0x4e2

    move-object v5, v3

    :try_start_1
    invoke-static/range {v4 .. v12}, La/o;->l(Ljava/net/Socket;Ljava/lang/String;IIIJLjava/util/Set;Ljava/util/function/BooleanSupplier;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_4
    move-object v4, v1

    goto :goto_6

    :catch_0
    move-object v3, v5

    :catch_1
    :goto_5
    const-string v1, ""

    goto :goto_4

    :goto_6
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    new-instance v2, La/A;

    const-string v6, ""

    const-string v7, "tcp"

    const-string v5, "logger"

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v8}, La/A;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0, v2}, La/D;->e(La/A;)Z

    move-result v1

    if-eqz v1, :cond_7

    iget-object v1, p0, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iget-object v2, p0, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-interface {p1, v1, v2}, La/B;->b(II)V

    goto :goto_3

    :cond_c
    :goto_7
    return-void

    :cond_d
    new-instance p1, Ljava/io/IOException;

    const-string v0, "VPN"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final e(La/A;)Z
    .locals 4

    iget-object v0, p0, La/D;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, La/D;->c:Ljava/util/HashSet;

    iget-object v1, p1, La/A;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iget-object v2, p0, La/D;->k:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v3, La/s;

    invoke-direct {v3, v0, p1}, La/s;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;La/A;)V

    invoke-virtual {v2, v1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->compute(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public final g(Ljava/lang/String;II)I
    .locals 4

    invoke-virtual {p0}, La/D;->m()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    iget-object v0, p0, La/D;->a:La/C;

    invoke-interface {v0}, La/C;->g()Ljava/net/Socket;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_9
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_9

    iget-object v2, p0, La/D;->l:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :try_start_1
    invoke-virtual {p0}, La/D;->m()Z

    move-result v3
    :try_end_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_7
    .catch Ljava/net/ConnectException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1

    invoke-interface {v2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_2
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    return v1

    :cond_1
    :try_start_3
    new-instance v3, Ljava/net/InetSocketAddress;

    invoke-direct {v3, p1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v3, p3}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_3
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_7
    .catch Ljava/net/ConnectException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    invoke-interface {v2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_4
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    const/4 p1, 0x2

    return p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_2
    move-exception p1

    goto :goto_0

    :catch_3
    invoke-interface {v2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_5
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    :catch_4
    return v1

    :goto_0
    :try_start_6
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "refused"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    const-string p2, "econnrefused"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-eqz p1, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    invoke-interface {v2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_7
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5

    :catch_5
    return v1

    :goto_1
    invoke-interface {v2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_8
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6

    :catch_6
    throw p1

    :catch_7
    invoke-interface {v2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_9
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_8

    :catch_8
    const/4 p1, -0x1

    return p1

    :catch_9
    return v1
.end method

.method public final h(Ljava/lang/String;)V
    .locals 8

    iget-object v0, p0, La/D;->o:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, La/D;->m()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    sget-object v1, La/D;->y:[Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x2

    if-lt v2, v3, :cond_1

    goto :goto_1

    :cond_1
    aget-object v3, v1, v2

    :try_start_0
    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    new-instance v4, Ljava/net/DatagramPacket;

    array-length v5, v3

    invoke-static {p1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v6

    iget v7, p0, La/D;->f:I

    invoke-direct {v4, v3, v5, v6, v7}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v0, v4}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public final j()Ljava/util/ArrayList;
    .locals 7

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, La/D;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-boolean v1, p0, La/D;->v:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_0
    :goto_0
    if-lt v3, v2, :cond_1

    new-instance v2, La/q;

    invoke-direct {v2, v1}, La/q;-><init>(Ljava/util/HashSet;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, La/A;

    iget-object v5, v4, La/A;->e:Ljava/lang/String;

    const-string v6, "port"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v4, v4, La/A;->a:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    :goto_1
    new-instance v1, La/t;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, La/t;-><init>(I)V

    invoke-static {v1}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, La/u;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, La/t;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, La/t;-><init>(I)V

    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public final k(La/B;)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v1, La/D;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2f

    iget-object v0, v1, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1f

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x2d

    invoke-virtual {v0, v5, v6}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v5

    add-long/2addr v5, v3

    iput-wide v5, v1, La/D;->q:J

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-wide/16 v5, 0x1f4

    const/4 v7, 0x0

    :try_start_0
    iget-object v0, v1, La/D;->a:La/C;

    invoke-interface {v0}, La/C;->k()Ljava/net/DatagramSocket;

    move-result-object v0

    iput-object v0, v1, La/D;->o:Ljava/net/DatagramSocket;

    invoke-virtual {v0, v3}, Ljava/net/DatagramSocket;->setReuseAddress(Z)V

    new-instance v8, Ljava/net/InetSocketAddress;

    const-string v9, "0.0.0.0"

    invoke-direct {v8, v9, v7}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v8}, Ljava/net/DatagramSocket;->bind(Ljava/net/SocketAddress;)V

    iget-object v8, v1, La/D;->w:La/P0;

    if-nez v8, :cond_1

    invoke-virtual {v0, v3}, Ljava/net/DatagramSocket;->setBroadcast(Z)V

    goto :goto_1

    :catchall_0
    move-exception v0

    goto/16 :goto_1c

    :catch_0
    move-exception v0

    :goto_0
    move-object v8, v4

    goto :goto_3

    :catch_1
    move-exception v0

    goto :goto_0

    :cond_1
    :goto_1
    const/16 v8, 0x96

    invoke-virtual {v0, v8}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    new-instance v8, Ljava/lang/Thread;

    new-instance v9, La/v;

    const/4 v10, 0x0

    invoke-direct {v9, v1, v0, v2, v10}, La/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const-string v0, "tehnika-lan-udp"

    invoke-direct {v8, v9, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_b
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    iget-object v0, v1, La/D;->d:Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-virtual {v1, v0}, La/D;->h(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v4, v8

    goto/16 :goto_1c

    :catch_2
    move-exception v0

    goto :goto_3

    :catch_3
    move-exception v0

    goto :goto_3

    :cond_2
    :goto_2
    move-object v4, v8

    goto :goto_4

    :catch_4
    move-object v4, v8

    goto/16 :goto_1a

    :goto_3
    :try_start_2
    iget-object v9, v1, La/D;->o:Ljava/net/DatagramSocket;

    iput-object v4, v1, La/D;->o:Ljava/net/DatagramSocket;

    if-eqz v9, :cond_3

    invoke-virtual {v9}, Ljava/net/DatagramSocket;->close()V

    :cond_3
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :goto_4
    :try_start_3
    invoke-virtual {v1}, La/D;->m()Z

    move-result v0
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_b
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v0, :cond_5

    iget-object v0, v1, La/D;->u:La/K;

    invoke-virtual {v0}, La/K;->b()V

    invoke-virtual {v1}, La/D;->c()V

    iget-object v0, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :try_start_4
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v5, v6, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_5

    goto :goto_5

    :catch_5
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_4
    :goto_5
    if-eqz v4, :cond_2f

    :goto_6
    :try_start_5
    invoke-virtual {v4, v5, v6}, Ljava/lang/Thread;->join(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_6

    goto/16 :goto_1f

    :catch_6
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto/16 :goto_1f

    :cond_5
    :try_start_6
    iget-object v0, v1, La/D;->w:La/P0;

    if-eqz v0, :cond_7

    invoke-virtual/range {p0 .. p1}, La/D;->d(La/B;)V
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_b
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    iget-object v0, v1, La/D;->u:La/K;

    invoke-virtual {v0}, La/K;->b()V

    invoke-virtual {v1}, La/D;->c()V

    iget-object v0, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_6

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :try_start_7
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v5, v6, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_7

    :catch_7
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_6
    :goto_7
    if-eqz v4, :cond_2f

    goto :goto_6

    :cond_7
    :try_start_8
    iget-object v0, v1, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, v0, v2, v7}, La/D;->l(Ljava/util/ArrayList;La/B;Z)V

    iget-boolean v0, v1, La/D;->v:Z
    :try_end_8
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_8} :catch_b
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    const-wide/16 v8, 0xfa

    const-string v10, "retry"

    if-eqz v0, :cond_11

    :try_start_9
    invoke-virtual {v1}, La/D;->m()Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, v1, La/D;->x:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    iput-object v10, v1, La/D;->s:Ljava/lang/String;

    iget-object v0, v1, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    iget-object v0, v1, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    invoke-interface {v2}, La/B;->a()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v10, v1, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v11

    move v12, v7

    :cond_8
    :goto_8
    if-lt v12, v11, :cond_a

    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v1}, La/D;->j()Ljava/util/ArrayList;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v12

    move v13, v7

    :goto_9
    if-lt v13, v12, :cond_9

    new-instance v11, La/w;

    invoke-direct {v11, v10}, La/w;-><init>(Ljava/util/HashSet;)V

    invoke-static {v11}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    invoke-virtual {v1, v0, v2, v3}, La/D;->l(Ljava/util/ArrayList;La/B;Z)V

    goto :goto_a

    :cond_9
    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    check-cast v14, La/A;

    iget-object v14, v14, La/A;->a:Ljava/lang/String;

    invoke-virtual {v10, v14}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_a
    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    check-cast v13, Ljava/lang/String;

    iget-object v14, v1, La/D;->x:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v14, v13}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_8

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_b
    :goto_a
    iget-object v0, v1, La/D;->d:Ljava/lang/String;

    if-eqz v0, :cond_c

    invoke-virtual {v1, v0}, La/D;->h(Ljava/lang/String;)V

    :cond_c
    iget-object v0, v1, La/D;->o:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_d

    invoke-virtual {v1}, La/D;->m()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V

    :cond_d
    iget-boolean v0, v1, La/D;->r:Z

    iget-object v2, v1, La/D;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_f

    iget-object v2, v1, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    iget-object v8, v1, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-lt v2, v8, :cond_e

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    iget-wide v10, v1, La/D;->q:J

    cmp-long v2, v8, v10

    if-ltz v2, :cond_f

    :cond_e
    move v7, v3

    :cond_f
    or-int/2addr v0, v7

    iput-boolean v0, v1, La/D;->r:Z
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_9} :catch_b
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    iget-object v0, v1, La/D;->u:La/K;

    invoke-virtual {v0}, La/K;->b()V

    invoke-virtual {v1}, La/D;->c()V

    iget-object v0, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_10

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :try_start_a
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v5, v6, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_a} :catch_8

    goto :goto_b

    :catch_8
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_10
    :goto_b
    if-eqz v4, :cond_2f

    goto/16 :goto_6

    :cond_11
    :try_start_b
    invoke-virtual {v1}, La/D;->m()Z

    move-result v0

    const/16 v11, 0xc

    if-nez v0, :cond_14

    iget-object v0, v1, La/D;->x:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_14

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v12, v1, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v13

    move v14, v7

    :goto_c
    if-lt v14, v13, :cond_12

    iput-object v10, v1, La/D;->s:Ljava/lang/String;

    iget-object v10, v1, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v10}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    iget-object v10, v1, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    invoke-interface {v2}, La/B;->a()V

    invoke-virtual {v1, v0, v2, v3}, La/D;->l(Ljava/util/ArrayList;La/B;Z)V

    goto :goto_d

    :cond_12
    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v14, v14, 0x1

    check-cast v15, Ljava/lang/String;

    iget-object v7, v1, La/D;->x:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v7, v15}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_13

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v7, v11, :cond_13

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_b .. :try_end_b} :catch_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    :cond_13
    const/4 v7, 0x0

    goto :goto_c

    :cond_14
    :goto_d
    const/4 v0, 0x0

    :goto_e
    const/4 v7, 0x2

    const-string v10, "possible"

    if-ge v0, v7, :cond_1a

    :try_start_c
    invoke-virtual {v1}, La/D;->m()Z

    move-result v7

    if-eqz v7, :cond_15

    goto :goto_10

    :cond_15
    iget-object v7, v1, La/D;->d:Ljava/lang/String;

    if-eqz v7, :cond_16

    invoke-virtual {v1, v7}, La/D;->h(Ljava/lang/String;)V

    :cond_16
    invoke-virtual {v1}, La/D;->j()Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v12

    const/4 v13, 0x0

    :cond_17
    :goto_f
    if-lt v13, v12, :cond_19

    if-nez v0, :cond_18

    invoke-virtual {v1}, La/D;->m()Z

    move-result v7

    if-nez v7, :cond_18

    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V

    :cond_18
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_19
    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    check-cast v14, La/A;

    iget-object v15, v14, La/A;->c:Ljava/lang/String;

    invoke-virtual {v15, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_17

    iget-object v14, v14, La/A;->a:Ljava/lang/String;

    invoke-virtual {v1, v14}, La/D;->h(Ljava/lang/String;)V

    goto :goto_f

    :cond_1a
    :goto_10
    invoke-virtual {v1}, La/D;->m()Z

    move-result v0

    const-wide/16 v7, 0x96

    if-nez v0, :cond_20

    const-string v0, "identity"

    iput-object v0, v1, La/D;->s:Ljava/lang/String;

    iget-object v0, v1, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    iget-object v0, v1, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    invoke-interface {v2}, La/B;->a()V

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    invoke-virtual {v1}, La/D;->j()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v12, 0x0

    const/4 v13, 0x0

    :cond_1b
    :goto_11
    if-lt v13, v9, :cond_1e

    iget-object v0, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    :cond_1c
    iget-object v0, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v7, v8, v9}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_12

    :cond_1d
    invoke-virtual {v1}, La/D;->m()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-virtual {v1}, La/D;->c()V

    iget-object v0, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    goto :goto_12

    :cond_1e
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    check-cast v14, La/A;

    iget-object v15, v14, La/A;->c:Ljava/lang/String;

    invoke-virtual {v15, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1b

    add-int/lit8 v15, v12, 0x1

    if-ge v12, v11, :cond_1f

    invoke-virtual {v1}, La/D;->m()Z

    move-result v12

    if-nez v12, :cond_1f

    iget-object v12, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    new-instance v11, La/x;

    invoke-direct {v11, v1, v2, v14}, La/x;-><init>(La/D;La/B;La/A;)V

    invoke-interface {v12, v11}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    :cond_1f
    move v12, v15

    const/16 v11, 0xc

    goto :goto_11

    :cond_20
    :goto_12
    iget-object v0, v1, La/D;->u:La/K;

    iget-object v0, v0, La/K;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_26

    invoke-virtual {v1}, La/D;->m()Z

    move-result v0

    if-nez v0, :cond_26

    const-string v0, "names"

    iput-object v0, v1, La/D;->s:Ljava/lang/String;

    iget-object v0, v1, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    iget-object v0, v1, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    invoke-interface {v2}, La/B;->a()V

    iget-object v0, v1, La/D;->u:La/K;

    new-instance v9, La/y;

    invoke-direct {v9, v2}, La/y;-><init>(La/B;)V

    iput-object v9, v0, La/K;->e:Ljava/util/function/Consumer;

    invoke-virtual {v1}, La/D;->j()Ljava/util/ArrayList;

    move-result-object v0

    const/16 v9, 0x8

    invoke-static {v9}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v9

    iput-object v9, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x0

    :goto_13
    if-lt v10, v9, :cond_21

    goto :goto_14

    :cond_21
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, La/A;

    invoke-virtual {v1}, La/D;->m()Z

    move-result v12
    :try_end_c
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_c} :catch_b
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    if-eqz v12, :cond_22

    goto :goto_14

    :cond_22
    :try_start_d
    iget-object v12, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    new-instance v13, La/x;

    invoke-direct {v13, v1, v11, v2}, La/x;-><init>(La/D;La/A;La/B;)V

    invoke-interface {v12, v13}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_d
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_d .. :try_end_d} :catch_9
    .catch Ljava/lang/InterruptedException; {:try_start_d .. :try_end_d} :catch_b
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    goto :goto_13

    :catch_9
    move-exception v0

    :try_start_e
    iget-object v2, v1, La/D;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_25

    :goto_14
    iget-object v0, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    :cond_23
    iget-object v0, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v7, v8, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_15

    :cond_24
    invoke-virtual {v1}, La/D;->m()Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, v1, La/D;->u:La/K;

    invoke-virtual {v0}, La/K;->b()V

    iget-object v0, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    goto :goto_15

    :cond_25
    throw v0

    :cond_26
    :goto_15
    iget-wide v7, v1, La/D;->q:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget v2, v1, La/D;->j:I

    int-to-long v11, v2

    invoke-virtual {v0, v11, v12}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v11

    add-long/2addr v9, v11

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    :goto_16
    invoke-virtual {v1}, La/D;->m()Z

    move-result v0

    if-nez v0, :cond_28

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    cmp-long v0, v9, v7

    if-ltz v0, :cond_27

    goto :goto_17

    :cond_27
    const-wide/16 v9, 0x32

    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_16

    :cond_28
    :goto_17
    iget-boolean v0, v1, La/D;->r:Z

    iget-object v2, v1, La/D;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_2a

    iget-object v2, v1, La/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    iget-object v7, v1, La/D;->b:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-lt v2, v7, :cond_29

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    iget-wide v9, v1, La/D;->q:J

    cmp-long v2, v7, v9

    if-ltz v2, :cond_2a

    :cond_29
    move v7, v3

    goto :goto_18

    :cond_2a
    const/4 v7, 0x0

    :goto_18
    or-int/2addr v0, v7

    iput-boolean v0, v1, La/D;->r:Z
    :try_end_e
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_e} :catch_b
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    iget-object v0, v1, La/D;->u:La/K;

    invoke-virtual {v0}, La/K;->b()V

    invoke-virtual {v1}, La/D;->c()V

    iget-object v0, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_2b

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :try_start_f
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v5, v6, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_f
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_f} :catch_a

    goto :goto_19

    :catch_a
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_2b
    :goto_19
    if-eqz v4, :cond_2f

    goto/16 :goto_6

    :catch_b
    :goto_1a
    :try_start_10
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    iget-object v0, v1, La/D;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    iget-object v0, v1, La/D;->u:La/K;

    invoke-virtual {v0}, La/K;->b()V

    invoke-virtual {v1}, La/D;->c()V

    iget-object v0, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_2c

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :try_start_11
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v5, v6, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_11} :catch_c

    goto :goto_1b

    :catch_c
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_2c
    :goto_1b
    if-eqz v4, :cond_2f

    goto/16 :goto_6

    :goto_1c
    iget-object v2, v1, La/D;->u:La/K;

    invoke-virtual {v2}, La/K;->b()V

    invoke-virtual {v1}, La/D;->c()V

    iget-object v2, v1, La/D;->p:Ljava/util/concurrent/ExecutorService;

    if-eqz v2, :cond_2d

    invoke-interface {v2}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :try_start_12
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v2, v5, v6, v3}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_12
    .catch Ljava/lang/InterruptedException; {:try_start_12 .. :try_end_12} :catch_d

    goto :goto_1d

    :catch_d
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    :cond_2d
    :goto_1d
    if-eqz v4, :cond_2e

    :try_start_13
    invoke-virtual {v4, v5, v6}, Ljava/lang/Thread;->join(J)V
    :try_end_13
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_13} :catch_e

    goto :goto_1e

    :catch_e
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    :cond_2e
    :goto_1e
    throw v0

    :cond_2f
    :goto_1f
    return-void
.end method

.method public final l(Ljava/util/ArrayList;La/B;Z)V
    .locals 6

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/16 v2, 0x18

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, La/D;->p:Ljava/util/concurrent/ExecutorService;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p0}, La/D;->m()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    :try_start_0
    new-instance v5, La/r;

    invoke-direct {v5, p0, v4, p2, p3}, La/r;-><init>(La/D;Ljava/lang/String;La/B;Z)V

    invoke-interface {v0, v5}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p2, p0, La/D;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-eqz p2, :cond_4

    :goto_1
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    :cond_2
    const-wide/16 p1, 0x96

    sget-object p3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, p1, p2, p3}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, La/D;->m()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, La/D;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    xor-int/2addr p1, v1

    iput-boolean p1, p0, La/D;->r:Z

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :goto_2
    return-void

    :cond_4
    throw p1
.end method

.method public final m()Z
    .locals 4

    iget-object v0, p0, La/D;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_1

    iget-wide v0, p0, La/D;->q:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p0, La/D;->q:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method
