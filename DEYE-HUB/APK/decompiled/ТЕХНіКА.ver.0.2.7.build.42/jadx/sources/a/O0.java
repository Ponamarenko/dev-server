package a;

import java.io.IOException;
import java.net.ConnectException;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class O0 implements AutoCloseable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public volatile long f20a;
    public long b;
    public long c;
    public final F d;
    public long e;
    public boolean f;
    public boolean g;
    public final ScheduledExecutorService h;
    public final L0 i;
    public final J0 j;
    public volatile long k;
    public volatile boolean l;
    public boolean m;
    public volatile C0000a n;
    public volatile Socket o;
    public volatile X0 p;
    public volatile I q;
    public volatile M0 r;
    public C0000a s;
    public final C0016i t;
    public ScheduledFuture u;
    public long v;
    public volatile boolean w;
    public volatile long x;
    public volatile long y;

    public O0(L0 l0, J0 j0) {
        ScheduledExecutorService scheduledExecutorServiceNewSingleThreadScheduledExecutor = Executors.newSingleThreadScheduledExecutor(new H0());
        this.f20a = TimeUnit.SECONDS.toNanos(8L);
        this.c = Long.MIN_VALUE;
        F f = new F();
        f.f8a = 1;
        f.b = 1;
        f.c = System.nanoTime();
        this.d = f;
        this.e = Long.MIN_VALUE;
        this.t = new C0016i();
        this.i = l0;
        this.j = j0;
        this.h = scheduledExecutorServiceNewSingleThreadScheduledExecutor;
    }

    public static boolean h(IOException iOException) {
        return ((iOException instanceof c1) || (iOException instanceof U0) || (iOException instanceof S0)) ? false : true;
    }

    public final void a() {
        X0 x0 = this.p;
        this.p = null;
        Socket socket = this.o;
        this.o = null;
        if (x0 != null) {
            x0.close();
        } else if (socket != null) {
            try {
                socket.close();
            } catch (IOException unused) {
            }
        }
    }

    public final boolean b(long j, C0000a c0000a) {
        return this.l && this.k == j && this.n == c0000a;
    }

    public final void c(long j, C0000a c0000a, int i, Exception exc) {
        if (b(j, c0000a)) {
            this.i.f(j, c0000a, this.d.b(i, exc));
        }
    }

    @Override // java.lang.AutoCloseable
    public final void close() {
        k();
        this.h.shutdownNow();
    }

    public final synchronized void d(long j, C0000a c0000a) {
        if (!b(j, c0000a)) {
            throw new IOException("Cancelled");
        }
        a();
    }

    /* JADX WARN: Code duplicated, block: B:50:0x00bc A[PHI: r10 r12
      0x00bc: PHI (r10v3 java.io.IOException) = (r10v2 java.io.IOException), (r10v2 java.io.IOException), (r10v2 java.io.IOException), (r10v5 java.io.IOException) binds: [B:31:0x007b, B:32:0x007d, B:37:0x008c, B:49:0x00b6] A[DONT_GENERATE, DONT_INLINE]
      0x00bc: PHI (r12v8 boolean) = (r12v6 boolean), (r12v6 boolean), (r12v16 boolean), (r12v16 boolean) binds: [B:31:0x007b, B:32:0x007d, B:37:0x008c, B:49:0x00b6] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:54:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:56:0x00c7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:57:0x00c9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:58:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:59:0x00ce  */
    /* JADX WARN: Code duplicated, block: B:60:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:63:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:64:0x00da  */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final LinkedHashMap e(long j, C0000a c0000a) throws IOException {
        O0 o0;
        long j2;
        C0000a c0000a2;
        boolean z;
        Socket socketC;
        String str;
        F f = this.d;
        boolean z2 = true;
        f.f8a = 1;
        f.a(1);
        J0 j0 = this.j;
        if (!j0.b(c0000a)) {
            return f(j, c0000a, j0.i(f));
        }
        f.f8a = 7;
        f.a(1);
        IOException iOException = null;
        try {
            j2 = j;
            c0000a2 = c0000a;
            z = false;
            socketC = j0.c(c0000a, false);
            o0 = this;
        } catch (IOException | SecurityException e) {
            o0 = this;
            j2 = j;
            c0000a2 = c0000a;
            o0.c(j2, c0000a2, 45, e);
            z = true;
            socketC = null;
        }
        if (socketC != null) {
            try {
                return f(j2, c0000a2, socketC);
            } catch (IOException e2) {
                o0 = this;
                if (!h(e2)) {
                    throw e2;
                }
                o0.c(j2, c0000a2, 45, e2);
                d(j2, c0000a2);
                iOException = e2;
            } catch (SecurityException e3) {
                o0.c(j2, c0000a2, 45, e3);
                d(j2, c0000a2);
                o0 = this;
                z = true;
            }
        }
        f.f8a = 6;
        f.a(1);
        try {
            return f(j2, c0000a2, j0.i(f));
        } catch (IOException e4) {
            if (!h(e4)) {
                throw e4;
            }
            f.d = I.g(e4);
            if (socketC != null || z) {
                z2 = z;
            } else {
                d(j2, c0000a2);
                G gB = f.b(45, e4);
                try {
                    socketC = j0.c(c0000a2, true);
                } catch (IOException | SecurityException unused) {
                    z = true;
                }
                if (socketC != null) {
                    if (b(j2, c0000a2)) {
                        o0.i.f(j2, c0000a2, gB);
                    }
                    f.f8a = 8;
                    f.a(1);
                    try {
                        return f(j2, c0000a2, socketC);
                    } catch (IOException e5) {
                        iOException = e5;
                        if (!h(iOException)) {
                            throw iOException;
                        }
                        f.d = I.g(iOException);
                        z2 = z;
                        if (e4 instanceof W0) {
                            throw e4;
                        }
                        if (iOException instanceof W0) {
                            throw iOException;
                        }
                        if (iOException != null) {
                            str = "Логер не відповів через Wi-Fi та системний маршрут. Перевір збережений IP і доступ до локальної мережі у VPN.";
                        } else if (z2) {
                            str = "Збережений IP недоступний. Не вдалося відкрити окреме з’єднання Wi-Fi.";
                        } else {
                            str = "VPN увімкнено. Збережений IP недоступний. Android не показав застосунку окрему мережу Wi-Fi.";
                        }
                        throw new N0(str, e4);
                    } catch (SecurityException e6) {
                        f.d = I.g(e6);
                        if (e4 instanceof W0) {
                            throw e4;
                        }
                        if (iOException instanceof W0) {
                            throw iOException;
                        }
                        if (iOException != null) {
                            str = "Логер не відповів через Wi-Fi та системний маршрут. Перевір збережений IP і доступ до локальної мережі у VPN.";
                        } else if (z2) {
                            str = "Збережений IP недоступний. Не вдалося відкрити окреме з’єднання Wi-Fi.";
                        } else {
                            str = "VPN увімкнено. Збережений IP недоступний. Android не показав застосунку окрему мережу Wi-Fi.";
                        }
                        throw new N0(str, e4);
                    }
                }
                z2 = z;
            }
            if (e4 instanceof W0) {
                throw e4;
            }
            if (iOException instanceof W0) {
                throw iOException;
            }
            if (iOException != null) {
                str = "Логер не відповів через Wi-Fi та системний маршрут. Перевір збережений IP і доступ до локальної мережі у VPN.";
            } else if (z2) {
                str = "Збережений IP недоступний. Не вдалося відкрити окреме з’єднання Wi-Fi.";
            } else {
                str = "VPN увімкнено. Збережений IP недоступний. Android не показав застосунку окрему мережу Wi-Fi.";
            }
            throw new N0(str, e4);
        }
    }

    public final LinkedHashMap f(long j, C0000a c0000a, Socket socket) throws IOException {
        synchronized (this) {
            if (!b(j, c0000a)) {
                socket.close();
                throw new IOException("Cancelled");
            }
            this.o = socket;
        }
        this.d.a(2);
        socket.connect(new InetSocketAddress(c0000a.f38a, c0000a.e), 5000);
        socket.setSoTimeout(5000);
        socket.setTcpNoDelay(true);
        X0 x0 = new X0(c0000a, socket, new I0(this, j, c0000a));
        synchronized (this) {
            if (!b(j, c0000a)) {
                x0.close();
                throw new IOException("Cancelled");
            }
            this.p = x0;
        }
        this.d.a(3);
        x0.e();
        this.d.a(4);
        return x0.g();
    }

    public final synchronized void g(C0000a c0000a) throws Throwable {
        ScheduledFuture scheduledFuture;
        try {
            try {
                if (c0000a != this.n || !this.l || !this.m || this.w || (scheduledFuture = this.u) == null || scheduledFuture.getDelay(TimeUnit.NANOSECONDS) <= 0) {
                    return;
                }
                this.u.cancel(false);
                i(this.k, c0000a, 0L);
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            throw th;
        }
    }

    public final synchronized void i(final long j, final C0000a c0000a, long j2) {
        final long j3 = this.v + 1;
        this.v = j3;
        this.u = this.h.schedule(new Runnable() { // from class: a.G0
            /* JADX WARN: Code duplicated, block: B:144:0x01d8 A[Catch: Exception -> 0x01aa, IOException -> 0x023b, TryCatch #4 {Exception -> 0x01aa, blocks: (B:118:0x0195, B:129:0x01a9, B:132:0x01af, B:134:0x01b3, B:136:0x01b9, B:138:0x01c1, B:140:0x01c7, B:145:0x01db, B:144:0x01d8, B:119:0x0196, B:121:0x019c, B:123:0x01a0, B:126:0x01a6), top: B:379:0x0195, inners: #2 }] */
            /* JADX WARN: Code duplicated, block: B:163:0x0214  */
            /* JADX WARN: Code duplicated, block: B:185:0x0249 A[Catch: all -> 0x024d, TryCatch #19 {all -> 0x024d, blocks: (B:183:0x0243, B:185:0x0249, B:188:0x024f), top: B:404:0x0243, outer: #28 }] */
            /* JADX WARN: Code duplicated, block: B:195:0x0260  */
            /* JADX WARN: Code duplicated, block: B:206:0x027e A[Catch: Exception -> 0x0203, TryCatch #28 {Exception -> 0x0203, blocks: (B:153:0x01fe, B:164:0x0218, B:166:0x021e, B:193:0x025a, B:204:0x027a, B:206:0x027e, B:207:0x0280, B:181:0x023f, B:182:0x0242, B:191:0x0252, B:183:0x0243, B:185:0x0249, B:188:0x024f), top: B:386:0x01fe, inners: #19 }] */
            /* JADX WARN: Code duplicated, block: B:222:0x02a8  */
            /* JADX WARN: Code duplicated, block: B:227:0x02b2  */
            /* JADX WARN: Code duplicated, block: B:243:0x02d2  */
            /* JADX WARN: Code duplicated, block: B:248:0x02dc A[Catch: all -> 0x02df, DONT_GENERATE, TryCatch #29 {all -> 0x02df, blocks: (B:246:0x02d6, B:248:0x02dc, B:256:0x02eb, B:257:0x02ed, B:260:0x02f3, B:264:0x02ff, B:266:0x0306, B:254:0x02e6), top: B:419:0x02d6 }] */
            /* JADX WARN: Code duplicated, block: B:252:0x02e2  */
            /* JADX WARN: Code duplicated, block: B:253:0x02e4 A[ADDED_TO_REGION] */
            /* JADX WARN: Code duplicated, block: B:254:0x02e6 A[Catch: all -> 0x02df, TryCatch #29 {all -> 0x02df, blocks: (B:246:0x02d6, B:248:0x02dc, B:256:0x02eb, B:257:0x02ed, B:260:0x02f3, B:264:0x02ff, B:266:0x0306, B:254:0x02e6), top: B:419:0x02d6 }] */
            /* JADX WARN: Code duplicated, block: B:256:0x02eb A[Catch: all -> 0x02df, TryCatch #29 {all -> 0x02df, blocks: (B:246:0x02d6, B:248:0x02dc, B:256:0x02eb, B:257:0x02ed, B:260:0x02f3, B:264:0x02ff, B:266:0x0306, B:254:0x02e6), top: B:419:0x02d6 }] */
            /* JADX WARN: Code duplicated, block: B:259:0x02f1 A[DONT_INVERT] */
            /* JADX WARN: Code duplicated, block: B:260:0x02f3 A[Catch: all -> 0x02df, TryCatch #29 {all -> 0x02df, blocks: (B:246:0x02d6, B:248:0x02dc, B:256:0x02eb, B:257:0x02ed, B:260:0x02f3, B:264:0x02ff, B:266:0x0306, B:254:0x02e6), top: B:419:0x02d6 }] */
            /* JADX WARN: Code duplicated, block: B:262:0x02fc  */
            /* JADX WARN: Code duplicated, block: B:263:0x02fd  */
            /* JADX WARN: Code duplicated, block: B:268:0x0309  */
            /* JADX WARN: Code duplicated, block: B:269:0x031f  */
            /* JADX WARN: Code duplicated, block: B:272:0x0329 A[ADDED_TO_REGION] */
            /* JADX WARN: Code duplicated, block: B:309:0x03aa  */
            /* JADX WARN: Code duplicated, block: B:312:0x03b3  */
            /* JADX WARN: Code duplicated, block: B:313:0x03b6  */
            /* JADX WARN: Code duplicated, block: B:314:0x03b8 A[ADDED_TO_REGION] */
            /* JADX WARN: Code duplicated, block: B:324:0x03d4  */
            /* JADX WARN: Code duplicated, block: B:332:0x03f0  */
            /* JADX WARN: Code duplicated, block: B:335:0x03f5  */
            /* JADX WARN: Code duplicated, block: B:337:0x03fe A[DONT_INVERT] */
            /* JADX WARN: Code duplicated, block: B:338:0x0400  */
            /* JADX WARN: Code duplicated, block: B:339:0x0403  */
            /* JADX WARN: Code duplicated, block: B:342:0x0417  */
            /* JADX WARN: Code duplicated, block: B:346:0x041f  */
            /* JADX WARN: Code duplicated, block: B:352:0x042e A[Catch: all -> 0x043d, TryCatch #11 {all -> 0x043d, blocks: (B:350:0x0428, B:352:0x042e, B:355:0x0434, B:363:0x0459, B:358:0x043f, B:360:0x0447, B:362:0x044d, B:364:0x045c), top: B:390:0x0428 }] */
            /* JADX WARN: Code duplicated, block: B:355:0x0434 A[Catch: all -> 0x043d, TryCatch #11 {all -> 0x043d, blocks: (B:350:0x0428, B:352:0x042e, B:355:0x0434, B:363:0x0459, B:358:0x043f, B:360:0x0447, B:362:0x044d, B:364:0x045c), top: B:390:0x0428 }] */
            /* JADX WARN: Code duplicated, block: B:358:0x043f A[Catch: all -> 0x043d, TryCatch #11 {all -> 0x043d, blocks: (B:350:0x0428, B:352:0x042e, B:355:0x0434, B:363:0x0459, B:358:0x043f, B:360:0x0447, B:362:0x044d, B:364:0x045c), top: B:390:0x0428 }] */
            /* JADX WARN: Code duplicated, block: B:360:0x0447 A[Catch: all -> 0x043d, TryCatch #11 {all -> 0x043d, blocks: (B:350:0x0428, B:352:0x042e, B:355:0x0434, B:363:0x0459, B:358:0x043f, B:360:0x0447, B:362:0x044d, B:364:0x045c), top: B:390:0x0428 }] */
            /* JADX WARN: Code duplicated, block: B:361:0x044b  */
            /* JADX WARN: Code duplicated, block: B:390:0x0428 A[EXC_TOP_SPLITTER, SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:403:0x01f8 A[EXC_TOP_SPLITTER, SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:404:0x0243 A[EXC_TOP_SPLITTER, SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:419:0x02d6 A[EXC_TOP_SPLITTER, SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:430:? A[RETURN, SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:431:? A[RETURN, SYNTHETIC] */
            /* JADX WARN: Multi-variable type inference failed */
            /* JADX WARN: Type inference failed for: r11v1 */
            /* JADX WARN: Type inference failed for: r11v10 */
            /* JADX WARN: Type inference failed for: r11v11 */
            /* JADX WARN: Type inference failed for: r11v12, types: [boolean] */
            /* JADX WARN: Type inference failed for: r11v13 */
            /* JADX WARN: Type inference failed for: r11v15 */
            /* JADX WARN: Type inference failed for: r11v16 */
            /* JADX WARN: Type inference failed for: r11v17 */
            /* JADX WARN: Type inference failed for: r11v18 */
            /* JADX WARN: Type inference failed for: r11v19 */
            /* JADX WARN: Type inference failed for: r11v2 */
            /* JADX WARN: Type inference failed for: r11v20 */
            /* JADX WARN: Type inference failed for: r11v21 */
            /* JADX WARN: Type inference failed for: r11v22 */
            /* JADX WARN: Type inference failed for: r11v23 */
            /* JADX WARN: Type inference failed for: r11v26 */
            /* JADX WARN: Type inference failed for: r11v27 */
            /* JADX WARN: Type inference failed for: r11v28 */
            /* JADX WARN: Type inference failed for: r11v29 */
            /* JADX WARN: Type inference failed for: r11v3, types: [int] */
            /* JADX WARN: Type inference failed for: r11v30 */
            /* JADX WARN: Type inference failed for: r11v31 */
            /* JADX WARN: Type inference failed for: r11v32 */
            /* JADX WARN: Type inference failed for: r11v4 */
            /* JADX WARN: Type inference failed for: r11v5 */
            /* JADX WARN: Type inference failed for: r11v7 */
            /* JADX WARN: Type inference failed for: r11v9 */
            /* JADX WARN: Type inference failed for: r15v4 */
            /* JADX WARN: Type inference failed for: r15v5 */
            /* JADX WARN: Type inference failed for: r15v6 */
            /* JADX WARN: Type inference failed for: r17v0 */
            /* JADX WARN: Type inference failed for: r17v1 */
            /* JADX WARN: Type inference failed for: r17v2 */
            /* JADX WARN: Type inference failed for: r3v13 */
            /* JADX WARN: Type inference failed for: r3v6 */
            /* JADX WARN: Type inference failed for: r3v7, types: [boolean] */
            /* JADX WARN: Type inference failed for: r7v5 */
            /* JADX WARN: Type inference failed for: r9v37, types: [int] */
            /* JADX WARN: Unreachable blocks removed: 2, instructions: 4 */
            /* JADX WARN: Unreachable blocks removed: 3, instructions: 7 */
            @Override // java.lang.Runnable
            public final void run() {
                long j4;
                boolean z;
                long j5;
                ?? r11;
                ?? r12;
                long j6;
                long jMax;
                boolean z2;
                ?? r15;
                boolean z3;
                char c;
                ?? r17;
                M0 m0;
                long j7;
                ?? r3;
                boolean z4;
                String message;
                String str;
                int i;
                boolean z5;
                ?? r9;
                int i2;
                boolean z6;
                boolean z7;
                char c2;
                LinkedHashMap linkedHashMapG;
                X0 x0;
                int i3;
                G gB;
                int i4;
                X0 x1;
                M0 m1;
                C0000a c0000a2;
                long j8;
                String[] strArr;
                ?? r13;
                IOException iOException;
                long j9;
                O0 o0 = this.f11a;
                long j10 = j3;
                long j11 = j;
                C0000a c0000a3 = c0000a;
                synchronized (o0) {
                    if (j10 == o0.v && o0.b(j11, c0000a3)) {
                        o0.u = null;
                        o0.b = System.nanoTime();
                        if (o0.b(j11, c0000a3)) {
                            long jNanoTime = System.nanoTime();
                            if (o0.e != j11) {
                                o0.e = j11;
                                o0.f = false;
                                o0.g = false;
                            }
                            if (o0.w) {
                                o0.y = Math.max(0L, jNanoTime - o0.x) / o0.f20a;
                            }
                            try {
                                X0 x2 = o0.p;
                                try {
                                    if (x2 == null) {
                                        try {
                                            o0.c(j11, c0000a3, 41, null);
                                            try {
                                                z6 = true;
                                                c2 = 3;
                                                j11 = j11;
                                                try {
                                                    o0.i.h(j11, c0000a3, "connecting", "Підключаюсь…");
                                                    c0000a3 = c0000a3;
                                                    LinkedHashMap linkedHashMapE = o0.e(j11, c0000a3);
                                                    x0 = o0.p;
                                                    if (x0 != null && o0.b(j11, c0000a3)) {
                                                        linkedHashMapG = linkedHashMapE;
                                                        z6 = z6;
                                                    }
                                                    return;
                                                } catch (Exception e) {
                                                    e = e;
                                                    c0000a3 = c0000a3;
                                                    j4 = j11;
                                                    z = false;
                                                    z7 = z6;
                                                }
                                            } catch (Exception e2) {
                                                e = e2;
                                                c0000a3 = c0000a3;
                                                z6 = true;
                                                j11 = j11;
                                            }
                                        } catch (Exception e3) {
                                            e = e3;
                                            j11 = j11;
                                            z6 = true;
                                        }
                                    } else {
                                        c2 = 3;
                                        z6 = true;
                                        if (x2.g == null) {
                                            o0.d.a(3);
                                            x2.e();
                                        }
                                        o0.d.a(o0.f ? 5 : 4);
                                        linkedHashMapG = x2.g();
                                        x0 = x2;
                                    }
                                    if (o0.b(j11, c0000a3)) {
                                        if (o0.s != c0000a3) {
                                            o0.s = c0000a3;
                                            o0.t.clear();
                                        }
                                        o0.t.values().removeIf(new C0010f(1));
                                        boolean z8 = o0.f;
                                        if (!z8 || o0.g) {
                                            if (o0.g) {
                                                i3 = z8 ? 44 : 43;
                                            } else {
                                                i3 = 42;
                                            }
                                            gB = o0.d.b(i3, null);
                                        } else {
                                            gB = null;
                                        }
                                        boolean z9 = x0.l;
                                        if (z9) {
                                            j4 = j11;
                                            r11 = z6 ? 1 : 0;
                                            i4 = 6;
                                            try {
                                                o0.c(j4, c0000a3, 47, null);
                                                r11 = r11;
                                            } catch (Exception e4) {
                                                e = e4;
                                                j5 = jNanoTime;
                                                z = false;
                                            }
                                        } else {
                                            j4 = j11;
                                            r11 = z6 ? 1 : 0;
                                            i4 = 6;
                                        }
                                        if (x0.f.b == 0) {
                                            o0.d.a(i4);
                                            try {
                                                linkedHashMapG.put("pvPartial", x0.i(o0.t));
                                            } catch (W0 e5) {
                                                throw e5;
                                            } catch (IOException e6) {
                                                o0.c(j4, c0000a3, 46, e6);
                                                z9 = r11 == true ? 1 : 0;
                                            }
                                        }
                                        if (o0.b(j4, c0000a3)) {
                                            o0.c = j4;
                                            if (gB != null) {
                                                o0.i.f(j4, c0000a3, gB);
                                            }
                                            o0.f = r11;
                                            try {
                                                o0.g = false;
                                                C0000a c0000a4 = c0000a3;
                                                try {
                                                    L0 l0 = o0.i;
                                                    boolean z10 = r11 == true ? 1 : 0;
                                                    try {
                                                        long j12 = j4;
                                                        X0 x3 = x0;
                                                        try {
                                                            l0.j(j12, c0000a4, x0.g, x0.f, linkedHashMapG, System.currentTimeMillis());
                                                            o0.i.h(j12, c0000a4, "connected", "Підключено");
                                                            c0000a3 = c0000a4;
                                                            if (z9) {
                                                                try {
                                                                    synchronized (o0) {
                                                                        try {
                                                                            if (o0.b(j12, c0000a3) && o0.p == x3) {
                                                                                o0.a();
                                                                            }
                                                                        } catch (Throwable th) {
                                                                            throw th;
                                                                        }
                                                                    }
                                                                } catch (Exception e7) {
                                                                    e = e7;
                                                                    z = false;
                                                                    j4 = j12;
                                                                    z7 = z10;
                                                                    j5 = jNanoTime;
                                                                    r11 = z7;
                                                                }
                                                            }
                                                            I i5 = o0.q;
                                                            if (!z9 && o0.b(j12, c0000a3)) {
                                                                o0.d.a(7);
                                                                if (i5 != null) {
                                                                    try {
                                                                        if (((C0000a) i5.f13a) == c0000a3) {
                                                                            strArr = (String[]) i5.b;
                                                                        } else {
                                                                            strArr = new String[0];
                                                                        }
                                                                        String[] strArr2 = strArr;
                                                                        C0016i c0016i = o0.t;
                                                                        int i6 = 2;
                                                                        z = false;
                                                                        r11 = z10 ? 1 : 0;
                                                                        try {
                                                                            RunnableC0001a0 runnableC0001a0 = new RunnableC0001a0(o0, j12, c0000a3, x3, i6);
                                                                            o0 = o0;
                                                                            j4 = j12;
                                                                            c0000a3 = c0000a3;
                                                                            try {
                                                                                try {
                                                                                    if (o0.w) {
                                                                                        try {
                                                                                            j5 = jNanoTime;
                                                                                            try {
                                                                                                try {
                                                                                                    j9 = (o0.y * o0.f20a) + o0.x;
                                                                                                } catch (IOException e8) {
                                                                                                    e = e8;
                                                                                                    iOException = e;
                                                                                                    x1 = x3;
                                                                                                    r11 = r11;
                                                                                                    o0.c(j4, c0000a3, 46, iOException);
                                                                                                    synchronized (o0) {
                                                                                                        try {
                                                                                                            if (o0.b(j4, c0000a3)) {
                                                                                                                o0.a();
                                                                                                            }
                                                                                                        } catch (Throwable th2) {
                                                                                                            throw th2;
                                                                                                        }
                                                                                                    }
                                                                                                    r11 = r11;
                                                                                                }
                                                                                            } catch (Exception e9) {
                                                                                                e = e9;
                                                                                            }
                                                                                        } catch (IOException e10) {
                                                                                            e = e10;
                                                                                            j5 = jNanoTime;
                                                                                        }
                                                                                    } else {
                                                                                        j5 = jNanoTime;
                                                                                        j9 = j5;
                                                                                    }
                                                                                    try {
                                                                                        try {
                                                                                            x3.h(strArr2, c0016i, runnableC0001a0, j9 + o0.f20a);
                                                                                            x1 = x3;
                                                                                            r11 = r11;
                                                                                        } catch (IOException e11) {
                                                                                            e = e11;
                                                                                            x1 = x3;
                                                                                            r13 = r11;
                                                                                            iOException = e;
                                                                                            r11 = r13;
                                                                                            o0.c(j4, c0000a3, 46, iOException);
                                                                                            synchronized (o0) {
                                                                                                if (o0.b(j4, c0000a3)) {
                                                                                                    o0.a();
                                                                                                }
                                                                                                r11 = r11;
                                                                                            }
                                                                                        }
                                                                                    } catch (IOException e12) {
                                                                                        e = e12;
                                                                                    }
                                                                                } catch (Exception e13) {
                                                                                    e = e13;
                                                                                    j5 = jNanoTime;
                                                                                }
                                                                            } catch (IOException e14) {
                                                                                e = e14;
                                                                                j5 = jNanoTime;
                                                                            }
                                                                        } catch (IOException e15) {
                                                                            e = e15;
                                                                            o0 = o0;
                                                                            j4 = j12;
                                                                            c0000a3 = c0000a3;
                                                                            x1 = x3;
                                                                            j5 = jNanoTime;
                                                                            r13 = r11;
                                                                        } catch (Exception e16) {
                                                                            e = e16;
                                                                            o0 = o0;
                                                                            j4 = j12;
                                                                            c0000a3 = c0000a3;
                                                                        }
                                                                    } catch (IOException e17) {
                                                                        e = e17;
                                                                        z = false;
                                                                        x1 = x3;
                                                                        j4 = j12;
                                                                        j5 = jNanoTime;
                                                                        r13 = z10 ? 1 : 0;
                                                                        iOException = e;
                                                                        r11 = r13;
                                                                        o0.c(j4, c0000a3, 46, iOException);
                                                                        synchronized (o0) {
                                                                            if (o0.b(j4, c0000a3)) {
                                                                                o0.a();
                                                                            }
                                                                            r11 = r11;
                                                                            if (o0.b(j4, c0000a3)) {
                                                                                c0000a2 = c0000a3;
                                                                                try {
                                                                                    j8 = j4;
                                                                                    try {
                                                                                        o0.i.a(j8, c0000a2, x1.i.f68a, x1.f());
                                                                                        j4 = j8;
                                                                                        c0000a3 = c0000a2;
                                                                                    } catch (Exception e18) {
                                                                                        e = e18;
                                                                                        j4 = j8;
                                                                                        c0000a3 = c0000a2;
                                                                                        if (!o0.b(j4, c0000a3)) {
                                                                                            return;
                                                                                        }
                                                                                        z2 = e instanceof S0;
                                                                                        if (z2) {
                                                                                            r15 = r11;
                                                                                        } else {
                                                                                            r15 = r11;
                                                                                        }
                                                                                        z3 = e instanceof U0;
                                                                                        if (!z3) {
                                                                                            c = 3;
                                                                                            r17 = r11;
                                                                                        } else {
                                                                                            c = 3;
                                                                                            r17 = r11;
                                                                                        }
                                                                                        synchronized (o0) {
                                                                                            try {
                                                                                                if (!o0.b(j4, c0000a3)) {
                                                                                                    return;
                                                                                                }
                                                                                                if (r15 != 0) {
                                                                                                    o0.a();
                                                                                                } else {
                                                                                                    o0.a();
                                                                                                }
                                                                                                if (r17 != 0) {
                                                                                                    o0.m = z;
                                                                                                }
                                                                                                if (o0.r == null) {
                                                                                                    m0 = null;
                                                                                                } else {
                                                                                                    if (r17 == 0) {
                                                                                                        M0 m2 = o0.r;
                                                                                                        r9 = m2.h + r11;
                                                                                                        m2.h = r9;
                                                                                                        if (r9 >= c) {
                                                                                                            m0 = null;
                                                                                                        }
                                                                                                    }
                                                                                                    m0 = o0.r;
                                                                                                    o0.r = null;
                                                                                                }
                                                                                                if (m0 != null) {
                                                                                                    C0000a c0000a5 = c0000a3;
                                                                                                    L0 l1 = o0.i;
                                                                                                    String str2 = m0.b;
                                                                                                    String str3 = m0.c;
                                                                                                    ?? r7 = r11;
                                                                                                    Map map = Collections.EMPTY_MAP;
                                                                                                    long j13 = j4;
                                                                                                    r3 = r7 == true ? 1 : 0;
                                                                                                    j7 = j13;
                                                                                                    l1.d(j7, c0000a5, str2, str3, map, true);
                                                                                                    c0000a3 = c0000a5;
                                                                                                } else {
                                                                                                    j7 = j4;
                                                                                                    r3 = r11;
                                                                                                }
                                                                                                z4 = e instanceof N0;
                                                                                                if (z4) {
                                                                                                    message = e.getMessage();
                                                                                                } else {
                                                                                                    message = e.getMessage();
                                                                                                }
                                                                                                String str4 = message;
                                                                                                str = "error";
                                                                                                if (z3 != 0) {
                                                                                                    str = "profile-required";
                                                                                                } else if (r17 == 0) {
                                                                                                    str = "retrying-transport";
                                                                                                }
                                                                                                if (o0.w) {
                                                                                                    r12 = z;
                                                                                                } else {
                                                                                                    r12 = z;
                                                                                                }
                                                                                                o0.g = r3;
                                                                                                if (r17 != 0) {
                                                                                                    i = 50;
                                                                                                } else if (r12 != 0) {
                                                                                                    i = 48;
                                                                                                } else {
                                                                                                    i = 49;
                                                                                                }
                                                                                                long j14 = j7;
                                                                                                int i7 = i;
                                                                                                j4 = j14;
                                                                                                Exception exc = e;
                                                                                                o0.c(j4, c0000a3, i7, exc);
                                                                                                C0000a c0000a6 = c0000a3;
                                                                                                o0.i.h(j4, c0000a6, str, str4);
                                                                                                c0000a3 = c0000a6;
                                                                                                z5 = exc instanceof W0;
                                                                                                if (z5) {
                                                                                                    o0.i.e(j4, c0000a3, z5);
                                                                                                } else {
                                                                                                    o0.i.e(j4, c0000a3, z5);
                                                                                                }
                                                                                                if (r17 != 0) {
                                                                                                    return;
                                                                                                }
                                                                                            } catch (Throwable th3) {
                                                                                                throw th3;
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                } catch (Exception e19) {
                                                                                    e = e19;
                                                                                    c0000a3 = c0000a2;
                                                                                }
                                                                            }
                                                                            m1 = o0.r;
                                                                            if (m1 != null) {
                                                                                m1.h = z ? 1 : 0;
                                                                            }
                                                                            o0.l();
                                                                            r12 = z ? 1 : 0;
                                                                            synchronized (o0) {
                                                                                try {
                                                                                    if (o0.b(j4, c0000a3)) {
                                                                                        if (r12 != 0) {
                                                                                            jMax = TimeUnit.MILLISECONDS.toNanos(450L);
                                                                                        } else {
                                                                                            long jNanoTime2 = System.nanoTime();
                                                                                            if (o0.w) {
                                                                                                j6 = o0.x;
                                                                                            } else {
                                                                                                j6 = j5;
                                                                                            }
                                                                                            long j15 = o0.f20a;
                                                                                            jMax = j15 - (Math.max(0L, jNanoTime2 - j6) % j15);
                                                                                        }
                                                                                        o0.i(j4, c0000a3, jMax);
                                                                                    }
                                                                                } catch (Throwable th4) {
                                                                                    throw th4;
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                } else {
                                                                    strArr = new String[0];
                                                                    String[] strArr3 = strArr;
                                                                    C0016i c0016i2 = o0.t;
                                                                    int i8 = 2;
                                                                    z = false;
                                                                    r11 = z10 ? 1 : 0;
                                                                    RunnableC0001a0 runnableC0001a1 = new RunnableC0001a0(o0, j12, c0000a3, x3, i8);
                                                                    o0 = o0;
                                                                    j4 = j12;
                                                                    c0000a3 = c0000a3;
                                                                    if (o0.w) {
                                                                        j5 = jNanoTime;
                                                                        j9 = (o0.y * o0.f20a) + o0.x;
                                                                    } else {
                                                                        j5 = jNanoTime;
                                                                        j9 = j5;
                                                                    }
                                                                    x3.h(strArr3, c0016i2, runnableC0001a1, j9 + o0.f20a);
                                                                    x1 = x3;
                                                                    r11 = r11;
                                                                }
                                                                synchronized (o0) {
                                                                    if (o0.b(j4, c0000a3) && o0.m) {
                                                                        if (r12 != 0) {
                                                                            jMax = TimeUnit.MILLISECONDS.toNanos(450L);
                                                                        } else {
                                                                            long jNanoTime3 = System.nanoTime();
                                                                            if (o0.w) {
                                                                                j6 = o0.x;
                                                                            } else {
                                                                                j6 = j5;
                                                                            }
                                                                            long j16 = o0.f20a;
                                                                            jMax = j16 - (Math.max(0L, jNanoTime3 - j6) % j16);
                                                                        }
                                                                        o0.i(j4, c0000a3, jMax);
                                                                    }
                                                                }
                                                            }
                                                            z = false;
                                                            x1 = x3;
                                                            j4 = j12;
                                                            j5 = jNanoTime;
                                                            r11 = z10 ? 1 : 0;
                                                            if (o0.b(j4, c0000a3)) {
                                                                c0000a2 = c0000a3;
                                                                j8 = j4;
                                                                o0.i.a(j8, c0000a2, x1.i.f68a, x1.f());
                                                                j4 = j8;
                                                                c0000a3 = c0000a2;
                                                            }
                                                            m1 = o0.r;
                                                            if (m1 != null) {
                                                                m1.h = z ? 1 : 0;
                                                            }
                                                            o0.l();
                                                            r12 = z ? 1 : 0;
                                                        } catch (Exception e20) {
                                                            e = e20;
                                                            z = false;
                                                            j4 = j12;
                                                            c0000a3 = c0000a4;
                                                            z7 = z10;
                                                        }
                                                    } catch (Exception e21) {
                                                        e = e21;
                                                        z = false;
                                                        c0000a3 = c0000a4;
                                                        z7 = z10;
                                                    }
                                                } catch (Exception e22) {
                                                    e = e22;
                                                    z = false;
                                                    c0000a3 = c0000a4;
                                                }
                                            } catch (Exception e23) {
                                                e = e23;
                                                z = false;
                                            }
                                            synchronized (o0) {
                                                if (o0.b(j4, c0000a3)) {
                                                    if (r12 != 0) {
                                                        jMax = TimeUnit.MILLISECONDS.toNanos(450L);
                                                    } else {
                                                        long jNanoTime4 = System.nanoTime();
                                                        if (o0.w) {
                                                            j6 = o0.x;
                                                        } else {
                                                            j6 = j5;
                                                        }
                                                        long j17 = o0.f20a;
                                                        jMax = j17 - (Math.max(0L, jNanoTime4 - j6) % j17);
                                                    }
                                                    o0.i(j4, c0000a3, jMax);
                                                }
                                            }
                                        }
                                        return;
                                    }
                                    return;
                                } catch (Exception e24) {
                                    e = e24;
                                }
                                j4 = j11;
                                z = false;
                                z7 = z6;
                                j5 = jNanoTime;
                                r11 = z7;
                            } catch (Exception e25) {
                                e = e25;
                                j4 = j11;
                                z = false;
                                j5 = jNanoTime;
                                r11 = 1;
                            }
                            if (!o0.b(j4, c0000a3)) {
                                return;
                            }
                            z2 = e instanceof S0;
                            if (z2 || (e instanceof c1)) {
                                r15 = r11;
                            } else {
                                r15 = z;
                            }
                            z3 = e instanceof U0;
                            if (!z3 && !(e instanceof W0) && !(e instanceof SecurityException)) {
                                if ((e instanceof c1) && (i2 = ((c1) e).f45a) >= r11) {
                                    c = 3;
                                    if (i2 <= 3) {
                                    }
                                    synchronized (o0) {
                                        if (!o0.b(j4, c0000a3)) {
                                            return;
                                        }
                                        if (r15 != 0 || r17 != 0) {
                                            o0.a();
                                        }
                                        if (r17 != 0) {
                                            o0.m = z;
                                        }
                                        if (o0.r == null) {
                                            m0 = null;
                                        } else {
                                            if (r17 == 0) {
                                                M0 m3 = o0.r;
                                                r9 = m3.h + r11;
                                                m3.h = r9;
                                                if (r9 >= c) {
                                                    m0 = null;
                                                }
                                            }
                                            m0 = o0.r;
                                            o0.r = null;
                                        }
                                        if (m0 != null) {
                                            C0000a c0000a7 = c0000a3;
                                            L0 l2 = o0.i;
                                            String str5 = m0.b;
                                            String str6 = m0.c;
                                            ?? r8 = r11;
                                            Map map2 = Collections.EMPTY_MAP;
                                            long j18 = j4;
                                            r3 = r8 == true ? 1 : 0;
                                            j7 = j18;
                                            l2.d(j7, c0000a7, str5, str6, map2, true);
                                            c0000a3 = c0000a7;
                                        } else {
                                            j7 = j4;
                                            r3 = r11;
                                        }
                                        z4 = e instanceof N0;
                                        if (z4 || z3 || (e instanceof W0)) {
                                            message = e.getMessage();
                                        } else if (e instanceof SecurityException) {
                                            message = "Android не надав доступ до локальної мережі";
                                        } else if (z2) {
                                            message = "Некоректний вимір. Очікую наступне оновлення";
                                        } else if (e instanceof c1) {
                                            if (((c1) e).f45a == 6) {
                                                message = "Логер зайнятий. Повторю читання наступним циклом";
                                            } else {
                                                message = "Логер відхилив читання: " + e.getMessage();
                                            }
                                        } else if (e instanceof SocketTimeoutException) {
                                            message = c0000a3.c ? "Логер не відповідає. Перевір IP, порт і Unit ID" : "Логер не відповідає. Перевір IP, SN і Wi-Fi";
                                        } else if ((e instanceof ConnectException) && c0000a3.c) {
                                            message = "Порт не відповідає. Перевір, чи ввімкнено Modbus TCP";
                                        } else if (String.valueOf(e.getMessage()).startsWith("Wi-Fi") || String.valueOf(e.getMessage()).startsWith("Мережа змінилася")) {
                                            message = e.getMessage();
                                        } else {
                                            message = c0000a3.c ? "Зв’язок перервано. Перевір IP, порт і Unit ID" : "Зв’язок перервано. Перевір IP, SN і Wi-Fi";
                                        }
                                        String str7 = message;
                                        str = "error";
                                        if (z3 != 0) {
                                            str = "profile-required";
                                        } else if (r17 == 0 && r15 == 0 && (e instanceof IOException) && !str7.startsWith("Wi-Fi") && !str7.startsWith("Мережа змінилася")) {
                                            str = "retrying-transport";
                                        }
                                        if (o0.w || o0.c == j7 || !str.equals("retrying-transport") || z4 || str7.startsWith("Мережа змінилася")) {
                                            r12 = z;
                                        } else {
                                            o0.c = j7;
                                            r12 = r3;
                                        }
                                        o0.g = r3;
                                        if (r17 != 0) {
                                            i = 50;
                                        } else if (r12 != 0) {
                                            i = 48;
                                        } else {
                                            i = 49;
                                        }
                                        long j19 = j7;
                                        int i9 = i;
                                        j4 = j19;
                                        Exception exc2 = e;
                                        o0.c(j4, c0000a3, i9, exc2);
                                        C0000a c0000a8 = c0000a3;
                                        o0.i.h(j4, c0000a8, str, str7);
                                        c0000a3 = c0000a8;
                                        z5 = exc2 instanceof W0;
                                        if (z5 || ((exc2 instanceof IOException) && r15 == 0 && r17 == 0)) {
                                            o0.i.e(j4, c0000a3, z5);
                                        }
                                        if (r17 != 0) {
                                            return;
                                        }
                                        synchronized (o0) {
                                            if (o0.b(j4, c0000a3)) {
                                                if (r12 != 0) {
                                                    jMax = TimeUnit.MILLISECONDS.toNanos(450L);
                                                } else {
                                                    long jNanoTime5 = System.nanoTime();
                                                    if (o0.w) {
                                                        j6 = o0.x;
                                                    } else {
                                                        j6 = j5;
                                                    }
                                                    long j110 = o0.f20a;
                                                    jMax = j110 - (Math.max(0L, jNanoTime5 - j6) % j110);
                                                }
                                                o0.i(j4, c0000a3, jMax);
                                            }
                                        }
                                    }
                                }
                                c = 3;
                                r17 = z;
                                synchronized (o0) {
                                    if (!o0.b(j4, c0000a3)) {
                                        return;
                                    }
                                    if (r15 != 0) {
                                        o0.a();
                                    } else {
                                        o0.a();
                                    }
                                    if (r17 != 0) {
                                        o0.m = z;
                                    }
                                    if (o0.r == null) {
                                        m0 = null;
                                    } else {
                                        if (r17 == 0) {
                                            M0 m4 = o0.r;
                                            r9 = m4.h + r11;
                                            m4.h = r9;
                                            if (r9 >= c) {
                                                m0 = null;
                                            }
                                        }
                                        m0 = o0.r;
                                        o0.r = null;
                                    }
                                    if (m0 != null) {
                                        C0000a c0000a9 = c0000a3;
                                        L0 l3 = o0.i;
                                        String str8 = m0.b;
                                        String str9 = m0.c;
                                        ?? r10 = r11;
                                        Map map3 = Collections.EMPTY_MAP;
                                        long j111 = j4;
                                        r3 = r10 == true ? 1 : 0;
                                        j7 = j111;
                                        l3.d(j7, c0000a9, str8, str9, map3, true);
                                        c0000a3 = c0000a9;
                                    } else {
                                        j7 = j4;
                                        r3 = r11;
                                    }
                                    z4 = e instanceof N0;
                                    if (z4) {
                                        message = e.getMessage();
                                    } else {
                                        message = e.getMessage();
                                    }
                                    String str10 = message;
                                    str = "error";
                                    if (z3 != 0) {
                                        str = "profile-required";
                                    } else if (r17 == 0) {
                                        str = "retrying-transport";
                                    }
                                    if (o0.w) {
                                        r12 = z;
                                    } else {
                                        r12 = z;
                                    }
                                    o0.g = r3;
                                    if (r17 != 0) {
                                        i = 50;
                                    } else if (r12 != 0) {
                                        i = 48;
                                    } else {
                                        i = 49;
                                    }
                                    long j112 = j7;
                                    int i10 = i;
                                    j4 = j112;
                                    Exception exc3 = e;
                                    o0.c(j4, c0000a3, i10, exc3);
                                    C0000a c0000a10 = c0000a3;
                                    o0.i.h(j4, c0000a10, str, str10);
                                    c0000a3 = c0000a10;
                                    z5 = exc3 instanceof W0;
                                    if (z5) {
                                        o0.i.e(j4, c0000a3, z5);
                                    } else {
                                        o0.i.e(j4, c0000a3, z5);
                                    }
                                    if (r17 != 0) {
                                        return;
                                    }
                                    synchronized (o0) {
                                        if (o0.b(j4, c0000a3)) {
                                            if (r12 != 0) {
                                                jMax = TimeUnit.MILLISECONDS.toNanos(450L);
                                            } else {
                                                long jNanoTime6 = System.nanoTime();
                                                if (o0.w) {
                                                    j6 = o0.x;
                                                } else {
                                                    j6 = j5;
                                                }
                                                long j113 = o0.f20a;
                                                jMax = j113 - (Math.max(0L, jNanoTime6 - j6) % j113);
                                            }
                                            o0.i(j4, c0000a3, jMax);
                                        }
                                    }
                                }
                            }
                            c = 3;
                            r17 = r11;
                            synchronized (o0) {
                                if (!o0.b(j4, c0000a3)) {
                                    return;
                                }
                                if (r15 != 0) {
                                    o0.a();
                                } else {
                                    o0.a();
                                }
                                if (r17 != 0) {
                                    o0.m = z;
                                }
                                if (o0.r == null) {
                                    m0 = null;
                                } else {
                                    if (r17 == 0) {
                                        M0 m5 = o0.r;
                                        r9 = m5.h + r11;
                                        m5.h = r9;
                                        if (r9 >= c) {
                                            m0 = null;
                                        }
                                    }
                                    m0 = o0.r;
                                    o0.r = null;
                                }
                                if (m0 != null) {
                                    C0000a c0000a11 = c0000a3;
                                    L0 l4 = o0.i;
                                    String str11 = m0.b;
                                    String str12 = m0.c;
                                    ?? r14 = r11;
                                    Map map4 = Collections.EMPTY_MAP;
                                    long j114 = j4;
                                    r3 = r14 == true ? 1 : 0;
                                    j7 = j114;
                                    l4.d(j7, c0000a11, str11, str12, map4, true);
                                    c0000a3 = c0000a11;
                                } else {
                                    j7 = j4;
                                    r3 = r11;
                                }
                                z4 = e instanceof N0;
                                if (z4) {
                                    message = e.getMessage();
                                } else {
                                    message = e.getMessage();
                                }
                                String str13 = message;
                                str = "error";
                                if (z3 != 0) {
                                    str = "profile-required";
                                } else if (r17 == 0) {
                                    str = "retrying-transport";
                                }
                                if (o0.w) {
                                    r12 = z;
                                } else {
                                    r12 = z;
                                }
                                o0.g = r3;
                                if (r17 != 0) {
                                    i = 50;
                                } else if (r12 != 0) {
                                    i = 48;
                                } else {
                                    i = 49;
                                }
                                long j115 = j7;
                                int i11 = i;
                                j4 = j115;
                                Exception exc4 = e;
                                o0.c(j4, c0000a3, i11, exc4);
                                C0000a c0000a12 = c0000a3;
                                o0.i.h(j4, c0000a12, str, str13);
                                c0000a3 = c0000a12;
                                z5 = exc4 instanceof W0;
                                if (z5) {
                                    o0.i.e(j4, c0000a3, z5);
                                } else {
                                    o0.i.e(j4, c0000a3, z5);
                                }
                                if (r17 != 0) {
                                    return;
                                }
                                synchronized (o0) {
                                    if (o0.b(j4, c0000a3)) {
                                        if (r12 != 0) {
                                            jMax = TimeUnit.MILLISECONDS.toNanos(450L);
                                        } else {
                                            long jNanoTime7 = System.nanoTime();
                                            if (o0.w) {
                                                j6 = o0.x;
                                            } else {
                                                j6 = j5;
                                            }
                                            long j116 = o0.f20a;
                                            jMax = j116 - (Math.max(0L, jNanoTime7 - j6) % j116);
                                        }
                                        o0.i(j4, c0000a3, jMax);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }, j2, TimeUnit.NANOSECONDS);
    }

    public final synchronized boolean j(C0000a c0000a, String str, String str2, LinkedHashSet linkedHashSet) {
        if (this.m && b(this.k, c0000a)) {
            if (this.r != null && this.r.c.equals(str2)) {
                return true;
            }
            this.r = new M0(c0000a, str, str2, this.k, linkedHashSet);
            l();
            return true;
        }
        return false;
    }

    public final synchronized void k() {
        try {
            this.w = false;
            this.l = false;
            this.m = false;
            this.k++;
            this.r = null;
            ScheduledFuture scheduledFuture = this.u;
            if (scheduledFuture != null) {
                scheduledFuture.cancel(false);
            }
            this.u = null;
            a();
        } catch (Throwable th) {
            throw th;
        }
    }

    public final synchronized void l() {
        M0 m0 = this.r;
        if (m0 != null && !m0.f && b(m0.d, m0.f19a)) {
            m0.f = true;
            this.h.schedule(new V(this, m0, 2), 120L, TimeUnit.MILLISECONDS);
        }
    }
}
