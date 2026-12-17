package a;

import java.io.IOException;
import java.net.ConnectException;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.BiFunction;
import java.util.function.Consumer;
import java.util.function.Predicate;
import java.util.function.ToIntFunction;

/* JADX INFO: loaded from: classes.dex */
public final class B {
    public static final String[] x = {"WIFIKIT-214028-READ", "HF-A11ASSISTHREAD"};
    public static final int[] y = {8899, 502};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final C0014h f2a;
    public final ArrayList b;
    public final HashSet c;
    public final String d;
    public final int e;
    public final int f;
    public final int g;
    public final int h;
    public final int i;
    public final int j;
    public final ConcurrentHashMap k;
    public final Set l;
    public final AtomicBoolean m;
    public final AtomicInteger n;
    public volatile DatagramSocket o;
    public volatile ExecutorService p;
    public volatile long q;
    public volatile boolean r;
    public volatile String s;
    public final AtomicInteger t;
    public final G u;
    public boolean v;
    public final ConcurrentHashMap w;

    public B(C c, int i, List list, C0014h c0014h) {
        ArrayList arrayListE = c.e();
        String str = c.c;
        G g = new G(list, c0014h);
        this.k = new ConcurrentHashMap();
        this.l = Collections.newSetFromMap(new ConcurrentHashMap());
        this.m = new AtomicBoolean();
        this.n = new AtomicInteger();
        this.r = false;
        this.s = "addresses";
        this.t = new AtomicInteger();
        this.w = new ConcurrentHashMap();
        this.f2a = c0014h;
        this.u = g;
        this.b = new ArrayList(arrayListE);
        this.c = new HashSet(arrayListE);
        this.d = str;
        this.e = i;
        this.f = 48899;
        this.g = 80;
        this.h = 443;
        this.i = 250;
        this.j = 1200;
    }

    public static int d(String str) {
        if (str.equals("udp")) {
            return 3;
        }
        if (str.equals("tcp")) {
            return 2;
        }
        return str.equals("dns") ? 1 : 0;
    }

