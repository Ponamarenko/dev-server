.class public final La/e0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final P:[Ljava/lang/String;

.field public static final Q:[I


# instance fields
.field public final A:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final B:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final C:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final D:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final E:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

.field public final F:La/m0;

.field public G:Z

.field public H:Z

.field public final I:Ljava/util/concurrent/ConcurrentHashMap;

.field public final J:Ljava/util/concurrent/ConcurrentHashMap;

.field public final K:Ljava/util/concurrent/atomic/AtomicLong;

.field public final L:Ljava/util/concurrent/atomic/AtomicInteger;

.field public M:J

.field public N:La/x;

.field public final O:Ljava/util/concurrent/ConcurrentHashMap;

.field public final a:La/d0;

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

.field public final u:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final v:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final w:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final x:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final y:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final z:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "WIFIKIT-214028-READ"

    const-string v1, "HF-A11ASSISTHREAD"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, La/e0;->P:[Ljava/lang/String;

    const/16 v0, 0x22c3

    const/16 v1, 0x1f6

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, La/e0;->Q:[I

    return-void
.end method

.method public constructor <init>(La/f0;ILjava/util/List;La/d0;)V
    .locals 10

    .line 1
    invoke-virtual {p1}, La/f0;->e()Ljava/util/ArrayList;

    move-result-object v1

    new-instance v8, La/m0;

    invoke-direct {v8, p3, p4}, La/m0;-><init>(Ljava/util/List;La/d0;)V

    const/16 v6, 0xfa

    const/16 v7, 0x4b0

    iget-object v2, p1, La/f0;->c:Ljava/lang/String;

    const/16 v4, 0x50

    const/16 v5, 0x1bb

    move-object v0, p0

    move v3, p2

    move-object v9, p4

    invoke-direct/range {v0 .. v9}, La/e0;-><init>(Ljava/util/ArrayList;Ljava/lang/String;IIIIILa/m0;La/d0;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Ljava/lang/String;IIIIILa/m0;La/d0;)V
    .locals 3

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, La/e0;->k:Ljava/util/concurrent/ConcurrentHashMap;

    .line 4
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, La/e0;->l:Ljava/util/Set;

    .line 5
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, La/e0;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, La/e0;->r:Z

    const-string v0, "addresses"

    iput-object v0, p0, La/e0;->s:Ljava/lang/String;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/e0;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 7
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/e0;->u:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/e0;->v:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 8
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/e0;->w:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/e0;->x:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/e0;->y:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 9
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/e0;->z:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/e0;->A:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/e0;->B:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 10
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/e0;->C:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/e0;->D:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 11
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    iput-object v0, p0, La/e0;->E:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 12
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, La/e0;->I:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, La/e0;->J:Ljava/util/concurrent/ConcurrentHashMap;

    .line 13
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, -0x1

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, La/e0;->K:Ljava/util/concurrent/atomic/AtomicLong;

    .line 14
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, La/e0;->L:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 15
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, La/e0;->O:Ljava/util/concurrent/ConcurrentHashMap;

    .line 16
    iput-object p9, p0, La/e0;->a:La/d0;

    iput-object p8, p0, La/e0;->F:La/m0;

    new-instance p8, Ljava/util/ArrayList;

    invoke-direct {p8, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p8, p0, La/e0;->b:Ljava/util/ArrayList;

    new-instance p8, Ljava/util/HashSet;

    invoke-direct {p8, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p8, p0, La/e0;->c:Ljava/util/HashSet;

    iput-object p2, p0, La/e0;->d:Ljava/lang/String;

    iput p3, p0, La/e0;->e:I

    const p1, 0xbf03

    iput p1, p0, La/e0;->f:I

    iput p4, p0, La/e0;->g:I

    iput p5, p0, La/e0;->h:I

    iput p6, p0, La/e0;->i:I

    iput p7, p0, La/e0;->j:I

    return-void
.end method

.method public static j(Ljava/lang/String;)I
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

.method public static m(Ljava/lang/String;)I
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

    iget-object v0, p0, La/e0;->c:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, La/e0;->s()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static {p1, p2}, La/L;->t(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    if-nez v0, :cond_3

    iget-boolean v3, p0, La/e0;->G:Z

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
    iget-boolean p1, p0, La/e0;->G:Z

    if-eqz p1, :cond_4

    new-instance v3, La/b0;

    const-string v6, "possible"

    const-string v7, ""

    const-string v5, ""

    const-string v8, "logger-hint"

    const/16 v9, 0x22c3

    move-object v4, p2

    invoke-direct/range {v3 .. v9}, La/b0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iget-object p1, p0, La/e0;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, v4, v3}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_5

    return v2

    :cond_4
    new-instance p1, La/b0;

    aget-object p2, v0, v1

    aget-object v0, v0, v2

    const-string v1, "logger"

    invoke-direct {p1, p2, v0, v1}, La/b0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, La/e0;->g(La/b0;)Z

    move-result p1

    return p1

    :cond_5
    :goto_0
    return v1
.end method

.method public final b()V
    .locals 2

    iget-object v0, p0, La/e0;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, La/e0;->F:La/m0;

    invoke-virtual {v0}, La/m0;->b()V

    invoke-virtual {p0}, La/e0;->c()V

    iget-object v0, p0, La/e0;->p:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_0
    return-void
.end method

.method public final c()V
    .locals 2

    iget-object v0, p0, La/e0;->o:Ljava/net/DatagramSocket;

    const/4 v1, 0x0

    iput-object v1, p0, La/e0;->o:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    :cond_0
    iget-object v0, p0, La/e0;->l:Ljava/util/Set;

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

.method public final d(La/c0;)V
    .locals 12

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_6

    iget-object v2, p0, La/e0;->o:Ljava/net/DatagramSocket;

    if-eqz v2, :cond_6

    invoke-virtual {p0}, La/e0;->s()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    :cond_0
    iget-object v2, p0, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v0

    :cond_1
    :goto_1
    if-lt v4, v3, :cond_3

    const-wide/16 v2, 0x226

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    iget-object v2, p0, La/e0;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v2

    iget-object v3, p0, La/e0;->b:Ljava/util/ArrayList;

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

    invoke-virtual {p0}, La/e0;->s()Z

    move-result v6

    if-eqz v6, :cond_4

    move-object v6, p0

    goto/16 :goto_8

    :cond_4
    iget-object v6, p0, La/e0;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v6, v5}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    invoke-virtual {p0, v5}, La/e0;->l(Ljava/lang/String;)V

    const-wide/16 v5, 0x3

    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    :cond_5
    if-nez v1, :cond_1

    iget-object v5, p0, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iget-object v5, p0, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-interface {p1, v5}, La/c0;->a(I)V

    goto :goto_1

    :cond_6
    :goto_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v0

    :goto_3
    if-lt v4, v3, :cond_10

    iget-object v2, p0, La/e0;->C:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "identity"

    iput-object v2, p0, La/e0;->s:Ljava/lang/String;

    iget-object v2, p0, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    iget-object v2, p0, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-interface {p1, v2}, La/c0;->a(I)V

    invoke-virtual {p0, v1, p1, v0}, La/e0;->r(Ljava/util/ArrayList;La/c0;Z)V

    :cond_7
    iget-object v2, p0, La/e0;->o:Ljava/net/DatagramSocket;

    if-nez v2, :cond_9

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    iget-object v2, p0, La/e0;->N:La/x;

    iget-object v2, v2, La/x;->e:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashSet;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_4

    :cond_8
    new-instance p1, Ljava/io/IOException;

    const-string v0, "VPN"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_9
    :goto_4
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x4

    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v4

    add-long v9, v4, v2

    iget-object v2, p0, La/e0;->N:La/x;

    iget-object v2, v2, La/x;->e:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashSet;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_b

    :cond_a
    :goto_6
    move-object v6, p0

    goto :goto_7

    :cond_b
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Ljava/lang/String;

    invoke-virtual {p0}, La/e0;->s()Z

    move-result v3

    if-nez v3, :cond_a

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    cmp-long v3, v3, v9

    if-ltz v3, :cond_c

    goto :goto_6

    :cond_c
    iget-object v3, p0, La/e0;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v7}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    goto :goto_5

    :cond_d
    const/16 v11, 0x4e2

    move-object v6, p0

    move-object v8, p1

    invoke-virtual/range {v6 .. v11}, La/e0;->n(Ljava/lang/String;La/c0;JI)V

    goto :goto_5

    :cond_e
    move-object v6, p0

    goto :goto_5

    :goto_7
    iget-boolean p1, v6, La/e0;->r:Z

    iget-object v1, v6, La/e0;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_f

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    iget-wide v3, v6, La/e0;->q:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_f

    const/4 v0, 0x1

    :cond_f
    or-int/2addr p1, v0

    iput-boolean p1, v6, La/e0;->r:Z

    return-void

    :cond_10
    move-object v6, p0

    move-object v8, p1

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    add-int/lit8 v4, v4, 0x1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0}, La/e0;->s()Z

    move-result v5

    if-eqz v5, :cond_11

    :goto_8
    return-void

    :cond_11
    iget-object v5, v6, La/e0;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12

    iget-object v5, v6, La/e0;->a:La/d0;

    invoke-interface {v5, p1}, La/d0;->e(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_12

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_12
    move-object p1, v8

    goto/16 :goto_3
.end method

.method public final e(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " first="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, La/e0;->I:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v2, "NA"

    invoke-virtual {v1, p1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " second="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, La/e0;->J:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final f(Ljava/lang/String;Ljava/net/Socket;Ljava/lang/Exception;)I
    .locals 3

    invoke-static {p3}, La/k0;->d(Ljava/lang/Exception;)I

    move-result p3

    if-nez p2, :cond_0

    iget-object v0, p0, La/e0;->z:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_0
    const/16 v0, 0xf

    if-ne p3, v0, :cond_1

    iget-object v1, p0, La/e0;->A:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_1
    const/4 v1, 0x2

    if-ne p3, v1, :cond_2

    iget-object v2, p0, La/e0;->B:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_2
    const/4 v2, 0x0

    if-eqz p2, :cond_6

    if-eq p3, v1, :cond_6

    if-ne p3, v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    if-ne p3, p1, :cond_4

    iget-object p1, p0, La/e0;->w:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    const/4 p1, -0x1

    return p1

    :cond_4
    const/4 p2, 0x3

    if-ne p3, p2, :cond_5

    iget-object p2, p0, La/e0;->L:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    return p1

    :cond_5
    return v2

    :cond_6
    :goto_0
    iget-object p2, p0, La/e0;->x:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iget-object p2, p0, La/e0;->E:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {p2, p1}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    return v2
.end method

.method public final g(La/b0;)Z
    .locals 4

    iget-object v0, p0, La/e0;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, La/e0;->c:Ljava/util/HashSet;

    iget-object v1, p1, La/b0;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iget-object v2, p0, La/e0;->k:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v3, La/U;

    invoke-direct {v3, v0, p1}, La/U;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;La/b0;)V

    invoke-virtual {v2, v1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->compute(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public final h()I
    .locals 2

    iget-object v0, p0, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget-object v1, p0, La/e0;->E:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->size()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public final i(Ljava/lang/String;Ljava/net/Socket;JZ)Ljava/lang/String;
    .locals 6

    if-eqz p5, :cond_0

    iget-object p5, p0, La/e0;->J:Ljava/util/concurrent/ConcurrentHashMap;

    goto :goto_0

    :cond_0
    iget-object p5, p0, La/e0;->I:Ljava/util/concurrent/ConcurrentHashMap;

    :goto_0
    iget-object v0, p0, La/e0;->K:Ljava/util/concurrent/atomic/AtomicLong;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    iget-wide v4, p0, La/e0;->M:J

    sub-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v1

    const-wide/16 v3, -0x1

    invoke-virtual {v0, v3, v4, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    :try_start_0
    new-instance v0, La/a0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, La/a0;-><init>(Ljava/lang/Object;I)V

    invoke-static {p2, p3, p4, v0}, La/L;->A(Ljava/net/Socket;JLjava/util/function/BooleanSupplier;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_1

    const-string p3, "NO_SN"

    goto :goto_1

    :catch_0
    move-exception p2

    goto :goto_2

    :catch_1
    move-exception p2

    goto :goto_2

    :cond_1
    const-string p3, "OK"

    :goto_1
    invoke-interface {p5, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :goto_2
    invoke-static {p2}, La/k0;->d(Ljava/lang/Exception;)I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_2

    const-string p2, "SILENT"

    goto :goto_3

    :cond_2
    invoke-static {p2}, La/g0;->b(I)Ljava/lang/String;

    move-result-object p2

    :goto_3
    invoke-interface {p5, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, ""

    return-object p1
.end method

.method public final k(Ljava/lang/String;II)I
    .locals 11

    invoke-virtual {p0}, La/e0;->s()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :try_start_0
    iget-object v5, p0, La/e0;->a:La/d0;

    invoke-interface {v5, p1}, La/d0;->l(Ljava/lang/String;)Ljava/net/Socket;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v5, p0, La/e0;->l:Ljava/util/Set;

    invoke-interface {v5, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, La/e0;->s()Z

    move-result v5
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_6
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_5
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v5, :cond_2

    if-eqz v3, :cond_1

    iget-object v0, p0, La/e0;->l:Ljava/util/Set;

    invoke-interface {v0, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_2
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return v4

    :cond_2
    :try_start_3
    iget-object v4, p0, La/e0;->u:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    new-instance v4, Ljava/net/InetSocketAddress;

    invoke-direct {v4, p1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v3, v4, p3}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    iget-object v4, p0, La/e0;->v:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iget-object v4, p0, La/e0;->E:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_6
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_5
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v4, p1}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_8
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_7
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :try_start_5
    iget-boolean v4, p0, La/e0;->H:Z

    if-eqz v4, :cond_3

    iget v4, p0, La/e0;->e:I

    if-ne p2, v4, :cond_3

    invoke-virtual {p0}, La/e0;->s()Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, p0, La/e0;->k:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_6
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_5} :catch_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    invoke-virtual {v4, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_8
    .catch Ljava/lang/SecurityException; {:try_start_6 .. :try_end_6} :catch_7
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :try_start_7
    check-cast v4, La/b0;
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_6
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_7} :catch_5
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-eqz v4, :cond_4

    :try_start_8
    invoke-virtual {v4}, La/b0;->a()Z

    move-result v4
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    if-nez v4, :cond_3

    goto :goto_1

    :cond_3
    move-object v7, v3

    goto/16 :goto_6

    :catchall_0
    move-exception v0

    goto/16 :goto_8

    :catch_1
    move-exception v0

    goto/16 :goto_7

    :catch_2
    move-exception v0

    goto/16 :goto_7

    :cond_4
    :goto_1
    :try_start_9
    iget-wide v4, p0, La/e0;->q:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v9, 0x5dc

    invoke-virtual {v8, v9, v10}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v8

    add-long/2addr v6, v8

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, La/e0;->i(Ljava/lang/String;Ljava/net/Socket;JZ)Ljava/lang/String;

    move-result-object v4
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_6
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_9} :catch_5
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    move-object v7, v3

    :try_start_a
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p0}, La/e0;->s()Z

    move-result v1

    if-nez v1, :cond_5

    new-instance v0, La/b0;

    const-string v3, "logger"

    move-object v2, v4

    const-string v4, ""

    const-string v5, "tcp"

    move-object v1, p1

    move v6, p2

    invoke-direct/range {v0 .. v6}, La/b0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, La/e0;->g(La/b0;)Z
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_4
    .catch Ljava/lang/SecurityException; {:try_start_a .. :try_end_a} :catch_3
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    :goto_2
    move-object v3, v7

    goto :goto_8

    :catch_3
    move-exception v0

    :goto_3
    move-object v3, v7

    goto :goto_7

    :catch_4
    move-exception v0

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object v7, v3

    goto :goto_8

    :catch_5
    move-exception v0

    :goto_4
    move-object v7, v3

    goto :goto_7

    :catch_6
    move-exception v0

    goto :goto_4

    :catchall_3
    move-exception v0

    move-object v7, v3

    goto :goto_2

    :catch_7
    move-exception v0

    :goto_5
    move-object v7, v3

    goto :goto_3

    :catch_8
    move-exception v0

    goto :goto_5

    :cond_5
    :goto_6
    iget-object v0, p0, La/e0;->l:Ljava/util/Set;

    invoke-interface {v0, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_b
    invoke-virtual {v7}, Ljava/net/Socket;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_9

    :catch_9
    const/4 v0, 0x2

    return v0

    :goto_7
    :try_start_c
    invoke-virtual {p0, p1, v3, v0}, La/e0;->f(Ljava/lang/String;Ljava/net/Socket;Ljava/lang/Exception;)I

    move-result v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    if-eqz v3, :cond_6

    iget-object v1, p0, La/e0;->l:Ljava/util/Set;

    invoke-interface {v1, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_d
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_a

    :catch_a
    :cond_6
    return v0

    :goto_8
    if-eqz v3, :cond_7

    iget-object v1, p0, La/e0;->l:Ljava/util/Set;

    invoke-interface {v1, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_e
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_b

    :catch_b
    :cond_7
    throw v0
.end method

.method public final l(Ljava/lang/String;)V
    .locals 8

    iget-object v0, p0, La/e0;->o:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, La/e0;->s()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    sget-object v1, La/e0;->P:[Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x2

    if-lt v2, v3, :cond_1

    goto :goto_2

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

    iget v7, p0, La/e0;->f:I

    invoke-direct {v4, v3, v5, v6, v7}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v0, v4}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    iget-object v3, p0, La/e0;->y:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-void
.end method

.method public final n(Ljava/lang/String;La/c0;JI)V
    .locals 9

    invoke-virtual {p0}, La/e0;->s()Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, La/e0;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    :cond_0
    iget-object v0, p0, La/e0;->o:Ljava/net/DatagramSocket;

    if-nez v0, :cond_1

    iget-object v0, p0, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iget-object v0, p0, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-interface {p2, v0}, La/c0;->a(I)V

    :cond_1
    const/4 v3, 0x0

    :try_start_0
    iget-object v0, p0, La/e0;->a:La/d0;

    invoke-interface {v0, p1}, La/d0;->l(Ljava/lang/String;)Ljava/net/Socket;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-object v0, p0, La/e0;->l:Ljava/util/Set;

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, La/e0;->s()Z

    move-result v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_2

    if-eqz v3, :cond_7

    iget-object v0, p0, La/e0;->l:Ljava/util/Set;

    invoke-interface {v0, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_2
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_7

    return-void

    :cond_2
    :try_start_3
    iget-object v0, p0, La/e0;->u:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    new-instance v0, Ljava/net/InetSocketAddress;

    iget v4, p0, La/e0;->e:I

    invoke-direct {v0, p1, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v4, 0x28a

    invoke-virtual {v3, v0, v4}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    iget-object v0, p0, La/e0;->v:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    int-to-long v7, p5

    invoke-virtual {v0, v7, v8}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v7

    add-long/2addr v4, v7

    invoke-static {p3, p4, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, La/e0;->i(Ljava/lang/String;Ljava/net/Socket;JZ)Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v7, v3

    :try_start_4
    invoke-virtual {p0}, La/e0;->s()Z

    move-result v1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v1, :cond_4

    :cond_3
    :goto_0
    iget-object v0, p0, La/e0;->l:Ljava/util/Set;

    invoke-interface {v0, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_5
    invoke-virtual {v7}, Ljava/net/Socket;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_7

    return-void

    :cond_4
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v0, p0, La/e0;->D:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v3, v7

    goto :goto_4

    :catch_0
    move-exception v0

    :goto_1
    move-object v3, v7

    goto :goto_3

    :catch_1
    move-exception v0

    goto :goto_1

    :cond_5
    move-object v2, v0

    new-instance v0, La/b0;

    const-string v3, "logger"

    const-string v4, ""

    const-string v5, "tcp"

    const/4 v6, 0x0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, La/b0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, La/e0;->g(La/b0;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget-object v1, p0, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-interface {p2, v0, v1}, La/c0;->b(II)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v7, v3

    goto :goto_4

    :catch_2
    move-exception v0

    :goto_2
    move-object v7, v3

    goto :goto_3

    :catch_3
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    goto :goto_4

    :catch_4
    move-exception v0

    goto :goto_3

    :catch_5
    move-exception v0

    :goto_3
    :try_start_7
    invoke-virtual {p0, p1, v3, v0}, La/e0;->f(Ljava/lang/String;Ljava/net/Socket;Ljava/lang/Exception;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-eqz v3, :cond_7

    iget-object v0, p0, La/e0;->l:Ljava/util/Set;

    invoke-interface {v0, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_8
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_7

    goto :goto_5

    :goto_4
    if-eqz v3, :cond_6

    iget-object v1, p0, La/e0;->l:Ljava/util/Set;

    invoke-interface {v1, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_9
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_6

    :catch_6
    :cond_6
    throw v0

    :catch_7
    :cond_7
    :goto_5
    return-void
.end method

.method public final o()Ljava/util/ArrayList;
    .locals 7

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, La/e0;->k:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-boolean v1, p0, La/e0;->G:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_0
    :goto_0
    if-lt v3, v2, :cond_1

    new-instance v2, La/S;

    invoke-direct {v2, v1}, La/S;-><init>(Ljava/util/HashSet;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, La/b0;

    iget-object v5, v4, La/b0;->e:Ljava/lang/String;

    const-string v6, "port"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v4, v4, La/b0;->a:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    :goto_1
    new-instance v1, La/V;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, La/V;-><init>(I)V

    invoke-static {v1}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, La/W;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, La/V;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, La/V;-><init>(I)V

    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public final p()Z
    .locals 2

    iget-object v0, p0, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v1, p0, La/e0;->E:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x4

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    if-lt v1, v0, :cond_0

    iget-object v0, p0, La/e0;->v:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, La/e0;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final q(La/c0;)V
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v1, La/e0;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, v1, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_22

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    iput-wide v3, v1, La/e0;->M:J

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x2d

    invoke-virtual {v0, v5, v6}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v5

    add-long/2addr v5, v3

    iput-wide v5, v1, La/e0;->q:J

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-wide/16 v5, 0x1f4

    const/4 v7, 0x0

    :try_start_0
    iget-object v0, v1, La/e0;->a:La/d0;

    invoke-interface {v0}, La/d0;->m()Ljava/net/DatagramSocket;

    move-result-object v0

    iput-object v0, v1, La/e0;->o:Ljava/net/DatagramSocket;

    invoke-virtual {v0, v3}, Ljava/net/DatagramSocket;->setReuseAddress(Z)V

    new-instance v8, Ljava/net/InetSocketAddress;

    const-string v9, "0.0.0.0"

    invoke-direct {v8, v9, v7}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v8}, Ljava/net/DatagramSocket;->bind(Ljava/net/SocketAddress;)V

    iget-object v8, v1, La/e0;->N:La/x;

    if-nez v8, :cond_1

    invoke-virtual {v0, v3}, Ljava/net/DatagramSocket;->setBroadcast(Z)V

    goto :goto_1

    :catchall_0
    move-exception v0

    goto/16 :goto_1f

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

    new-instance v9, La/s;

    const/4 v10, 0x3

    invoke-direct {v9, v1, v0, v2, v10}, La/s;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const-string v0, "tehnika-lan-udp"

    invoke-direct {v8, v9, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_c
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    iget-object v0, v1, La/e0;->d:Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-virtual {v1, v0}, La/e0;->l(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v4, v8

    goto/16 :goto_1f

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

    goto/16 :goto_1d

    :goto_3
    :try_start_2
    iget-object v9, v1, La/e0;->y:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iget-object v9, v1, La/e0;->o:Ljava/net/DatagramSocket;

    iput-object v4, v1, La/e0;->o:Ljava/net/DatagramSocket;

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
    invoke-virtual {v1}, La/e0;->s()Z

    move-result v0
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_c
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v0, :cond_5

    iget-object v0, v1, La/e0;->F:La/m0;

    invoke-virtual {v0}, La/m0;->b()V

    invoke-virtual {v1}, La/e0;->c()V

    iget-object v0, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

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
    if-eqz v4, :cond_31

    :goto_6
    :try_start_5
    invoke-virtual {v4, v5, v6}, Ljava/lang/Thread;->join(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_6

    goto/16 :goto_22

    :catch_6
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto/16 :goto_22

    :cond_5
    :try_start_6
    iget-object v0, v1, La/e0;->N:La/x;

    if-eqz v0, :cond_7

    invoke-virtual/range {p0 .. p1}, La/e0;->d(La/c0;)V
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_c
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    iget-object v0, v1, La/e0;->F:La/m0;

    invoke-virtual {v0}, La/m0;->b()V

    invoke-virtual {v1}, La/e0;->c()V

    iget-object v0, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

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
    if-eqz v4, :cond_31

    goto :goto_6

    :cond_7
    :try_start_8
    iget-object v0, v1, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, v0, v2, v7}, La/e0;->r(Ljava/util/ArrayList;La/c0;Z)V

    iget-boolean v0, v1, La/e0;->G:Z
    :try_end_8
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_8} :catch_c
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    const-wide/16 v8, 0xfa

    const-string v10, "retry"

    if-eqz v0, :cond_11

    :try_start_9
    invoke-virtual {v1}, La/e0;->s()Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, v1, La/e0;->O:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    iput-object v10, v1, La/e0;->s:Ljava/lang/String;

    iget-object v0, v1, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    iget-object v0, v1, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-interface {v2, v0}, La/c0;->a(I)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v10, v1, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v11

    move v12, v7

    :cond_8
    :goto_8
    if-lt v12, v11, :cond_a

    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v1}, La/e0;->o()Ljava/util/ArrayList;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v12

    move v13, v7

    :goto_9
    if-lt v13, v12, :cond_9

    new-instance v11, La/X;

    invoke-direct {v11, v10}, La/X;-><init>(Ljava/util/HashSet;)V

    invoke-static {v11}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    invoke-virtual {v1, v0, v2, v3}, La/e0;->r(Ljava/util/ArrayList;La/c0;Z)V

    goto :goto_a

    :cond_9
    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    check-cast v14, La/b0;

    iget-object v14, v14, La/b0;->a:Ljava/lang/String;

    invoke-virtual {v10, v14}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_a
    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    check-cast v13, Ljava/lang/String;

    iget-object v14, v1, La/e0;->O:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v14, v13}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_8

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_b
    :goto_a
    iget-object v0, v1, La/e0;->d:Ljava/lang/String;

    if-eqz v0, :cond_c

    invoke-virtual {v1, v0}, La/e0;->l(Ljava/lang/String;)V

    :cond_c
    iget-object v0, v1, La/e0;->o:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_d

    invoke-virtual {v1}, La/e0;->s()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V

    :cond_d
    iget-boolean v0, v1, La/e0;->r:Z

    iget-object v2, v1, La/e0;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_f

    iget-object v2, v1, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    iget-object v8, v1, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-lt v2, v8, :cond_e

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    iget-wide v10, v1, La/e0;->q:J

    cmp-long v2, v8, v10

    if-ltz v2, :cond_f

    :cond_e
    move v7, v3

    :cond_f
    or-int/2addr v0, v7

    iput-boolean v0, v1, La/e0;->r:Z
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_9} :catch_c
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    iget-object v0, v1, La/e0;->F:La/m0;

    invoke-virtual {v0}, La/m0;->b()V

    invoke-virtual {v1}, La/e0;->c()V

    iget-object v0, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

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
    if-eqz v4, :cond_31

    goto/16 :goto_6

    :cond_11
    :try_start_b
    invoke-virtual {v1}, La/e0;->s()Z

    move-result v0

    const/4 v11, 0x2

    if-nez v0, :cond_12

    iget-object v0, v1, La/e0;->O:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    filled-new-array {v11, v3}, [I

    move-result-object v12

    move v13, v7

    :goto_c
    if-lt v13, v11, :cond_13

    iput-object v10, v1, La/e0;->s:Ljava/lang/String;

    iget-object v10, v1, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v10}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    iget-object v10, v1, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    invoke-interface {v2, v10}, La/c0;->a(I)V

    invoke-virtual {v1, v0, v2, v3}, La/e0;->r(Ljava/util/ArrayList;La/c0;Z)V

    :cond_12
    move/from16 v16, v7

    move-wide/from16 v17, v8

    goto :goto_e

    :cond_13
    aget v14, v12, v13

    iget-object v15, v1, La/e0;->b:Ljava/util/ArrayList;

    move/from16 v16, v7

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v7

    move-wide/from16 v17, v8

    move/from16 v8, v16

    :goto_d
    if-lt v8, v7, :cond_14

    add-int/lit8 v13, v13, 0x1

    move/from16 v7, v16

    move-wide/from16 v8, v17

    goto :goto_c

    :cond_14
    invoke-virtual {v15, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Ljava/lang/String;

    iget-object v5, v1, La/e0;->O:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v9, v6}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, v14, :cond_15

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/16 v6, 0x100

    if-ge v5, v6, :cond_15

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_b .. :try_end_b} :catch_c
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    :cond_15
    const-wide/16 v5, 0x1f4

    goto :goto_d

    :goto_e
    move/from16 v0, v16

    :goto_f
    const-string v5, "possible"

    if-ge v0, v11, :cond_1b

    :try_start_c
    invoke-virtual {v1}, La/e0;->s()Z

    move-result v6

    if-eqz v6, :cond_16

    goto :goto_11

    :cond_16
    iget-object v6, v1, La/e0;->d:Ljava/lang/String;

    if-eqz v6, :cond_17

    invoke-virtual {v1, v6}, La/e0;->l(Ljava/lang/String;)V

    :cond_17
    invoke-virtual {v1}, La/e0;->o()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    move/from16 v8, v16

    :cond_18
    :goto_10
    if-lt v8, v7, :cond_1a

    if-nez v0, :cond_19

    invoke-virtual {v1}, La/e0;->s()Z

    move-result v5

    if-nez v5, :cond_19

    invoke-static/range {v17 .. v18}, Ljava/lang/Thread;->sleep(J)V

    :cond_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    :cond_1a
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, La/b0;

    iget-object v10, v9, La/b0;->c:Ljava/lang/String;

    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_18

    iget-object v9, v9, La/b0;->a:Ljava/lang/String;

    invoke-virtual {v1, v9}, La/e0;->l(Ljava/lang/String;)V

    goto :goto_10

    :cond_1b
    :goto_11
    invoke-virtual {v1}, La/e0;->s()Z

    move-result v0

    const-wide/16 v6, 0x96

    if-nez v0, :cond_21

    const-string v0, "identity"

    iput-object v0, v1, La/e0;->s:Ljava/lang/String;

    iget-object v0, v1, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    iget-object v0, v1, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-interface {v2, v0}, La/c0;->a(I)V

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

    invoke-virtual {v1}, La/e0;->o()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    move/from16 v9, v16

    move v10, v9

    :cond_1c
    :goto_12
    if-lt v10, v8, :cond_1d

    goto :goto_13

    :cond_1d
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, La/b0;

    iget-object v12, v11, La/b0;->c:Ljava/lang/String;

    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1c

    invoke-virtual {v1}, La/e0;->s()Z

    move-result v12

    if-nez v12, :cond_1c

    add-int/lit8 v12, v9, 0x1

    const/16 v13, 0xc

    if-lt v9, v13, :cond_20

    iput-boolean v3, v1, La/e0;->r:Z

    :goto_13
    iget-object v0, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    :cond_1e
    iget-object v0, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v6, v7, v5}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_1f

    goto :goto_14

    :cond_1f
    invoke-virtual {v1}, La/e0;->s()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-virtual {v1}, La/e0;->c()V

    iget-object v0, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    goto :goto_14

    :cond_20
    iget-object v9, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

    new-instance v13, La/Y;

    const/4 v14, 0x0

    invoke-direct {v13, v1, v11, v2, v14}, La/Y;-><init>(La/e0;La/b0;La/c0;I)V

    invoke-interface {v9, v13}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move v9, v12

    goto :goto_12

    :cond_21
    :goto_14
    iget-object v0, v1, La/e0;->F:La/m0;

    iget-object v0, v0, La/m0;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_27

    invoke-virtual {v1}, La/e0;->s()Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "names"

    iput-object v0, v1, La/e0;->s:Ljava/lang/String;

    iget-object v0, v1, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    iget-object v0, v1, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-interface {v2, v0}, La/c0;->a(I)V

    iget-object v0, v1, La/e0;->F:La/m0;

    new-instance v5, La/Z;

    invoke-direct {v5, v2}, La/Z;-><init>(La/c0;)V

    iput-object v5, v0, La/m0;->e:Ljava/util/function/Consumer;

    invoke-virtual {v1}, La/e0;->o()Ljava/util/ArrayList;

    move-result-object v0

    const/16 v5, 0x8

    invoke-static {v5}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v5

    iput-object v5, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    move/from16 v8, v16

    :goto_15
    if-lt v8, v5, :cond_22

    goto :goto_16

    :cond_22
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, La/b0;

    invoke-virtual {v1}, La/e0;->s()Z

    move-result v10
    :try_end_c
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_c} :catch_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    if-eqz v10, :cond_23

    goto :goto_16

    :cond_23
    :try_start_d
    iget-object v10, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

    new-instance v11, La/Y;

    const/4 v12, 0x1

    invoke-direct {v11, v1, v9, v2, v12}, La/Y;-><init>(La/e0;La/b0;La/c0;I)V

    invoke-interface {v10, v11}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_d
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_d .. :try_end_d} :catch_9
    .catch Ljava/lang/InterruptedException; {:try_start_d .. :try_end_d} :catch_c
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    goto :goto_15

    :catch_9
    move-exception v0

    :try_start_e
    iget-object v2, v1, La/e0;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_26

    :goto_16
    iget-object v0, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    :cond_24
    iget-object v0, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v6, v7, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_17

    :cond_25
    invoke-virtual {v1}, La/e0;->s()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, v1, La/e0;->F:La/m0;

    invoke-virtual {v0}, La/m0;->b()V

    iget-object v0, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    goto :goto_17

    :cond_26
    throw v0

    :cond_27
    :goto_17
    iget-wide v5, v1, La/e0;->q:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget-boolean v2, v1, La/e0;->H:Z

    if-eqz v2, :cond_28

    const/16 v2, 0xc8

    goto :goto_18

    :cond_28
    iget v2, v1, La/e0;->j:I

    :goto_18
    int-to-long v9, v2

    invoke-virtual {v0, v9, v10}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v9

    add-long/2addr v7, v9

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    :goto_19
    invoke-virtual {v1}, La/e0;->s()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    cmp-long v0, v7, v5

    if-ltz v0, :cond_29

    goto :goto_1a

    :cond_29
    const-wide/16 v7, 0x32

    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_19

    :cond_2a
    :goto_1a
    iget-boolean v0, v1, La/e0;->r:Z

    iget-object v2, v1, La/e0;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_2c

    iget-object v2, v1, La/e0;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    iget-object v5, v1, La/e0;->b:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-lt v2, v5, :cond_2b

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    iget-wide v7, v1, La/e0;->q:J

    cmp-long v2, v5, v7

    if-ltz v2, :cond_2c

    :cond_2b
    move v7, v3

    goto :goto_1b

    :cond_2c
    move/from16 v7, v16

    :goto_1b
    or-int/2addr v0, v7

    iput-boolean v0, v1, La/e0;->r:Z
    :try_end_e
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_e} :catch_c
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    iget-object v0, v1, La/e0;->F:La/m0;

    invoke-virtual {v0}, La/m0;->b()V

    invoke-virtual {v1}, La/e0;->c()V

    iget-object v0, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_2d

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :try_start_f
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    :try_end_f
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_f} :catch_a

    const-wide/16 v5, 0x1f4

    :try_start_10
    invoke-interface {v0, v5, v6, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_10
    .catch Ljava/lang/InterruptedException; {:try_start_10 .. :try_end_10} :catch_b

    goto :goto_1c

    :catch_a
    const-wide/16 v5, 0x1f4

    :catch_b
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_1c

    :cond_2d
    const-wide/16 v5, 0x1f4

    :goto_1c
    if-eqz v4, :cond_31

    goto/16 :goto_6

    :catch_c
    :goto_1d
    :try_start_11
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    iget-object v0, v1, La/e0;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    iget-object v0, v1, La/e0;->F:La/m0;

    invoke-virtual {v0}, La/m0;->b()V

    invoke-virtual {v1}, La/e0;->c()V

    iget-object v0, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_2e

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :try_start_12
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    :try_end_12
    .catch Ljava/lang/InterruptedException; {:try_start_12 .. :try_end_12} :catch_d

    const-wide/16 v5, 0x1f4

    :try_start_13
    invoke-interface {v0, v5, v6, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_13
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_13} :catch_e

    goto :goto_1e

    :catch_d
    const-wide/16 v5, 0x1f4

    :catch_e
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_1e

    :cond_2e
    const-wide/16 v5, 0x1f4

    :goto_1e
    if-eqz v4, :cond_31

    goto/16 :goto_6

    :goto_1f
    iget-object v2, v1, La/e0;->F:La/m0;

    invoke-virtual {v2}, La/m0;->b()V

    invoke-virtual {v1}, La/e0;->c()V

    iget-object v2, v1, La/e0;->p:Ljava/util/concurrent/ExecutorService;

    if-eqz v2, :cond_2f

    invoke-interface {v2}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :try_start_14
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    :try_end_14
    .catch Ljava/lang/InterruptedException; {:try_start_14 .. :try_end_14} :catch_f

    const-wide/16 v5, 0x1f4

    :try_start_15
    invoke-interface {v2, v5, v6, v3}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_15
    .catch Ljava/lang/InterruptedException; {:try_start_15 .. :try_end_15} :catch_10

    goto :goto_20

    :catch_f
    const-wide/16 v5, 0x1f4

    :catch_10
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    goto :goto_20

    :cond_2f
    const-wide/16 v5, 0x1f4

    :goto_20
    if-eqz v4, :cond_30

    :try_start_16
    invoke-virtual {v4, v5, v6}, Ljava/lang/Thread;->join(J)V
    :try_end_16
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_16} :catch_11

    goto :goto_21

    :catch_11
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    :cond_30
    :goto_21
    throw v0

    :cond_31
    :goto_22
    return-void
.end method

.method public final r(Ljava/util/ArrayList;La/c0;Z)V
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

    iput-object v0, p0, La/e0;->p:Ljava/util/concurrent/ExecutorService;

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

    invoke-virtual {p0}, La/e0;->s()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    :try_start_0
    new-instance v5, La/T;

    invoke-direct {v5, p0, v4, p2, p3}, La/T;-><init>(La/e0;Ljava/lang/String;La/c0;Z)V

    invoke-interface {v0, v5}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p2, p0, La/e0;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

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
    invoke-virtual {p0}, La/e0;->s()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, La/e0;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    xor-int/2addr p1, v1

    iput-boolean p1, p0, La/e0;->r:Z

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :goto_2
    return-void

    :cond_4
    throw p1
.end method

.method public final s()Z
    .locals 4

    iget-object v0, p0, La/e0;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_1

    iget-wide v0, p0, La/e0;->q:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p0, La/e0;->q:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method
