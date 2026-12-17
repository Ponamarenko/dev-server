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
import java.util.LinkedHashSet;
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
import java.util.function.Predicate;
import java.util.function.ToIntFunction;

/* JADX INFO: loaded from: classes.dex */
public final class D {
    public static final String[] y = {"WIFIKIT-214028-READ", "HF-A11ASSISTHREAD"};
    public static final int[] z = {8899, 502};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final C f4a;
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
    public final I u;
    public boolean v;
    public M0 w;
    public final ConcurrentHashMap x;

    public D(E e, int i, List list, C c) {
        this(e.e(), e.c, i, 80, 443, 250, 1200, new I(list, c), c);
    }

    public static int f(String str) {
        if (str.equals("udp")) {
            return 3;
        }
        if (str.equals("tcp")) {
            return 2;
        }
        return str.equals("dns") ? 1 : 0;
    }

    public static int i(String str) {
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
        if (this.c.contains(str2) && !m()) {
            String[] strArrS = AbstractC0028o.s(str, str2);
            if (strArrS != null) {
                if (this.v) {
                    return e(new A(strArrS[0], strArrS[1], "logger"));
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
                            return e(new A(strArrS[0], strArrS[1], "logger"));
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
        this.m.set(true);
        this.u.b();
        c();
        ExecutorService executorService = this.p;
        if (executorService != null) {
            executorService.shutdownNow();
        }
    }

    public final void c() {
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

    public final void d(B b) throws InterruptedException, IOException {
        String strL;
        if (this.o == null) {
            throw new IOException("VPN");
        }
        for (int i = 0; i < 2 && !m(); i++) {
            ArrayList arrayList = this.b;
            int size = arrayList.size();
            int i2 = 0;
            while (i2 < size) {
                Object obj = arrayList.get(i2);
                i2++;
                String str = (String) obj;
                if (m()) {
                    return;
                }
                if (!this.k.containsKey(str)) {
                    h(str);
                    Thread.sleep(3L);
                }
                if (i == 0) {
                    this.n.incrementAndGet();
                    this.b.size();
                    b.a();
                }
            }
            Thread.sleep(550L);
            if (this.k.size() == this.b.size()) {
                break;
            }
        }
        long nanos = TimeUnit.SECONDS.toNanos(4L) + System.nanoTime();
        for (String str2 : (LinkedHashSet) this.w.e) {
            if (m() || System.nanoTime() >= nanos) {
                return;
            }
            if (!this.k.containsKey(str2)) {
                C c = this.f4a;
                int i3 = this.e;
                Set set = this.l;
                C0049z c0049z = new C0049z(this);
                if (c0049z.getAsBoolean()) {
                    strL = "";
                } else {
                    try {
                        try {
                            strL = AbstractC0028o.l(c.a(), str2, i3, 650, 1250, nanos, set, c0049z);
                        } catch (IOException | SecurityException unused) {
                            str2 = str2;
                            strL = "";
                        }
                    } catch (IOException | SecurityException unused2) {
                    }
                }
                String str3 = strL;
                if (!str3.isEmpty() && e(new A(str2, str3, "logger", "", "tcp", 0))) {
                    b.b(this.n.get(), this.b.size());
                }
            }
        }
    }

    public final boolean e(final A a2) {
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
                int i = D.i(a4.c);
                String str2 = a3.c;
                String str3 = i < D.i(str2) ? a4.c : str2;
                String str4 = a4.d;
                boolean zIsEmpty = str4.isEmpty();
                String str5 = a3.d;
                String str6 = zIsEmpty ? str5 : str4;
                int iF = D.f(a4.e);
                String str7 = a3.e;
                A a5 = iF > D.f(str7) ? a4 : a3;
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

    /* JADX WARN: Code duplicated, block: B:19:0x0032 A[ExcHandler: ConnectException -> 0x0032] */
    /* JADX WARN: Code duplicated, block: B:28:0x0059  */
    public final int g(String str, int i, int i2) {
        int i3 = 0;
        if (m()) {
            return 0;
        }
        try {
            Socket socketA = this.f4a.a();
            Set set = this.l;
            set.add(socketA);
            try {
                try {
                    if (m()) {
                        return 0;
                    }
                    socketA.connect(new InetSocketAddress(str, i), i2);
                    try {
                        return 2;
                    } catch (IOException unused) {
                        return 2;
                    }
                } catch (ConnectException e) {
                    String lowerCase = String.valueOf(e.getMessage()).toLowerCase(Locale.ROOT);
                    if (lowerCase.contains("refused")) {
                        i3 = 1;
                    } else {
                        i3 = 1;
                    }
                    return i3;
                } catch (SocketTimeoutException unused2) {
                    try {
                        return -1;
                    } catch (IOException unused3) {
                        return -1;
                    }
                } finally {
                    set.remove(socketA);
                    try {
                        socketA.close();
                    } catch (IOException unused4) {
                    }
                }
            } catch (IOException | SecurityException unused5) {
                set.remove(socketA);
                try {
                    socketA.close();
                } catch (IOException unused6) {
                }
                return 0;
            }
        } catch (IOException | SecurityException unused7) {
            return 0;
        }
    }

    public final void h(String str) {
        DatagramSocket datagramSocket = this.o;
        if (datagramSocket == null || m()) {
            return;
        }
        String[] strArr = y;
        for (int i = 0; i < 2; i++) {
            try {
                byte[] bytes = strArr[i].getBytes(StandardCharsets.US_ASCII);
                datagramSocket.send(new DatagramPacket(bytes, bytes.length, InetAddress.getByName(str), this.f));
            } catch (IOException unused) {
            }
        }
    }

    public final ArrayList j() {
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
                        return D.i(a3.c);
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
                        return D.i(a3.c);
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

    /* JADX WARN: Code duplicated, block: B:100:0x01ba A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:105:0x01e3 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:107:0x01f3 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:114:0x0204 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TRY_ENTER, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:119:0x020f A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:123:0x021f A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:127:0x022b A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:132:0x0249 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:138:0x027d A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:141:0x028c A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:145:0x02a0 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:151:0x02be A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:156:0x02f2 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TRY_LEAVE, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:168:0x0325 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:175:0x0351 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:181:0x036a A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:186:0x0384  */
    /* JADX WARN: Code duplicated, block: B:190:0x0394  */
    /* JADX WARN: Code duplicated, block: B:199:0x03c0  */
    /* JADX WARN: Code duplicated, block: B:207:0x03e0  */
    /* JADX WARN: Code duplicated, block: B:227:0x03f2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:231:0x0301 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:242:0x0154 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:244:0x0114 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:249:0x01fc A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:254:0x0228 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:256:0x023b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:259:0x021b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:262:0x029c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:264:0x026b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:267:0x0283 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:268:? A[LOOP:6: B:135:0x0272->B:268:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:270:0x0315 A[EDGE_INSN: B:270:0x0315->B:164:0x0315 BREAK  A[LOOP:7: B:154:0x02ef->B:271:?], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:273:0x032b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:274:? A[LOOP:8: B:165:0x031a->B:274:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:277:? A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:279:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:281:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:282:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:283:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:284:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:32:0x007f A[Catch: all -> 0x006c, InterruptedException -> 0x0076, TryCatch #16 {InterruptedException -> 0x0076, all -> 0x006c, blocks: (B:18:0x0061, B:20:0x0068, B:30:0x0079, B:32:0x007f, B:33:0x0082), top: B:237:0x0061 }] */
    /* JADX WARN: Code duplicated, block: B:37:0x008c  */
    /* JADX WARN: Code duplicated, block: B:39:0x0098  */
    /* JADX WARN: Code duplicated, block: B:47:0x00b8 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TRY_ENTER, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:49:0x00bc A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TRY_LEAVE, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:52:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:58:0x00de A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TRY_ENTER, TRY_LEAVE, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:61:0x00eb A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TRY_ENTER, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:63:0x00f1 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:70:0x0136 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, LOOP:1: B:68:0x0124->B:70:0x0136, LOOP_END, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:71:0x0144 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:76:0x015c A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:79:0x0163 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:84:0x0176 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    /* JADX WARN: Code duplicated, block: B:92:0x019e  */
    /* JADX WARN: Code duplicated, block: B:98:0x01b2 A[Catch: all -> 0x0047, InterruptedException -> 0x03a8, TRY_ENTER, TryCatch #1 {all -> 0x0047, blocks: (B:8:0x002a, B:10:0x0043, B:17:0x004f, B:35:0x0086, B:47:0x00b8, B:49:0x00bc, B:58:0x00de, B:61:0x00eb, B:63:0x00f1, B:65:0x00f9, B:67:0x0116, B:69:0x0126, B:70:0x0136, B:71:0x0144, B:73:0x0154, B:74:0x0158, B:76:0x015c, B:77:0x015f, B:79:0x0163, B:81:0x0169, B:82:0x016c, B:84:0x0176, B:86:0x0184, B:89:0x018f, B:98:0x01b2, B:100:0x01ba, B:102:0x01c2, B:104:0x01d0, B:105:0x01e3, B:107:0x01f3, B:109:0x01f9, B:114:0x0204, B:117:0x020b, B:119:0x020f, B:120:0x0212, B:123:0x021f, B:125:0x0225, B:126:0x0228, B:127:0x022b, B:129:0x023b, B:130:0x0241, B:132:0x0249, B:134:0x026d, B:135:0x0272, B:138:0x027d, B:140:0x0283, B:141:0x028c, B:143:0x029c, B:145:0x02a0, B:147:0x02a6, B:149:0x02b4, B:151:0x02be, B:153:0x02c4, B:164:0x0315, B:165:0x031a, B:168:0x0325, B:170:0x032b, B:156:0x02f2, B:159:0x0301, B:162:0x030d, B:171:0x0336, B:172:0x0337, B:173:0x034b, B:175:0x0351, B:178:0x035a, B:179:0x0360, B:181:0x036a, B:183:0x0378, B:187:0x0385, B:196:0x03a8), top: B:220:0x002a }] */
    public final void k(B b) throws Throwable {
        Thread thread;
        ExecutorService executorService;
        ExecutorService executorService2;
        DatagramSocket datagramSocket;
        int i;
        int i2;
        boolean z2;
        ExecutorService executorService3;
        ArrayList arrayListJ;
        int size;
        int i3;
        A a2;
        ArrayList arrayListJ2;
        int size2;
        int i4;
        int i5;
        A a3;
        String str;
        ArrayList arrayListJ3;
        int size3;
        int i6;
        A a4;
        ArrayList arrayList;
        int size4;
        int i7;
        String str2;
        String str3;
        ExecutorService executorService4;
        ArrayList arrayList2;
        ArrayList arrayList3;
        int size5;
        int i8;
        final HashSet hashSet;
        ArrayList arrayListJ4;
        int size6;
        int i9;
        String str4;
        ExecutorService executorService5;
        ExecutorService executorService6;
        if (this.m.get() || this.b.isEmpty()) {
            return;
        }
        this.q = TimeUnit.SECONDS.toNanos(45L) + System.nanoTime();
        Thread thread2 = null;
        boolean z3 = false;
        try {
            try {
                try {
                    try {
                        DatagramSocket datagramSocketB = this.f4a.b();
                        this.o = datagramSocketB;
                        datagramSocketB.setReuseAddress(true);
                        datagramSocketB.bind(new InetSocketAddress("0.0.0.0", 0));
                        if (this.w == null) {
                            datagramSocketB.setBroadcast(true);
                        }
                        datagramSocketB.setSoTimeout(150);
                        thread = new Thread(new RunnableC0041v(this, datagramSocketB, b, 0), "tehnika-lan-udp");
                        try {
                            try {
                                thread.start();
                                String str5 = this.d;
                                if (str5 != null) {
                                    h(str5);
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
                        } catch (InterruptedException unused) {
                            thread2 = thread;
                            Thread.currentThread().interrupt();
                            this.m.set(true);
                            this.u.b();
                            c();
                            executorService2 = this.p;
                            if (executorService2 != null) {
                                executorService2.shutdownNow();
                                try {
                                    executorService2.awaitTermination(500L, TimeUnit.MILLISECONDS);
                                } catch (InterruptedException unused2) {
                                    Thread.currentThread().interrupt();
                                }
                            }
                            if (thread2 == null) {
                                return;
                            }
                        } catch (Throwable th) {
                            th = th;
                            thread2 = thread;
                            this.u.b();
                            c();
                            executorService = this.p;
                            if (executorService != null) {
                                executorService.shutdownNow();
                                try {
                                    executorService.awaitTermination(500L, TimeUnit.MILLISECONDS);
                                } catch (InterruptedException unused3) {
                                    Thread.currentThread().interrupt();
                                }
                            }
                            if (thread2 != null) {
                                throw th;
                            }
                            try {
                                thread2.join(500L);
                                throw th;
                            } catch (InterruptedException unused4) {
                                Thread.currentThread().interrupt();
                                throw th;
                            }
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        this.u.b();
                        c();
                        executorService = this.p;
                        if (executorService != null) {
                            executorService.shutdownNow();
                            executorService.awaitTermination(500L, TimeUnit.MILLISECONDS);
                        }
                        if (thread2 != null) {
                            throw th;
                        }
                        thread2.join(500L);
                        throw th;
                    }
                } catch (InterruptedException unused5) {
                    Thread.currentThread().interrupt();
                    this.m.set(true);
                    this.u.b();
                    c();
                    executorService2 = this.p;
                    if (executorService2 != null) {
                        executorService2.shutdownNow();
                        executorService2.awaitTermination(500L, TimeUnit.MILLISECONDS);
                    }
                    if (thread2 == null) {
                        return;
                    }
                }
            } catch (IOException e3) {
                e = e3;
                thread = null;
                datagramSocket = this.o;
                this.o = null;
                if (datagramSocket != null) {
                    datagramSocket.close();
                }
                e.getMessage();
                thread2 = thread;
                if (m()) {
                    this.u.b();
                    c();
                    executorService6 = this.p;
                    if (executorService6 != null) {
                        executorService6.shutdownNow();
                        try {
                            executorService6.awaitTermination(500L, TimeUnit.MILLISECONDS);
                        } catch (InterruptedException unused6) {
                            Thread.currentThread().interrupt();
                        }
                    }
                    if (thread2 == null) {
                    }
                } else if (this.w != null) {
                    d(b);
                    this.u.b();
                    c();
                    executorService5 = this.p;
                    if (executorService5 != null) {
                        executorService5.shutdownNow();
                        try {
                            executorService5.awaitTermination(500L, TimeUnit.MILLISECONDS);
                        } catch (InterruptedException unused7) {
                            Thread.currentThread().interrupt();
                        }
                    }
                    if (thread2 == null) {
                    }
                } else {
                    l(this.b, b, false);
                    if (this.v) {
                        if (!m()) {
                            this.s = "retry";
                            this.n.get();
                            this.b.size();
                            b.a();
                            arrayList2 = new ArrayList();
                            arrayList3 = this.b;
                            size5 = arrayList3.size();
                            i8 = 0;
                            while (i8 < size5) {
                                Object obj = arrayList3.get(i8);
                                i8++;
                                str4 = (String) obj;
                                if (this.x.containsKey(str4)) {
                                    arrayList2.add(str4);
                                }
                            }
                            hashSet = new HashSet();
                            arrayListJ4 = j();
                            size6 = arrayListJ4.size();
                            i9 = 0;
                            while (i9 < size6) {
                                Object obj2 = arrayListJ4.get(i9);
                                i9++;
                                hashSet.add(((A) obj2).f0a);
                            }
                            arrayList2.sort(Comparator.comparingInt(new ToIntFunction() { // from class: a.w
                                @Override // java.util.function.ToIntFunction
                                public final int applyAsInt(Object obj3) {
                                    return !hashSet.contains((String) obj3) ? 1 : 0;
                                }
                            }));
                            l(arrayList2, b, true);
                        }
                        str3 = this.d;
                        if (str3 != null) {
                            h(str3);
                        }
                        if (this.o != null) {
                            Thread.sleep(250L);
                        }
                        boolean z4 = this.r;
                        if (!this.m.get()) {
                            z3 = true;
                        }
                        this.r = z4 | z3;
                        this.u.b();
                        c();
                        executorService4 = this.p;
                        if (executorService4 != null) {
                            executorService4.shutdownNow();
                            try {
                                executorService4.awaitTermination(500L, TimeUnit.MILLISECONDS);
                            } catch (InterruptedException unused8) {
                                Thread.currentThread().interrupt();
                            }
                        }
                        if (thread2 == null) {
                        }
                    } else {
                        i = 12;
                        if (!m()) {
                            ArrayList arrayList4 = new ArrayList();
                            arrayList = this.b;
                            size4 = arrayList.size();
                            i7 = 0;
                            while (i7 < size4) {
                                Object obj3 = arrayList.get(i7);
                                i7++;
                                str2 = (String) obj3;
                                if (!this.x.containsKey(str2)) {
                                }
                            }
                            this.s = "retry";
                            this.n.get();
                            this.b.size();
                            b.a();
                            l(arrayList4, b, true);
                        }
                        for (i2 = 0; i2 < 2; i2++) {
                            str = this.d;
                            if (str != null) {
                                h(str);
                            }
                            arrayListJ3 = j();
                            size3 = arrayListJ3.size();
                            i6 = 0;
                            while (i6 < size3) {
                                Object obj4 = arrayListJ3.get(i6);
                                i6++;
                                a4 = (A) obj4;
                                if (a4.c.equals("possible")) {
                                    h(a4.f0a);
                                }
                            }
                            if (i2 != 0) {
                            }
                        }
                        if (!m()) {
                            this.s = "identity";
                            this.n.get();
                            this.b.size();
                            b.a();
                            this.p = Executors.newFixedThreadPool(3);
                            arrayListJ2 = j();
                            size2 = arrayListJ2.size();
                            i4 = 0;
                            i5 = 0;
                            while (i5 < size2) {
                                Object obj5 = arrayListJ2.get(i5);
                                i5++;
                                a3 = (A) obj5;
                                if (a3.c.equals("possible")) {
                                    int i10 = i4 + 1;
                                    if (i4 < i) {
                                        this.p.submit(new RunnableC0045x(this, b, a3));
                                    }
                                    i4 = i10;
                                    i = 12;
                                }
                            }
                            this.p.shutdown();
                            while (!this.p.awaitTermination(150L, TimeUnit.MILLISECONDS)) {
                                if (m()) {
                                    c();
                                    this.p.shutdownNow();
                                    break;
                                }
                            }
                        }
                        if (!this.u.b.isEmpty()) {
                            this.s = "names";
                            this.n.get();
                            this.b.size();
                            b.a();
                            this.u.e = new C0047y(b);
                            arrayListJ = j();
                            this.p = Executors.newFixedThreadPool(8);
                            size = arrayListJ.size();
                            i3 = 0;
                            while (i3 < size) {
                                Object obj6 = arrayListJ.get(i3);
                                i3++;
                                a2 = (A) obj6;
                                if (m()) {
                                    break;
                                }
                                try {
                                    this.p.submit(new RunnableC0045x(this, a2, b));
                                } catch (RejectedExecutionException e4) {
                                    if (!this.m.get()) {
                                        throw e4;
                                    }
                                }
                            }
                            this.p.shutdown();
                            while (!this.p.awaitTermination(150L, TimeUnit.MILLISECONDS)) {
                                if (m()) {
                                    this.u.b();
                                    this.p.shutdownNow();
                                    break;
                                }
                            }
                        }
                        long jMin = Math.min(this.q, System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(this.j));
                        while (!m()) {
                            Thread.sleep(50L);
                        }
                        boolean z5 = this.r;
                        if (this.m.get()) {
                            z2 = false;
                        } else {
                            z2 = false;
                        }
                        this.r = z5 | z2;
                        this.u.b();
                        c();
                        executorService3 = this.p;
                        if (executorService3 != null) {
                            executorService3.shutdownNow();
                            try {
                                executorService3.awaitTermination(500L, TimeUnit.MILLISECONDS);
                            } catch (InterruptedException unused9) {
                                Thread.currentThread().interrupt();
                            }
                        }
                        if (thread2 == null) {
                        }
                    }
                }
                thread2.join(500L);
                return;
            } catch (SecurityException e5) {
                e = e5;
                thread = null;
                datagramSocket = this.o;
                this.o = null;
                if (datagramSocket != null) {
                    datagramSocket.close();
                }
                e.getMessage();
                thread2 = thread;
                if (m()) {
                    this.u.b();
                    c();
                    executorService6 = this.p;
                    if (executorService6 != null) {
                        executorService6.shutdownNow();
                        executorService6.awaitTermination(500L, TimeUnit.MILLISECONDS);
                    }
                    if (thread2 == null) {
                    }
                } else if (this.w != null) {
                    d(b);
                    this.u.b();
                    c();
                    executorService5 = this.p;
                    if (executorService5 != null) {
                        executorService5.shutdownNow();
                        executorService5.awaitTermination(500L, TimeUnit.MILLISECONDS);
                    }
                    if (thread2 == null) {
                    }
                } else {
                    l(this.b, b, false);
                    if (this.v) {
                        if (!m()) {
                            this.s = "retry";
                            this.n.get();
                            this.b.size();
                            b.a();
                            arrayList2 = new ArrayList();
                            arrayList3 = this.b;
                            size5 = arrayList3.size();
                            i8 = 0;
                            while (i8 < size5) {
                                Object obj7 = arrayList3.get(i8);
                                i8++;
                                str4 = (String) obj7;
                                if (this.x.containsKey(str4)) {
                                    arrayList2.add(str4);
                                }
                            }
                            hashSet = new HashSet();
                            arrayListJ4 = j();
                            size6 = arrayListJ4.size();
                            i9 = 0;
                            while (i9 < size6) {
                                Object obj8 = arrayListJ4.get(i9);
                                i9++;
                                hashSet.add(((A) obj8).f0a);
                            }
                            arrayList2.sort(Comparator.comparingInt(new ToIntFunction() { // from class: a.w
                                @Override // java.util.function.ToIntFunction
                                public final int applyAsInt(Object obj9) {
                                    return !hashSet.contains((String) obj9) ? 1 : 0;
                                }
                            }));
                            l(arrayList2, b, true);
                        }
                        str3 = this.d;
                        if (str3 != null) {
                            h(str3);
                        }
                        if (this.o != null) {
                            Thread.sleep(250L);
                        }
                        boolean z6 = this.r;
                        if (!this.m.get()) {
                            z3 = true;
                        }
                        this.r = z6 | z3;
                        this.u.b();
                        c();
                        executorService4 = this.p;
                        if (executorService4 != null) {
                            executorService4.shutdownNow();
                            executorService4.awaitTermination(500L, TimeUnit.MILLISECONDS);
                        }
                        if (thread2 == null) {
                        }
                    } else {
                        i = 12;
                        if (!m()) {
                            ArrayList arrayList5 = new ArrayList();
                            arrayList = this.b;
                            size4 = arrayList.size();
                            i7 = 0;
                            while (i7 < size4) {
                                Object obj9 = arrayList.get(i7);
                                i7++;
                                str2 = (String) obj9;
                                if (!this.x.containsKey(str2)) {
                                }
                            }
                            this.s = "retry";
                            this.n.get();
                            this.b.size();
                            b.a();
                            l(arrayList5, b, true);
                        }
                        while (i2 < 2) {
                            str = this.d;
                            if (str != null) {
                                h(str);
                            }
                            arrayListJ3 = j();
                            size3 = arrayListJ3.size();
                            i6 = 0;
                            while (i6 < size3) {
                                Object obj10 = arrayListJ3.get(i6);
                                i6++;
                                a4 = (A) obj10;
                                if (a4.c.equals("possible")) {
                                    h(a4.f0a);
                                }
                            }
                            if (i2 != 0) {
                            }
                        }
                        if (!m()) {
                            this.s = "identity";
                            this.n.get();
                            this.b.size();
                            b.a();
                            this.p = Executors.newFixedThreadPool(3);
                            arrayListJ2 = j();
                            size2 = arrayListJ2.size();
                            i4 = 0;
                            i5 = 0;
                            while (i5 < size2) {
                                Object obj11 = arrayListJ2.get(i5);
                                i5++;
                                a3 = (A) obj11;
                                if (a3.c.equals("possible")) {
                                    int i11 = i4 + 1;
                                    if (i4 < i) {
                                        this.p.submit(new RunnableC0045x(this, b, a3));
                                    }
                                    i4 = i11;
                                    i = 12;
                                }
                            }
                            this.p.shutdown();
                            while (!this.p.awaitTermination(150L, TimeUnit.MILLISECONDS)) {
                                if (m()) {
                                    c();
                                    this.p.shutdownNow();
                                    break;
                                }
                            }
                        }
                        if (!this.u.b.isEmpty()) {
                            this.s = "names";
                            this.n.get();
                            this.b.size();
                            b.a();
                            this.u.e = new C0047y(b);
                            arrayListJ = j();
                            this.p = Executors.newFixedThreadPool(8);
                            size = arrayListJ.size();
                            i3 = 0;
                            while (i3 < size) {
                                Object obj12 = arrayListJ.get(i3);
                                i3++;
                                a2 = (A) obj12;
                                if (m()) {
                                    break;
                                    break;
                                }
                                this.p.submit(new RunnableC0045x(this, a2, b));
                            }
                            this.p.shutdown();
                            while (!this.p.awaitTermination(150L, TimeUnit.MILLISECONDS)) {
                                if (m()) {
                                    this.u.b();
                                    this.p.shutdownNow();
                                    break;
                                }
                            }
                        }
                        long jMin2 = Math.min(this.q, System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(this.j));
                        while (!m()) {
                            Thread.sleep(50L);
                        }
                        boolean z7 = this.r;
                        if (this.m.get()) {
                            z2 = false;
                        } else {
                            z2 = false;
                        }
                        this.r = z7 | z2;
                        this.u.b();
                        c();
                        executorService3 = this.p;
                        if (executorService3 != null) {
                            executorService3.shutdownNow();
                            executorService3.awaitTermination(500L, TimeUnit.MILLISECONDS);
                        }
                        if (thread2 == null) {
                        }
                    }
                }
                thread2.join(500L);
                return;
            }
            thread2.join(500L);
            return;
        } catch (InterruptedException unused10) {
            Thread.currentThread().interrupt();
            return;
        }
        thread2 = thread;
        if (m()) {
            this.u.b();
            c();
            executorService6 = this.p;
            if (executorService6 != null) {
                executorService6.shutdownNow();
                executorService6.awaitTermination(500L, TimeUnit.MILLISECONDS);
            }
            if (thread2 == null) {
            }
        } else if (this.w != null) {
            d(b);
            this.u.b();
            c();
            executorService5 = this.p;
            if (executorService5 != null) {
                executorService5.shutdownNow();
                executorService5.awaitTermination(500L, TimeUnit.MILLISECONDS);
            }
            if (thread2 == null) {
            }
        } else {
            l(this.b, b, false);
            if (this.v) {
                if (!m() && !this.x.isEmpty()) {
                    this.s = "retry";
                    this.n.get();
                    this.b.size();
                    b.a();
                    arrayList2 = new ArrayList();
                    arrayList3 = this.b;
                    size5 = arrayList3.size();
                    i8 = 0;
                    while (i8 < size5) {
                        Object obj13 = arrayList3.get(i8);
                        i8++;
                        str4 = (String) obj13;
                        if (this.x.containsKey(str4)) {
                            arrayList2.add(str4);
                        }
                    }
                    hashSet = new HashSet();
                    arrayListJ4 = j();
                    size6 = arrayListJ4.size();
                    i9 = 0;
                    while (i9 < size6) {
                        Object obj14 = arrayListJ4.get(i9);
                        i9++;
                        hashSet.add(((A) obj14).f0a);
                    }
                    arrayList2.sort(Comparator.comparingInt(new ToIntFunction() { // from class: a.w
                        @Override // java.util.function.ToIntFunction
                        public final int applyAsInt(Object obj15) {
                            return !hashSet.contains((String) obj15) ? 1 : 0;
                        }
                    }));
                    l(arrayList2, b, true);
                }
                str3 = this.d;
                if (str3 != null) {
                    h(str3);
                }
                if (this.o != null && !m()) {
                    Thread.sleep(250L);
                }
                boolean z8 = this.r;
                if (!this.m.get() && (this.n.get() < this.b.size() || System.nanoTime() >= this.q)) {
                    z3 = true;
                }
                this.r = z8 | z3;
                this.u.b();
                c();
                executorService4 = this.p;
                if (executorService4 != null) {
                    executorService4.shutdownNow();
                    executorService4.awaitTermination(500L, TimeUnit.MILLISECONDS);
                }
                if (thread2 == null) {
                }
            } else {
                i = 12;
                if (!m() && !this.x.isEmpty()) {
                    ArrayList arrayList6 = new ArrayList();
                    arrayList = this.b;
                    size4 = arrayList.size();
                    i7 = 0;
                    while (i7 < size4) {
                        Object obj15 = arrayList.get(i7);
                        i7++;
                        str2 = (String) obj15;
                        if (!this.x.containsKey(str2) && arrayList6.size() < 12) {
                            arrayList6.add(str2);
                        }
                    }
                    this.s = "retry";
                    this.n.get();
                    this.b.size();
                    b.a();
                    l(arrayList6, b, true);
                }
                while (i2 < 2 && !m()) {
                    str = this.d;
                    if (str != null) {
                        h(str);
                    }
                    arrayListJ3 = j();
                    size3 = arrayListJ3.size();
                    i6 = 0;
                    while (i6 < size3) {
                        Object obj16 = arrayListJ3.get(i6);
                        i6++;
                        a4 = (A) obj16;
                        if (a4.c.equals("possible")) {
                            h(a4.f0a);
                        }
                    }
                    if (i2 != 0 && !m()) {
                        Thread.sleep(250L);
                    }
                }
                if (!m()) {
                    this.s = "identity";
                    this.n.get();
                    this.b.size();
                    b.a();
                    this.p = Executors.newFixedThreadPool(3);
                    arrayListJ2 = j();
                    size2 = arrayListJ2.size();
                    i4 = 0;
                    i5 = 0;
                    while (i5 < size2) {
                        Object obj17 = arrayListJ2.get(i5);
                        i5++;
                        a3 = (A) obj17;
                        if (a3.c.equals("possible")) {
                            int i12 = i4 + 1;
                            if (i4 < i && !m()) {
                                this.p.submit(new RunnableC0045x(this, b, a3));
                            }
                            i4 = i12;
                            i = 12;
                        }
                    }
                    this.p.shutdown();
                    while (!this.p.awaitTermination(150L, TimeUnit.MILLISECONDS)) {
                        if (m()) {
                            c();
                            this.p.shutdownNow();
                            break;
                        }
                    }
                }
                if (!this.u.b.isEmpty() && !m()) {
                    this.s = "names";
                    this.n.get();
                    this.b.size();
                    b.a();
                    this.u.e = new C0047y(b);
                    arrayListJ = j();
                    this.p = Executors.newFixedThreadPool(8);
                    size = arrayListJ.size();
                    i3 = 0;
                    while (i3 < size) {
                        Object obj18 = arrayListJ.get(i3);
                        i3++;
                        a2 = (A) obj18;
                        if (m()) {
                            break;
                            break;
                        }
                        this.p.submit(new RunnableC0045x(this, a2, b));
                    }
                    this.p.shutdown();
                    while (!this.p.awaitTermination(150L, TimeUnit.MILLISECONDS)) {
                        if (m()) {
                            this.u.b();
                            this.p.shutdownNow();
                            break;
                        }
                    }
                }
                long jMin3 = Math.min(this.q, System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(this.j));
                while (!m() && System.nanoTime() < jMin3) {
                    Thread.sleep(50L);
                }
                boolean z9 = this.r;
                if (this.m.get() || (this.n.get() >= this.b.size() && System.nanoTime() < this.q)) {
                    z2 = false;
                } else {
                    z2 = true;
                }
                this.r = z9 | z2;
                this.u.b();
                c();
                executorService3 = this.p;
                if (executorService3 != null) {
                    executorService3.shutdownNow();
                    executorService3.awaitTermination(500L, TimeUnit.MILLISECONDS);
                }
                if (thread2 == null) {
                }
            }
        }
    }

    public final void l(ArrayList arrayList, B b, boolean z2) {
        ExecutorService executorServiceNewFixedThreadPool = Executors.newFixedThreadPool(Math.min(24, Math.max(1, arrayList.size())));
        this.p = executorServiceNewFixedThreadPool;
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            Object obj = arrayList.get(i);
            i++;
            String str = (String) obj;
            if (m()) {
                break;
            }
            try {
                executorServiceNewFixedThreadPool.submit(new r(this, str, b, z2));
            } catch (RejectedExecutionException e) {
                if (!this.m.get()) {
                    throw e;
                }
            }
        }
        executorServiceNewFixedThreadPool.shutdown();
        while (!executorServiceNewFixedThreadPool.awaitTermination(150L, TimeUnit.MILLISECONDS)) {
            if (m()) {
                this.r = !this.m.get();
                executorServiceNewFixedThreadPool.shutdownNow();
                return;
            }
        }
    }

    public final boolean m() {
        if (this.m.get() || Thread.currentThread().isInterrupted()) {
            return true;
        }
        return this.q > 0 && System.nanoTime() >= this.q;
    }

    public D(ArrayList arrayList, String str, int i, int i2, int i3, int i4, int i5, I i6, C c) {
        this.k = new ConcurrentHashMap();
        this.l = Collections.newSetFromMap(new ConcurrentHashMap());
        this.m = new AtomicBoolean();
        this.n = new AtomicInteger();
        this.r = false;
        this.s = "addresses";
        this.t = new AtomicInteger();
        this.x = new ConcurrentHashMap();
        this.f4a = c;
        this.u = i6;
        this.b = new ArrayList(arrayList);
        this.c = new HashSet(arrayList);
        this.d = str;
        this.e = i;
        this.f = 48899;
        this.g = i2;
        this.h = i3;
        this.i = i4;
        this.j = i5;
    }
}