    public static int g(String str) {
        if (str.equals("logger")) {
            return 0;
        }
        return str.equals("possible") ? 1 : 2;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0065  */
    /* JADX WARN: Code duplicated, block: B:24:0x0069  */
    /* JADX WARN: Code duplicated, block: B:26:0x0081 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:27:0x0082  */
    public final boolean a(String str, String str2) {
        if (this.c.contains(str2) && !k()) {
            String[] strArrS = AbstractC0028o.s(str, str2);
            if (strArrS != null) {
                if (this.v) {
                    return c(new A(strArrS[0], strArrS[1], "logger"));
                }
                if (this.k.putIfAbsent(str2, new A(str2, "", "possible", "", "logger-hint", 8899)) == null) {
                    return true;
                }
            } else if (this.v) {
                String[] strArrSplit = str.replace("\u0000", "").trim().split(",", -1);
                if (strArrSplit.length == 3) {
                    String strTrim = strArrSplit[0].trim();
                    if ((strTrim.equals(str2) || strTrim.equals("0.0.0.0")) && strArrSplit[1].trim().matches("(?i)([0-9a-f]{2}[:-]?){5}[0-9a-f]{2}") && strArrSplit[2].trim().matches("(?i)d[0-9a-f]{11}")) {
                        if (this.v) {
                            return c(new A(strArrS[0], strArrS[1], "logger"));
                        }
                        if (this.k.putIfAbsent(str2, new A(str2, "", "possible", "", "logger-hint", 8899)) == null) {
                            return true;
                        }
                    }
                }
            }
        }
        return false;
    }

    public final void b() {
        DatagramSocket datagramSocket = this.o;
        this.o = null;
        if (datagramSocket != null) {
            datagramSocket.close();
        }
        Iterator it = this.l.iterator();
        while (it.hasNext()) {
            try {
                ((Socket) it.next()).close();
            } catch (IOException unused) {
            }
        }
    }

    public final boolean c(final A a2) {
        if (this.m.get()) {
            return false;
        }
        HashSet hashSet = this.c;
        String str = a2.f0a;
        if (!hashSet.contains(str)) {
            return false;
        }
        final AtomicBoolean atomicBoolean = new AtomicBoolean();
        this.k.compute(str, new BiFunction() { // from class: a.s
            @Override // java.util.function.BiFunction
            public final Object apply(Object obj, Object obj2) {
                A a3 = (A) obj2;
                AtomicBoolean atomicBoolean2 = atomicBoolean;
                A a4 = a2;
                if (a3 == null) {
                    atomicBoolean2.set(true);
                    return a4;
                }
                int iG = B.g(a4.c);
                String str2 = a3.c;
                String str3 = iG < B.g(str2) ? a4.c : str2;
                String str4 = a4.d;
                boolean zIsEmpty = str4.isEmpty();
                String str5 = a3.d;
                String str6 = zIsEmpty ? str5 : str4;
                int iD = B.d(a4.e);
                String str7 = a3.e;
                A a5 = iD > B.d(str7) ? a4 : a3;
                String str8 = a5.b;
                String str9 = str8.isEmpty() ? "" : a5.e;
                if (str3.equals(str2) && str6.equals(str5) && str8.equals(a3.b) && str9.equals(str7)) {
                    return a3;
                }
                atomicBoolean2.set(true);
                return new A(a4.f0a, str8, str3, str6, str9, 0);
            }
        });
        return atomicBoolean.get();
    }

    public final int e(String str, int i, int i2) {
        if (!k()) {
            try {
                Socket socketB = this.f2a.b();
                Set set = this.l;
                set.add(socketB);
                try {
                    try {
                        try {
                            if (k()) {
                                set.remove(socketB);
                                socketB.close();
                                return 0;
                            }
                            socketB.connect(new InetSocketAddress(str, i), i2);
                            set.remove(socketB);
                            try {
                                socketB.close();
                                return 2;
                            } catch (IOException unused) {
                                return 2;
                            }
                        } catch (Throwable th) {
                            set.remove(socketB);
                            try {
                                socketB.close();
                            } catch (IOException unused2) {
                            }
                            throw th;
                        }
                    } catch (IOException | SecurityException unused3) {
                        set.remove(socketB);
                        socketB.close();
                    }
                } catch (ConnectException e) {
                    String lowerCase = String.valueOf(e.getMessage()).toLowerCase(Locale.ROOT);
                    int i3 = (lowerCase.contains("refused") || lowerCase.contains("econnrefused")) ? 1 : 0;
                    set.remove(socketB);
                    try {
                        socketB.close();
                    } catch (IOException unused4) {
                    }
                    return i3;
                } catch (SocketTimeoutException unused5) {
                    set.remove(socketB);
                    try {
                        socketB.close();
                        return -1;
                    } catch (IOException unused6) {
                        return -1;
                    }
                }
            } catch (IOException | SecurityException unused7) {
            }
        }
        return 0;
    }

    public final void f(String str) {
        DatagramSocket datagramSocket = this.o;
        if (datagramSocket == null || k()) {
            return;
        }
        String[] strArr = x;
        for (int i = 0; i < 2; i++) {
            try {
                byte[] bytes = strArr[i].getBytes(StandardCharsets.US_ASCII);
                datagramSocket.send(new DatagramPacket(bytes, bytes.length, InetAddress.getByName(str), this.f));
            } catch (IOException unused) {
            }
        }
    }

    public final ArrayList h() {
        ArrayList arrayList = new ArrayList(this.k.values());
        if (this.v) {
            final HashSet hashSet = new HashSet();
            int size = arrayList.size();
            int i = 0;
            while (i < size) {
                Object obj = arrayList.get(i);
                i++;
                A a2 = (A) obj;
                if (a2.e.equals("port")) {
                    hashSet.add(a2.f0a);
                }
            }
            arrayList.removeIf(new Predicate() { // from class: a.q
                @Override // java.util.function.Predicate
                public final boolean test(Object obj2) {
                    A a3 = (A) obj2;
                    return a3.e.equals("logger-hint") && hashSet.contains(a3.f0a);
                }
            });
        }
        final int i2 = 0;
        final int i3 = 1;
        arrayList.sort(Comparator.comparingInt(new ToIntFunction() { // from class: a.t
            @Override // java.util.function.ToIntFunction
            public final int applyAsInt(Object obj2) {
                A a3 = (A) obj2;
                switch (i2) {
                    case 0:
                        return B.g(a3.c);
                    default:
                        int i4 = a3.f;
                        if (i4 == 8899) {
                            return 0;
                        }
                        return i4;
                }
            }
        }).thenComparingLong(new C0039u()).thenComparingInt(new ToIntFunction() { // from class: a.t
            @Override // java.util.function.ToIntFunction
            public final int applyAsInt(Object obj2) {
                A a3 = (A) obj2;
                switch (i3) {
                    case 0:
                        return B.g(a3.c);
                    default:
                        int i4 = a3.f;
                        if (i4 == 8899) {
                            return 0;
                        }
                        return i4;
                }
            }
        }));
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0072 A[Catch: all -> 0x0057, InterruptedException -> 0x0061, TryCatch #16 {InterruptedException -> 0x0061, all -> 0x0057, blocks: (B:7:0x004c, B:9:0x0053, B:25:0x006c, B:27:0x0072, B:28:0x0075), top: B:219:0x0022 }] */
    /* JADX WARN: Not initialized variable reg: 8, insn: 0x0058: MOVE (r4 I:??[OBJECT, ARRAY]) = (r8 I:??[OBJECT, ARRAY]), block:B:12:0x0058 */
    /* JADX WARN: Not initialized variable reg: 8, insn: 0x0061: MOVE (r4 I:??[OBJECT, ARRAY]) = (r8 I:??[OBJECT, ARRAY]), block:B:18:0x0061 */
    public final void i(final C0013g0 c0013g0) throws Throwable {
        Thread thread;
        Thread thread2;
        Thread thread3;
        DatagramSocket datagramSocket;
        if (this.m.get()) {
            return;
        }
        this.q = TimeUnit.SECONDS.toNanos(45L) + System.nanoTime();
        Thread thread4 = null;
        boolean z = false;
        try {
            try {
                try {
                    try {
                        DatagramSocket datagramSocketC = this.f2a.c();
                        this.o = datagramSocketC;
                        datagramSocketC.setReuseAddress(true);
                        datagramSocketC.bind(new InetSocketAddress("0.0.0.0", 0));
                        datagramSocketC.setBroadcast(true);
                        datagramSocketC.setSoTimeout(150);
                        thread3 = new Thread(new RunnableC0041v(this, datagramSocketC, c0013g0, 0), "tehnika-lan-udp");
                        try {
                            thread3.start();
                            String str = this.d;
                            if (str != null) {
                                f(str);
                            }
                        } catch (IOException e) {
                            e = e;
                            datagramSocket = this.o;
                            this.o = null;
                            if (datagramSocket != null) {
                                datagramSocket.close();
                            }
                            e.getMessage();
                        } catch (SecurityException e2) {
                            e = e2;
                            datagramSocket = this.o;
                            this.o = null;
                            if (datagramSocket != null) {
                                datagramSocket.close();
                            }
                            e.getMessage();
                        }
                    } catch (Throwable th) {
                        th = th;
                        this.u.b();
                        b();
                        ExecutorService executorService = this.p;
                        if (executorService != null) {
                            executorService.shutdownNow();
                            try {
                                executorService.awaitTermination(500L, TimeUnit.MILLISECONDS);
                            } catch (InterruptedException unused) {
                                Thread.currentThread().interrupt();
                            }
                        }
                        if (thread4 == null) {
                            throw th;
                        }
                        try {
                            thread4.join(500L);
                            throw th;
                        } catch (InterruptedException unused2) {
                            Thread.currentThread().interrupt();
                            throw th;
                        }
                    }
                } catch (InterruptedException unused3) {
                    Thread.currentThread().interrupt();
                    this.m.set(true);
                    this.u.b();
                    b();
                    ExecutorService executorService2 = this.p;
                    if (executorService2 != null) {
                        executorService2.shutdownNow();
                        try {
                            executorService2.awaitTermination(500L, TimeUnit.MILLISECONDS);
                        } catch (InterruptedException unused4) {
                            Thread.currentThread().interrupt();
                        }
                    }
                    if (thread4 == null) {
                        return;
                    }
                }
            } catch (IOException | SecurityException e3) {
                e = e3;
                thread3 = null;
            }
            thread4 = thread3;
            if (k()) {
                this.u.b();
                b();
                ExecutorService executorService3 = this.p;
                if (executorService3 != null) {
                    executorService3.shutdownNow();
                    try {
                        executorService3.awaitTermination(500L, TimeUnit.MILLISECONDS);
                    } catch (InterruptedException unused5) {
                        Thread.currentThread().interrupt();
                    }
                }
                if (thread4 == null) {
                    return;
                }
            } else {
                j(this.b, c0013g0, false);
                if (this.v) {
                    if (!k() && !this.w.isEmpty()) {
                        this.s = "retry";
                        this.n.get();
                        this.b.size();
                        c0013g0.a();
                        ArrayList arrayList = new ArrayList();
                        ArrayList arrayList2 = this.b;
                        int size = arrayList2.size();
                        int i = 0;
                        while (i < size) {
                            Object obj = arrayList2.get(i);
                            i++;
                            String str2 = (String) obj;
                            if (this.w.containsKey(str2)) {
                                arrayList.add(str2);
                            }
                        }
                        final HashSet hashSet = new HashSet();
                        ArrayList arrayListH = h();
                        int size2 = arrayListH.size();
                        int i2 = 0;
                        while (i2 < size2) {
                            Object obj2 = arrayListH.get(i2);
                            i2++;
                            hashSet.add(((A) obj2).f0a);
                        }
                        arrayList.sort(Comparator.comparingInt(new ToIntFunction() { // from class: a.w
                            @Override // java.util.function.ToIntFunction
                            public final int applyAsInt(Object obj3) {
                                return !hashSet.contains((String) obj3) ? 1 : 0;
                            }
                        }));
                        j(arrayList, c0013g0, true);
                    }
                    String str3 = this.d;
                    if (str3 != null) {
                        f(str3);
                    }
                    if (this.o != null && !k()) {
                        Thread.sleep(250L);
                    }
                    boolean z2 = this.r;
                    if (!this.m.get() && (this.n.get() < this.b.size() || System.nanoTime() >= this.q)) {
                        z = true;
                    }
                    this.r = z2 | z;
                    this.u.b();
                    b();
                    ExecutorService executorService4 = this.p;
                    if (executorService4 != null) {
                        executorService4.shutdownNow();
                        try {
                            executorService4.awaitTermination(500L, TimeUnit.MILLISECONDS);
                        } catch (InterruptedException unused6) {
                            Thread.currentThread().interrupt();
                        }
                    }
                    if (thread4 == null) {
                        return;
                    }
                } else {
                    int i3 = 12;
                    if (!k() && !this.w.isEmpty()) {
                        ArrayList arrayList3 = new ArrayList();
                        ArrayList arrayList4 = this.b;
                        int size3 = arrayList4.size();
                        int i4 = 0;
                        while (i4 < size3) {
                            Object obj3 = arrayList4.get(i4);
                            i4++;
                            String str4 = (String) obj3;
                            if (this.w.containsKey(str4) && arrayList3.size() < 12) {
                                arrayList3.add(str4);
                            }
                        }
                        this.s = "retry";
                        this.n.get();
                        this.b.size();
                        c0013g0.a();
                        j(arrayList3, c0013g0, true);
                    }
                    for (int i5 = 0; i5 < 2 && !k(); i5++) {
                        String str5 = this.d;
                        if (str5 != null) {
                            f(str5);
                        }
                        ArrayList arrayListH2 = h();
                        int size4 = arrayListH2.size();
                        int i6 = 0;
                        while (i6 < size4) {
                            Object obj4 = arrayListH2.get(i6);
                            i6++;
                            A a2 = (A) obj4;
                            if (a2.c.equals("possible")) {
                                f(a2.f0a);
                            }
                        }
                        if (i5 == 0 && !k()) {
                            Thread.sleep(250L);
                        }
                    }
                    if (!k()) {
                        this.s = "identity";
                        this.n.get();
                        this.b.size();
                        c0013g0.a();
                        this.p = Executors.newFixedThreadPool(3);
                        ArrayList arrayListH3 = h();
                        int size5 = arrayListH3.size();
                        int i7 = 0;
                        int i8 = 0;
                        while (i8 < size5) {
                            Object obj5 = arrayListH3.get(i8);
                            i8++;
                            A a3 = (A) obj5;
                            if (a3.c.equals("possible")) {
                                int i9 = i7 + 1;
                                if (i7 < i3 && !k()) {
                                    this.p.submit(new RunnableC0045x(this, c0013g0, a3));
                                }
                                i7 = i9;
                                i3 = 12;
                            }
                        }
                        this.p.shutdown();
                        while (!this.p.awaitTermination(150L, TimeUnit.MILLISECONDS)) {
                            if (k()) {
                                b();
                                this.p.shutdownNow();
                                break;
                            }
                        }
                    }
                    if (!this.u.b.isEmpty() && !k()) {
                        this.s = "names";
                        this.n.get();
                        this.b.size();
                        c0013g0.a();
                        this.u.e = new Consumer() { // from class: a.y
                            @Override // java.util.function.Consumer
                            public final void accept(Object obj6) {
                                c0013g0.getClass();
                            }
                        };
                        ArrayList arrayListH4 = h();
                        this.p = Executors.newFixedThreadPool(8);
                        int size6 = arrayListH4.size();
                        int i10 = 0;
                        while (i10 < size6) {
                            Object obj6 = arrayListH4.get(i10);
                            i10++;
                            A a4 = (A) obj6;
                            if (k()) {
                                break;
                            }
                            try {
                                this.p.submit(new RunnableC0045x(this, a4, c0013g0));
                            } catch (RejectedExecutionException e4) {
                                if (!this.m.get()) {
                                    throw e4;
                                }
                            }
                        }
                        this.p.shutdown();
                        while (!this.p.awaitTermination(150L, TimeUnit.MILLISECONDS)) {
                            if (k()) {
                                this.u.b();
                                this.p.shutdownNow();
                                break;
                            }
                        }
                    }
                    long jMin = Math.min(this.q, System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(this.j));
                    while (!k() && System.nanoTime() < jMin) {
                        Thread.sleep(50L);
                    }
                    this.r |= !this.m.get() && (this.n.get() < this.b.size() || System.nanoTime() >= this.q);
                    this.u.b();
                    b();
                    ExecutorService executorService5 = this.p;
                    if (executorService5 != null) {
                        executorService5.shutdownNow();
                        try {
                            executorService5.awaitTermination(500L, TimeUnit.MILLISECONDS);
                        } catch (InterruptedException unused7) {
                            Thread.currentThread().interrupt();
                        }
                    }
                    if (thread4 == null) {
                        return;
                    }
                }
            }
        } catch (InterruptedException unused8) {
            thread4 = thread2;
        } catch (Throwable th2) {
            th = th2;
            thread4 = thread;
        }
        try {
            thread4.join(500L);
        } catch (InterruptedException unused9) {
            Thread.currentThread().interrupt();
        }
    }

    public final void j(ArrayList arrayList, final C0013g0 c0013g0, final boolean z) {
        ExecutorService executorServiceNewFixedThreadPool = Executors.newFixedThreadPool(Math.min(24, Math.max(1, arrayList.size())));
        this.p = executorServiceNewFixedThreadPool;
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            Object obj = arrayList.get(i);
            i++;
            final String str = (String) obj;
            if (k()) {
                break;
            }
            try {
                executorServiceNewFixedThreadPool.submit(new Runnable() { // from class: a.r
                    @Override // java.lang.Runnable
                    public final void run() {
                        int i2;
                        boolean z2;
                        int i3;
                        int i4;
                        int i5;
                        B b = this.f69a;
                        boolean z3 = b.v;
                        ConcurrentHashMap concurrentHashMap = b.k;
                        ConcurrentHashMap concurrentHashMap2 = b.w;
                        ArrayList arrayList2 = b.b;
                        AtomicInteger atomicInteger = b.n;
                        C0013g0 c0013g1 = c0013g0;
                        int i6 = 1;
                        String str2 = str;
                        boolean z4 = z;
                        boolean zC = false;
                        int i7 = b.i;
                        int i8 = 2;
                        if (!z3) {
                            int i9 = b.e;
                            if (z4) {
                                if (b.k()) {
                                    return;
                                }
                                A a2 = (A) concurrentHashMap.get(str2);
                                if ((a2 == null || !a2.a()) && b.e(str2, i9, Math.min(i7 * 2, 500)) == 2 && !b.k() && b.c(new A(str2, "", "possible"))) {
                                    atomicInteger.get();
                                    arrayList2.size();
                                    c0013g1.a();
                                    return;
                                }
                                return;
                            }
                            if (b.k()) {
                                return;
                            }
                            b.f(str2);
                            int iE = b.e(str2, i9, i7);
                            if (iE == 2) {
                                zC = b.c(new A(str2, "", "possible"));
                            } else if (iE == 1 || b.e(str2, b.g, i7) > 0 || b.e(str2, b.h, i7) > 0) {
                                zC = b.c(new A(str2, "", "device"));
                            }
                            if (iE < 0 && !b.k() && (zC || arrayList2.size() <= 12)) {
                                concurrentHashMap2.put(str2, 1);
                            }
                            int iIncrementAndGet = atomicInteger.incrementAndGet();
                            if (zC || iIncrementAndGet % 8 == 0) {
                                arrayList2.size();
                                c0013g1.a();
                                return;
                            }
                            return;
                        }
                        int iIntValue = z4 ? ((Integer) concurrentHashMap2.getOrDefault(str2, 0)).intValue() : 3;
                        if (!z4) {
                            b.f(str2);
                        }
                        int i10 = 0;
                        int i11 = 0;
                        boolean z5 = false;
                        while (i10 < i8) {
                            if (b.k()) {
                                return;
                            }
                            int i12 = i6 << i10;
                            if ((iIntValue & i12) == 0) {
                                i2 = iIntValue;
                                z2 = z4;
                                i3 = i7;
                                i4 = i8;
                                i5 = i10;
                            } else {
                                int i13 = B.y[i10];
                                int iE2 = b.e(str2, i13, z4 ? 850 : i7);
                                if (iE2 != i8 || b.k()) {
                                    i2 = iIntValue;
                                    z2 = z4;
                                    i3 = i7;
                                    i4 = i8;
                                    i5 = i10;
                                    if (iE2 <= 0) {
                                        i11 |= i12;
                                    }
                                } else {
                                    StringBuilder sb = new StringBuilder(String.valueOf(str2));
                                    sb.append(":");
                                    sb.append(i13);
                                    i5 = i10;
                                    z2 = z4;
                                    i3 = i7;
                                    i2 = iIntValue;
                                    i4 = i8;
                                    z5 |= concurrentHashMap.putIfAbsent(sb.toString(), new A(str2, "", "possible", "", "port", i13)) == null;
                                }
                            }
                            i10 = i5 + 1;
                            i7 = i3;
                            i8 = i4;
                            iIntValue = i2;
                            z4 = z2;
                            i6 = 1;
                        }
                        if (!z4 && i11 != 0) {
                            concurrentHashMap2.put(str2, Integer.valueOf(i11));
                        }
                        int iIncrementAndGet2 = z4 ? atomicInteger.get() : atomicInteger.incrementAndGet();
                        if (z5 || (!z4 && iIncrementAndGet2 % 8 == 0)) {
                            arrayList2.size();
                            c0013g1.a();
                        }
                    }
                });
            } catch (RejectedExecutionException e) {
                if (!this.m.get()) {
                    throw e;
                }
            }
        }
        executorServiceNewFixedThreadPool.shutdown();
        while (!executorServiceNewFixedThreadPool.awaitTermination(150L, TimeUnit.MILLISECONDS)) {
            if (k()) {
                this.r = !this.m.get();
                executorServiceNewFixedThreadPool.shutdownNow();
                return;
            }
        }
    }

    public final boolean k() {
        if (this.m.get() || Thread.currentThread().isInterrupted()) {
            return true;
        }
        return this.q > 0 && System.nanoTime() >= this.q;
    }
}
