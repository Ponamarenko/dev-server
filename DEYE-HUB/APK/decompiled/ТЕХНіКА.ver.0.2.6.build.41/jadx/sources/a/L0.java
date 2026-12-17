package a;

import java.io.IOException;
import java.net.ConnectException;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class L0 implements AutoCloseable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public volatile long f15a;
    public long b;
    public long c;
    public final ScheduledExecutorService d;
    public final I0 e;
    public final F0 f;
    public volatile long g;
    public volatile boolean h;
    public boolean i;
    public volatile C0000a j;
    public volatile Socket k;
    public volatile U0 l;
    public volatile H0 m;
    public volatile J0 n;
    public C0000a o;
    public final C0016i p;
    public ScheduledFuture q;
    public long r;
    public volatile boolean s;
    public volatile long t;
    public volatile long u;

    public L0(I0 i0, F0 f0) {
        ScheduledExecutorService scheduledExecutorServiceNewSingleThreadScheduledExecutor = Executors.newSingleThreadScheduledExecutor(new D0());
        this.f15a = TimeUnit.SECONDS.toNanos(8L);
        this.c = Long.MIN_VALUE;
        this.p = new C0016i();
        this.e = i0;
        this.f = f0;
        this.d = scheduledExecutorServiceNewSingleThreadScheduledExecutor;
    }

    public static boolean g(IOException iOException) {
        return ((iOException instanceof Z0) || (iOException instanceof R0) || (iOException instanceof P0)) ? false : true;
    }

    public final void a() {
        U0 u0 = this.l;
        this.l = null;
        Socket socket = this.k;
        this.k = null;
        if (u0 != null) {
            u0.close();
        } else if (socket != null) {
            try {
                socket.close();
            } catch (IOException unused) {
            }
        }
    }

    public final boolean b(long j, C0000a c0000a) {
        return this.h && this.g == j && this.j == c0000a;
    }

    public final synchronized void c(long j, C0000a c0000a) {
        if (!b(j, c0000a)) {
            throw new IOException("Cancelled");
        }
        a();
    }

    @Override // java.lang.AutoCloseable
    public final void close() {
        j();
        this.d.shutdownNow();
    }

    /* JADX WARN: Code duplicated, block: B:36:0x005e A[PHI: r1 r3
      0x005e: PHI (r1v4 'e' java.io.IOException) = 
      (r1v3 'e' java.io.IOException)
      (r1v3 'e' java.io.IOException)
      (r1v3 'e' java.io.IOException)
      (r1v6 'e' java.io.IOException)
     binds: [B:24:0x0043, B:25:0x0045, B:30:0x0050, B:35:0x005c] A[DONT_GENERATE, DONT_INLINE]
      0x005e: PHI (r3v5 boolean) = (r3v4 boolean), (r3v4 boolean), (r3v7 boolean), (r3v7 boolean) binds: [B:24:0x0043, B:25:0x0045, B:30:0x0050, B:35:0x005c] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:40:0x0065  */
    /* JADX WARN: Code duplicated, block: B:42:0x0069 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:43:0x006b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:44:0x006d  */
    /* JADX WARN: Code duplicated, block: B:45:0x0070  */
    /* JADX WARN: Code duplicated, block: B:46:0x0073  */
    /* JADX WARN: Code duplicated, block: B:49:0x007b  */
    /* JADX WARN: Code duplicated, block: B:50:0x007c  */
    public final LinkedHashMap d(long j, C0000a c0000a) throws IOException {
        Socket socketC;
        String str;
        F0 f0 = this.f;
        if (!f0.b(c0000a)) {
            return e(j, c0000a, f0.h());
        }
        IOException e = null;
        boolean z = true;
        boolean z2 = false;
        try {
            socketC = f0.c(c0000a, false);
        } catch (IOException | SecurityException unused) {
            socketC = null;
            z2 = true;
        }
        if (socketC != null) {
            try {
                return e(j, c0000a, socketC);
            } catch (IOException e2) {
                e = e2;
                if (!g(e)) {
                    throw e;
                }
                c(j, c0000a);
            } catch (SecurityException unused2) {
                c(j, c0000a);
                z2 = true;
            }
        }
        try {
            return e(j, c0000a, f0.h());
        } catch (IOException e3) {
            if (!g(e3)) {
                throw e3;
            }
            if (socketC != null || z2) {
                z = z2;
            } else {
                c(j, c0000a);
                try {
                    socketC = f0.c(c0000a, true);
                } catch (IOException | SecurityException unused3) {
                    z2 = true;
                }
                if (socketC != null) {
                    try {
                        return e(j, c0000a, socketC);
                    } catch (IOException e4) {
                        e = e4;
                        if (!g(e)) {
                            throw e;
                        }
                        z = z2;
                        if (e3 instanceof T0) {
                            throw e3;
                        }
                        if (e instanceof T0) {
                            throw e;
                        }
                        if (e != null) {
                            str = "Логер не відповів через Wi-Fi та системний маршрут. Перевір збережений IP і доступ до локальної мережі у VPN.";
                        } else if (z) {
                            str = "Збережений IP недоступний. Не вдалося відкрити окреме з’єднання Wi-Fi.";
                        } else {
                            str = "VPN увімкнено. Збережений IP недоступний. Android не показав застосунку окрему мережу Wi-Fi.";
                        }
                        throw new K0(str, e3);
                    } catch (SecurityException unused4) {
                        if (e3 instanceof T0) {
                            throw e3;
                        }
                        if (e instanceof T0) {
                            throw e;
                        }
                        if (e != null) {
                            str = "Логер не відповів через Wi-Fi та системний маршрут. Перевір збережений IP і доступ до локальної мережі у VPN.";
                        } else if (z) {
                            str = "Збережений IP недоступний. Не вдалося відкрити окреме з’єднання Wi-Fi.";
                        } else {
                            str = "VPN увімкнено. Збережений IP недоступний. Android не показав застосунку окрему мережу Wi-Fi.";
                        }
                        throw new K0(str, e3);
                    }
                }
                z = z2;
            }
            if (e3 instanceof T0) {
                throw e3;
            }
            if (e instanceof T0) {
                throw e;
            }
            if (e != null) {
                str = "Логер не відповів через Wi-Fi та системний маршрут. Перевір збережений IP і доступ до локальної мережі у VPN.";
            } else if (z) {
                str = "Збережений IP недоступний. Не вдалося відкрити окреме з’єднання Wi-Fi.";
            } else {
                str = "VPN увімкнено. Збережений IP недоступний. Android не показав застосунку окрему мережу Wi-Fi.";
            }
            throw new K0(str, e3);
        }
    }

    public final LinkedHashMap e(long j, C0000a c0000a, Socket socket) throws IOException {
        synchronized (this) {
            if (!b(j, c0000a)) {
                socket.close();
                throw new IOException("Cancelled");
            }
            this.k = socket;
        }
        socket.connect(new InetSocketAddress(c0000a.f38a, c0000a.e), 5000);
        socket.setSoTimeout(5000);
        socket.setTcpNoDelay(true);
        U0 u0 = new U0(c0000a, socket, new E0(this, j, c0000a));
        synchronized (this) {
            if (!b(j, c0000a)) {
                u0.close();
                throw new IOException("Cancelled");
            }
            this.l = u0;
        }
        u0.e();
        return u0.g();
    }

    public final synchronized void f(C0000a c0000a) throws Throwable {
        ScheduledFuture scheduledFuture;
        try {
            try {
                if (c0000a != this.j || !this.h || !this.i || this.s || (scheduledFuture = this.q) == null || scheduledFuture.getDelay(TimeUnit.NANOSECONDS) <= 0) {
                    return;
                }
                this.q.cancel(false);
                h(this.g, c0000a, 0L);
            } catch (Throwable th) {
                th = th;
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            throw th;
        }
    }

    public final synchronized void h(final long j, final C0000a c0000a, long j2) {
        final long j3 = this.r + 1;
        this.r = j3;
        this.q = this.d.schedule(new Runnable() { // from class: a.C0
            /* JADX WARN: Code duplicated, block: B:105:0x0176  */
            /* JADX WARN: Code duplicated, block: B:108:0x017e A[Catch: Exception -> 0x013f, TryCatch #7 {Exception -> 0x013f, blocks: (B:84:0x013a, B:90:0x014c, B:106:0x0178, B:108:0x017e, B:109:0x018b, B:111:0x018f, B:112:0x0192, B:95:0x0165, B:104:0x0175, B:96:0x0166, B:98:0x016c, B:101:0x0172), top: B:275:0x00fc, inners: #6 }] */
            /* JADX WARN: Code duplicated, block: B:111:0x018f A[Catch: Exception -> 0x013f, TryCatch #7 {Exception -> 0x013f, blocks: (B:84:0x013a, B:90:0x014c, B:106:0x0178, B:108:0x017e, B:109:0x018b, B:111:0x018f, B:112:0x0192, B:95:0x0165, B:104:0x0175, B:96:0x0166, B:98:0x016c, B:101:0x0172), top: B:275:0x00fc, inners: #6 }] */
            /* JADX WARN: Code duplicated, block: B:117:0x01a2  */
            /* JADX WARN: Code duplicated, block: B:122:0x01ac  */
            /* JADX WARN: Code duplicated, block: B:136:0x01cb  */
            /* JADX WARN: Code duplicated, block: B:140:0x01d3 A[Catch: all -> 0x01d6, DONT_GENERATE, TryCatch #10 {all -> 0x01d6, blocks: (B:138:0x01cd, B:140:0x01d3, B:148:0x01e2, B:150:0x01e7, B:153:0x01ed, B:158:0x01fe, B:161:0x0208, B:146:0x01dd), top: B:280:0x01cd }] */
            /* JADX WARN: Code duplicated, block: B:144:0x01d9  */
            /* JADX WARN: Code duplicated, block: B:146:0x01dd A[Catch: all -> 0x01d6, TryCatch #10 {all -> 0x01d6, blocks: (B:138:0x01cd, B:140:0x01d3, B:148:0x01e2, B:150:0x01e7, B:153:0x01ed, B:158:0x01fe, B:161:0x0208, B:146:0x01dd), top: B:280:0x01cd }] */
            /* JADX WARN: Code duplicated, block: B:148:0x01e2 A[Catch: all -> 0x01d6, TryCatch #10 {all -> 0x01d6, blocks: (B:138:0x01cd, B:140:0x01d3, B:148:0x01e2, B:150:0x01e7, B:153:0x01ed, B:158:0x01fe, B:161:0x0208, B:146:0x01dd), top: B:280:0x01cd }] */
            /* JADX WARN: Code duplicated, block: B:149:0x01e6  */
            /* JADX WARN: Code duplicated, block: B:152:0x01eb A[DONT_INVERT] */
            /* JADX WARN: Code duplicated, block: B:153:0x01ed A[Catch: all -> 0x01d6, TryCatch #10 {all -> 0x01d6, blocks: (B:138:0x01cd, B:140:0x01d3, B:148:0x01e2, B:150:0x01e7, B:153:0x01ed, B:158:0x01fe, B:161:0x0208, B:146:0x01dd), top: B:280:0x01cd }] */
            /* JADX WARN: Code duplicated, block: B:155:0x01f9  */
            /* JADX WARN: Code duplicated, block: B:157:0x01fc  */
            /* JADX WARN: Code duplicated, block: B:159:0x0204  */
            /* JADX WARN: Code duplicated, block: B:163:0x020b  */
            /* JADX WARN: Code duplicated, block: B:164:0x0220  */
            /* JADX WARN: Code duplicated, block: B:167:0x0228 A[ADDED_TO_REGION] */
            /* JADX WARN: Code duplicated, block: B:204:0x02a9  */
            /* JADX WARN: Code duplicated, block: B:207:0x02b2  */
            /* JADX WARN: Code duplicated, block: B:209:0x02b6  */
            /* JADX WARN: Code duplicated, block: B:210:0x02b8 A[ADDED_TO_REGION] */
            /* JADX WARN: Code duplicated, block: B:220:0x02d5  */
            /* JADX WARN: Code duplicated, block: B:228:0x02f2  */
            /* JADX WARN: Code duplicated, block: B:231:0x02fc  */
            /* JADX WARN: Code duplicated, block: B:235:0x0304  */
            /* JADX WARN: Code duplicated, block: B:238:0x030c  */
            /* JADX WARN: Code duplicated, block: B:242:0x0314 A[Catch: all -> 0x0329, TryCatch #4 {all -> 0x0329, blocks: (B:240:0x030e, B:242:0x0314, B:245:0x031a, B:254:0x0344, B:249:0x032b, B:251:0x0333, B:253:0x0339, B:255:0x0347), top: B:270:0x030e }] */
            /* JADX WARN: Code duplicated, block: B:245:0x031a A[Catch: all -> 0x0329, TryCatch #4 {all -> 0x0329, blocks: (B:240:0x030e, B:242:0x0314, B:245:0x031a, B:254:0x0344, B:249:0x032b, B:251:0x0333, B:253:0x0339, B:255:0x0347), top: B:270:0x030e }] */
            /* JADX WARN: Code duplicated, block: B:249:0x032b A[Catch: all -> 0x0329, TryCatch #4 {all -> 0x0329, blocks: (B:240:0x030e, B:242:0x0314, B:245:0x031a, B:254:0x0344, B:249:0x032b, B:251:0x0333, B:253:0x0339, B:255:0x0347), top: B:270:0x030e }] */
            /* JADX WARN: Code duplicated, block: B:251:0x0333 A[Catch: all -> 0x0329, TryCatch #4 {all -> 0x0329, blocks: (B:240:0x030e, B:242:0x0314, B:245:0x031a, B:254:0x0344, B:249:0x032b, B:251:0x0333, B:253:0x0339, B:255:0x0347), top: B:270:0x030e }] */
            /* JADX WARN: Code duplicated, block: B:252:0x0337  */
            /* JADX WARN: Code duplicated, block: B:270:0x030e A[EXC_TOP_SPLITTER, SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:273:0x0166 A[EXC_TOP_SPLITTER, SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:278:0x00e6 A[EXC_TOP_SPLITTER, SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:280:0x01cd A[EXC_TOP_SPLITTER, SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:294:? A[RETURN, SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:295:? A[RETURN, SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:50:0x00c0  */
            /* JADX WARN: Code duplicated, block: B:51:0x00c2 A[Catch: Exception -> 0x0068, TryCatch #11 {Exception -> 0x0068, blocks: (B:18:0x0044, B:20:0x0048, B:22:0x0059, B:33:0x007c, B:36:0x0084, B:38:0x0088, B:39:0x008f, B:41:0x00a6, B:48:0x00ba, B:51:0x00c2, B:53:0x00e5, B:64:0x00f9, B:65:0x00fa, B:67:0x00fe, B:70:0x0106, B:72:0x010a, B:76:0x0118, B:80:0x0130, B:82:0x0134, B:75:0x0115, B:46:0x00b7, B:29:0x006d, B:31:0x0071, B:32:0x0074, B:54:0x00e6, B:56:0x00ec, B:58:0x00f0, B:61:0x00f6), top: B:281:0x0044, inners: #9, #14 }] */
            /* JADX WARN: Code duplicated, block: B:53:0x00e5 A[Catch: Exception -> 0x0068, TRY_LEAVE, TryCatch #11 {Exception -> 0x0068, blocks: (B:18:0x0044, B:20:0x0048, B:22:0x0059, B:33:0x007c, B:36:0x0084, B:38:0x0088, B:39:0x008f, B:41:0x00a6, B:48:0x00ba, B:51:0x00c2, B:53:0x00e5, B:64:0x00f9, B:65:0x00fa, B:67:0x00fe, B:70:0x0106, B:72:0x010a, B:76:0x0118, B:80:0x0130, B:82:0x0134, B:75:0x0115, B:46:0x00b7, B:29:0x006d, B:31:0x0071, B:32:0x0074, B:54:0x00e6, B:56:0x00ec, B:58:0x00f0, B:61:0x00f6), top: B:281:0x0044, inners: #9, #14 }] */
            /* JADX WARN: Code duplicated, block: B:75:0x0115 A[Catch: Exception -> 0x0068, IOException -> 0x0111, TryCatch #3 {IOException -> 0x0111, blocks: (B:70:0x0106, B:72:0x010a, B:76:0x0118, B:75:0x0115), top: B:268:0x0106 }] */
            /* JADX WARN: Code duplicated, block: B:82:0x0134 A[Catch: Exception -> 0x0068, IOException -> 0x0145, TRY_LEAVE, TryCatch #8 {IOException -> 0x0145, blocks: (B:80:0x0130, B:82:0x0134), top: B:276:0x0130 }] */
            /* JADX WARN: Code duplicated, block: B:89:0x0148  */
            /* JADX WARN: Code duplicated, block: B:98:0x016c A[Catch: all -> 0x0170, TryCatch #6 {all -> 0x0170, blocks: (B:96:0x0166, B:98:0x016c, B:101:0x0172), top: B:273:0x0166, outer: #7 }] */
            @Override // java.lang.Runnable
            public final void run() {
                long j4;
                boolean z;
                boolean z2;
                boolean z3;
                boolean z4;
                boolean z5;
                J0 j0;
                long j5;
                boolean z6;
                String message;
                String str;
                boolean z7;
                boolean z8;
                boolean z9;
                int i;
                int i2;
                long j6;
                long jMax;
                LinkedHashMap linkedHashMapG;
                boolean z10;
                J0 j1;
                String[] strArr;
                U0 u0;
                long j7;
                L0 l0 = this.f3a;
                long j8 = j3;
                long j9 = j;
                C0000a c0000a2 = c0000a;
                synchronized (l0) {
                    if (j8 == l0.r && l0.b(j9, c0000a2)) {
                        l0.q = null;
                        l0.b = System.nanoTime();
                        if (l0.b(j9, c0000a2)) {
                            long jNanoTime = System.nanoTime();
                            if (l0.s) {
                                l0.u = Math.max(0L, jNanoTime - l0.t) / l0.f15a;
                            }
                            try {
                                U0 u1 = l0.l;
                                if (u1 == null) {
                                    l0.e.f(j9, c0000a2, "connecting", "Підключаюсь…");
                                    LinkedHashMap linkedHashMapD = l0.d(j9, c0000a2);
                                    U0 u2 = l0.l;
                                    if (u2 != null && l0.b(j9, c0000a2)) {
                                        linkedHashMapG = linkedHashMapD;
                                        u1 = u2;
                                    }
                                    return;
                                }
                                if (u1.g == null) {
                                    u1.e();
                                }
                                linkedHashMapG = u1.g();
                                if (l0.b(j9, c0000a2)) {
                                    if (l0.o != c0000a2) {
                                        l0.o = c0000a2;
                                        l0.p.clear();
                                    }
                                    l0.p.values().removeIf(new C0010f(1));
                                    boolean z11 = u1.l;
                                    if (u1.f.b == 0) {
                                        try {
                                            linkedHashMapG.put("pvPartial", u1.i(l0.p));
                                            z10 = z11;
                                        } catch (T0 e) {
                                            throw e;
                                        } catch (IOException unused) {
                                            z10 = true;
                                        }
                                        if (!l0.b(j9, c0000a2)) {
                                            return;
                                        }
                                        l0.c = j9;
                                        l0.e.g(j9, c0000a2, u1.g, u1.f, linkedHashMapG, System.currentTimeMillis());
                                        l0.e.f(j9, c0000a2, "connected", "Підключено");
                                        if (z10) {
                                            synchronized (l0) {
                                                try {
                                                    if (l0.b(j9, c0000a2) && l0.l == u1) {
                                                        l0.a();
                                                    }
                                                } catch (Throwable th) {
                                                    throw th;
                                                }
                                            }
                                        }
                                        H0 h0 = l0.m;
                                        try {
                                            if (!z10 || !l0.b(j9, c0000a2)) {
                                                j4 = jNanoTime;
                                            } else if (h0 != null) {
                                                try {
                                                    if (h0.f11a == c0000a2) {
                                                        strArr = (String[]) h0.b;
                                                    } else {
                                                        strArr = new String[0];
                                                    }
                                                    String[] strArr2 = strArr;
                                                    C0016i c0016i = l0.p;
                                                    u0 = u1;
                                                    try {
                                                        Y y = new Y(l0, j9, c0000a2, u0, 1);
                                                        l0 = l0;
                                                        c0000a2 = c0000a2;
                                                        j9 = j9;
                                                        try {
                                                            if (l0.s) {
                                                                j4 = jNanoTime;
                                                                try {
                                                                    j7 = (l0.u * l0.f15a) + l0.t;
                                                                } catch (IOException unused2) {
                                                                    u1 = u0;
                                                                    synchronized (l0) {
                                                                        try {
                                                                            if (l0.b(j9, c0000a2)) {
                                                                                l0.a();
                                                                            }
                                                                        } catch (Throwable th2) {
                                                                            throw th2;
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                j4 = jNanoTime;
                                                                j7 = j4;
                                                            }
                                                            u0.h(strArr2, c0016i, y, j7 + l0.f15a);
                                                            u1 = u0;
                                                        } catch (IOException unused3) {
                                                            j4 = jNanoTime;
                                                        }
                                                    } catch (IOException unused4) {
                                                        l0 = l0;
                                                        c0000a2 = c0000a2;
                                                        u1 = u0;
                                                        j4 = jNanoTime;
                                                        j9 = j9;
                                                    } catch (Exception e2) {
                                                        e = e2;
                                                        l0 = l0;
                                                        c0000a2 = c0000a2;
                                                        j4 = jNanoTime;
                                                        j9 = j9;
                                                    }
                                                } catch (IOException unused5) {
                                                    j4 = jNanoTime;
                                                    synchronized (l0) {
                                                        if (l0.b(j9, c0000a2)) {
                                                            l0.a();
                                                        }
                                                    }
                                                    if (l0.b(j9, c0000a2)) {
                                                        l0.e.a(j9, c0000a2, u1.i.f65a, u1.f());
                                                    }
                                                    j1 = l0.n;
                                                    if (j1 != null) {
                                                        j1.h = 0;
                                                    }
                                                    l0.k();
                                                    z9 = false;
                                                    j5 = 0;
                                                    synchronized (l0) {
                                                        try {
                                                            if (l0.b(j9, c0000a2)) {
                                                                if (z9) {
                                                                    jMax = TimeUnit.MILLISECONDS.toNanos(450L);
                                                                } else {
                                                                    long jNanoTime2 = System.nanoTime();
                                                                    if (l0.s) {
                                                                        j6 = l0.t;
                                                                    } else {
                                                                        j6 = j4;
                                                                    }
                                                                    long j10 = l0.f15a;
                                                                    jMax = j10 - (Math.max(j5, jNanoTime2 - j6) % j10);
                                                                }
                                                                l0.h(j9, c0000a2, jMax);
                                                            }
                                                        } catch (Throwable th3) {
                                                            throw th3;
                                                        }
                                                    }
                                                }
                                            } else {
                                                strArr = new String[0];
                                                String[] strArr3 = strArr;
                                                C0016i c0016i2 = l0.p;
                                                u0 = u1;
                                                Y y2 = new Y(l0, j9, c0000a2, u0, 1);
                                                l0 = l0;
                                                c0000a2 = c0000a2;
                                                j9 = j9;
                                                if (l0.s) {
                                                    j4 = jNanoTime;
                                                    j7 = (l0.u * l0.f15a) + l0.t;
                                                } else {
                                                    j4 = jNanoTime;
                                                    j7 = j4;
                                                }
                                                u0.h(strArr3, c0016i2, y2, j7 + l0.f15a);
                                                u1 = u0;
                                            }
                                            if (l0.b(j9, c0000a2)) {
                                                l0.e.a(j9, c0000a2, u1.i.f65a, u1.f());
                                            }
                                            j1 = l0.n;
                                            if (j1 != null) {
                                                j1.h = 0;
                                            }
                                            l0.k();
                                            z9 = false;
                                            j5 = 0;
                                        } catch (Exception e3) {
                                            e = e3;
                                            if (!l0.b(j9, c0000a2)) {
                                                return;
                                            }
                                            z = e instanceof P0;
                                            if (z) {
                                                z2 = true;
                                            } else {
                                                z2 = true;
                                            }
                                            z3 = e instanceof R0;
                                            if (z3) {
                                                z4 = true;
                                            } else {
                                                z4 = true;
                                            }
                                            synchronized (l0) {
                                                try {
                                                    if (!l0.b(j9, c0000a2)) {
                                                        return;
                                                    }
                                                    if (z2) {
                                                        l0.a();
                                                    } else {
                                                        l0.a();
                                                    }
                                                    if (z4) {
                                                        l0.i = false;
                                                    }
                                                    if (l0.n != null) {
                                                        if (z4) {
                                                            z5 = true;
                                                        } else {
                                                            J0 j11 = l0.n;
                                                            z5 = true;
                                                            i = j11.h + 1;
                                                            j11.h = i;
                                                            if (i >= 3) {
                                                            }
                                                            if (j0 != null) {
                                                                j5 = 0;
                                                                l0.e.d(j9, c0000a2, j0.b, j0.c, Collections.EMPTY_MAP, true);
                                                            } else {
                                                                j5 = 0;
                                                            }
                                                            z6 = e instanceof K0;
                                                            if (z6) {
                                                                message = e.getMessage();
                                                            } else {
                                                                message = e.getMessage();
                                                            }
                                                            String str2 = message;
                                                            str = "error";
                                                            if (z3 != 0) {
                                                                str = "profile-required";
                                                            } else if (!z4) {
                                                                str = "retrying-transport";
                                                            }
                                                            String str3 = str;
                                                            if (l0.s) {
                                                                z7 = false;
                                                            } else {
                                                                z7 = false;
                                                            }
                                                            l0.e.f(j9, c0000a2, str3, str2);
                                                            z8 = e instanceof T0;
                                                            if (z8) {
                                                                l0.e.e(j9, c0000a2, z8);
                                                            } else {
                                                                l0.e.e(j9, c0000a2, z8);
                                                            }
                                                            if (z4) {
                                                                return;
                                                            } else {
                                                                z9 = z7;
                                                            }
                                                        }
                                                        j0 = l0.n;
                                                        l0.n = null;
                                                        if (j0 != null) {
                                                            j5 = 0;
                                                            l0.e.d(j9, c0000a2, j0.b, j0.c, Collections.EMPTY_MAP, true);
                                                        } else {
                                                            j5 = 0;
                                                        }
                                                        z6 = e instanceof K0;
                                                        if (z6) {
                                                            message = e.getMessage();
                                                        } else {
                                                            message = e.getMessage();
                                                        }
                                                        String str4 = message;
                                                        str = "error";
                                                        if (z3 != 0) {
                                                            str = "profile-required";
                                                        } else if (!z4) {
                                                            str = "retrying-transport";
                                                        }
                                                        String str5 = str;
                                                        if (l0.s) {
                                                            z7 = false;
                                                        } else {
                                                            z7 = false;
                                                        }
                                                        l0.e.f(j9, c0000a2, str5, str4);
                                                        z8 = e instanceof T0;
                                                        if (z8) {
                                                            l0.e.e(j9, c0000a2, z8);
                                                        } else {
                                                            l0.e.e(j9, c0000a2, z8);
                                                        }
                                                        if (z4) {
                                                            return;
                                                        } else {
                                                            z9 = z7;
                                                        }
                                                    } else {
                                                        z5 = true;
                                                    }
                                                    j0 = null;
                                                    if (j0 != null) {
                                                        j5 = 0;
                                                        l0.e.d(j9, c0000a2, j0.b, j0.c, Collections.EMPTY_MAP, true);
                                                    } else {
                                                        j5 = 0;
                                                    }
                                                    z6 = e instanceof K0;
                                                    if (z6) {
                                                        message = e.getMessage();
                                                    } else {
                                                        message = e.getMessage();
                                                    }
                                                    String str6 = message;
                                                    str = "error";
                                                    if (z3 != 0) {
                                                        str = "profile-required";
                                                    } else if (!z4) {
                                                        str = "retrying-transport";
                                                    }
                                                    String str7 = str;
                                                    if (l0.s) {
                                                        z7 = false;
                                                    } else {
                                                        z7 = false;
                                                    }
                                                    l0.e.f(j9, c0000a2, str7, str6);
                                                    z8 = e instanceof T0;
                                                    if (z8) {
                                                        l0.e.e(j9, c0000a2, z8);
                                                    } else {
                                                        l0.e.e(j9, c0000a2, z8);
                                                    }
                                                    if (z4) {
                                                        return;
                                                    } else {
                                                        z9 = z7;
                                                    }
                                                } catch (Throwable th4) {
                                                    throw th4;
                                                }
                                            }
                                        }
                                    } else {
                                        z10 = z11;
                                        if (!l0.b(j9, c0000a2)) {
                                            return;
                                        }
                                        l0.c = j9;
                                        l0.e.g(j9, c0000a2, u1.g, u1.f, linkedHashMapG, System.currentTimeMillis());
                                        l0.e.f(j9, c0000a2, "connected", "Підключено");
                                        if (z10) {
                                            synchronized (l0) {
                                                if (l0.b(j9, c0000a2)) {
                                                    l0.a();
                                                }
                                            }
                                        }
                                        H0 h1 = l0.m;
                                        if (!z10) {
                                            j4 = jNanoTime;
                                        } else {
                                            j4 = jNanoTime;
                                        }
                                        if (l0.b(j9, c0000a2)) {
                                            l0.e.a(j9, c0000a2, u1.i.f65a, u1.f());
                                        }
                                        j1 = l0.n;
                                        if (j1 != null) {
                                            j1.h = 0;
                                        }
                                        l0.k();
                                        z9 = false;
                                        j5 = 0;
                                    }
                                    synchronized (l0) {
                                        if (l0.b(j9, c0000a2) && l0.i) {
                                            if (z9) {
                                                jMax = TimeUnit.MILLISECONDS.toNanos(450L);
                                            } else {
                                                long jNanoTime3 = System.nanoTime();
                                                if (l0.s) {
                                                    j6 = l0.t;
                                                } else {
                                                    j6 = j4;
                                                }
                                                long j12 = l0.f15a;
                                                jMax = j12 - (Math.max(j5, jNanoTime3 - j6) % j12);
                                            }
                                            l0.h(j9, c0000a2, jMax);
                                        }
                                    }
                                }
                                return;
                            } catch (Exception e4) {
                                e = e4;
                                j4 = jNanoTime;
                            }
                            if (!l0.b(j9, c0000a2)) {
                                return;
                            }
                            z = e instanceof P0;
                            if (z || (e instanceof Z0)) {
                                z2 = true;
                            } else {
                                z2 = false;
                            }
                            z3 = e instanceof R0;
                            if (z3 || (e instanceof T0) || (e instanceof SecurityException) || ((e instanceof Z0) && (i2 = ((Z0) e).f37a) >= 1 && i2 <= 3)) {
                                z4 = true;
                            } else {
                                z4 = false;
                            }
                            synchronized (l0) {
                                if (!l0.b(j9, c0000a2)) {
                                    return;
                                }
                                if (z2 || z4) {
                                    l0.a();
                                }
                                if (z4) {
                                    l0.i = false;
                                }
                                if (l0.n != null) {
                                    if (z4) {
                                        J0 j13 = l0.n;
                                        z5 = true;
                                        i = j13.h + 1;
                                        j13.h = i;
                                        if (i >= 3) {
                                        }
                                        if (j0 != null) {
                                            j5 = 0;
                                            l0.e.d(j9, c0000a2, j0.b, j0.c, Collections.EMPTY_MAP, true);
                                        } else {
                                            j5 = 0;
                                        }
                                        z6 = e instanceof K0;
                                        if (z6 || z3 || (e instanceof T0)) {
                                            message = e.getMessage();
                                        } else if (e instanceof SecurityException) {
                                            message = "Android не надав доступ до локальної мережі";
                                        } else if (z) {
                                            message = "Некоректний вимір. Очікую наступне оновлення";
                                        } else if (e instanceof Z0) {
                                            if (((Z0) e).f37a == 6) {
                                                message = "Логер зайнятий. Повторю читання наступним циклом";
                                            } else {
                                                message = "Логер відхилив читання: " + e.getMessage();
                                            }
                                        } else if (e instanceof SocketTimeoutException) {
                                            message = c0000a2.c ? "Логер не відповідає. Перевір IP, порт і Unit ID" : "Логер не відповідає. Перевір IP, SN і Wi-Fi";
                                        } else if ((e instanceof ConnectException) && c0000a2.c) {
                                            message = "Порт не відповідає. Перевір, чи ввімкнено Modbus TCP";
                                        } else if (String.valueOf(e.getMessage()).startsWith("Wi-Fi") || String.valueOf(e.getMessage()).startsWith("Мережа змінилася")) {
                                            message = e.getMessage();
                                        } else {
                                            message = c0000a2.c ? "Зв’язок перервано. Перевір IP, порт і Unit ID" : "Зв’язок перервано. Перевір IP, SN і Wi-Fi";
                                        }
                                        String str8 = message;
                                        str = "error";
                                        if (z3 != 0) {
                                            str = "profile-required";
                                        } else if (!z4 && !z2 && (e instanceof IOException) && !str8.startsWith("Wi-Fi") && !str8.startsWith("Мережа змінилася")) {
                                            str = "retrying-transport";
                                        }
                                        String str9 = str;
                                        if (l0.s || l0.c == j9 || !str9.equals("retrying-transport") || z6 || str8.startsWith("Мережа змінилася")) {
                                            z7 = false;
                                        } else {
                                            l0.c = j9;
                                            z7 = z5;
                                        }
                                        l0.e.f(j9, c0000a2, str9, str8);
                                        z8 = e instanceof T0;
                                        if (z8 || ((e instanceof IOException) && !z2 && !z4)) {
                                            l0.e.e(j9, c0000a2, z8);
                                        }
                                        if (z4) {
                                            return;
                                        }
                                        z9 = z7;
                                        synchronized (l0) {
                                            if (l0.b(j9, c0000a2)) {
                                                if (z9) {
                                                    jMax = TimeUnit.MILLISECONDS.toNanos(450L);
                                                } else {
                                                    long jNanoTime4 = System.nanoTime();
                                                    if (l0.s) {
                                                        j6 = l0.t;
                                                    } else {
                                                        j6 = j4;
                                                    }
                                                    long j14 = l0.f15a;
                                                    jMax = j14 - (Math.max(j5, jNanoTime4 - j6) % j14);
                                                }
                                                l0.h(j9, c0000a2, jMax);
                                            }
                                        }
                                    }
                                    z5 = true;
                                    j0 = l0.n;
                                    l0.n = null;
                                    if (j0 != null) {
                                        j5 = 0;
                                        l0.e.d(j9, c0000a2, j0.b, j0.c, Collections.EMPTY_MAP, true);
                                    } else {
                                        j5 = 0;
                                    }
                                    z6 = e instanceof K0;
                                    if (z6) {
                                        message = e.getMessage();
                                    } else {
                                        message = e.getMessage();
                                    }
                                    String str10 = message;
                                    str = "error";
                                    if (z3 != 0) {
                                        str = "profile-required";
                                    } else if (!z4) {
                                        str = "retrying-transport";
                                    }
                                    String str11 = str;
                                    if (l0.s) {
                                        z7 = false;
                                    } else {
                                        z7 = false;
                                    }
                                    l0.e.f(j9, c0000a2, str11, str10);
                                    z8 = e instanceof T0;
                                    if (z8) {
                                        l0.e.e(j9, c0000a2, z8);
                                    } else {
                                        l0.e.e(j9, c0000a2, z8);
                                    }
                                    if (z4) {
                                        return;
                                    }
                                    z9 = z7;
                                    synchronized (l0) {
                                        if (l0.b(j9, c0000a2)) {
                                            if (z9) {
                                                jMax = TimeUnit.MILLISECONDS.toNanos(450L);
                                            } else {
                                                long jNanoTime5 = System.nanoTime();
                                                if (l0.s) {
                                                    j6 = l0.t;
                                                } else {
                                                    j6 = j4;
                                                }
                                                long j15 = l0.f15a;
                                                jMax = j15 - (Math.max(j5, jNanoTime5 - j6) % j15);
                                            }
                                            l0.h(j9, c0000a2, jMax);
                                        }
                                    }
                                }
                                z5 = true;
                                j0 = null;
                                if (j0 != null) {
                                    j5 = 0;
                                    l0.e.d(j9, c0000a2, j0.b, j0.c, Collections.EMPTY_MAP, true);
                                } else {
                                    j5 = 0;
                                }
                                z6 = e instanceof K0;
                                if (z6) {
                                    message = e.getMessage();
                                } else {
                                    message = e.getMessage();
                                }
                                String str12 = message;
                                str = "error";
                                if (z3 != 0) {
                                    str = "profile-required";
                                } else if (!z4) {
                                    str = "retrying-transport";
                                }
                                String str13 = str;
                                if (l0.s) {
                                    z7 = false;
                                } else {
                                    z7 = false;
                                }
                                l0.e.f(j9, c0000a2, str13, str12);
                                z8 = e instanceof T0;
                                if (z8) {
                                    l0.e.e(j9, c0000a2, z8);
                                } else {
                                    l0.e.e(j9, c0000a2, z8);
                                }
                                if (z4) {
                                    return;
                                }
                                z9 = z7;
                                synchronized (l0) {
                                    if (l0.b(j9, c0000a2)) {
                                        if (z9) {
                                            jMax = TimeUnit.MILLISECONDS.toNanos(450L);
                                        } else {
                                            long jNanoTime6 = System.nanoTime();
                                            if (l0.s) {
                                                j6 = l0.t;
                                            } else {
                                                j6 = j4;
                                            }
                                            long j16 = l0.f15a;
                                            jMax = j16 - (Math.max(j5, jNanoTime6 - j6) % j16);
                                        }
                                        l0.h(j9, c0000a2, jMax);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }, j2, TimeUnit.NANOSECONDS);
    }

    public final synchronized boolean i(C0000a c0000a, String str, String str2, LinkedHashSet linkedHashSet) {
        if (this.i && b(this.g, c0000a)) {
            if (this.n != null && this.n.c.equals(str2)) {
                return true;
            }
            this.n = new J0(c0000a, str, str2, this.g, linkedHashSet);
            k();
            return true;
        }
        return false;
    }

    public final synchronized void j() {
        try {
            this.s = false;
            this.h = false;
            this.i = false;
            this.g++;
            this.n = null;
            ScheduledFuture scheduledFuture = this.q;
            if (scheduledFuture != null) {
                scheduledFuture.cancel(false);
            }
            this.q = null;
            a();
        } catch (Throwable th) {
            throw th;
        }
    }

    public final synchronized void k() {
        J0 j0 = this.n;
        if (j0 != null && !j0.f && b(j0.d, j0.f14a)) {
            j0.f = true;
            this.d.schedule(new T(this, j0, 2), 120L, TimeUnit.MILLISECONDS);
        }
    }
}
