package a;

import java.io.Closeable;
import java.io.EOFException;
import java.io.IOException;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public final class U0 implements Closeable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final C0000a f27a;
    public final Socket b;
    public final E0 c;
    public int d;
    public long e;
    public O0 f;
    public Q0 g;
    public ArrayList h;
    public C0024m i;
    public List j = Collections.EMPTY_LIST;
    public S0 k;
    public boolean l;
    public int m;

    public U0(C0000a c0000a, Socket socket, E0 e0) {
        this.f27a = c0000a;
        this.b = socket;
        this.c = e0;
    }

    public static boolean b(S0 s0, int i) {
        int i2 = s0.f24a;
        return i2 <= i && i < i2 + s0.b;
    }

    public static boolean d(long j) {
        return j == 0 || j - System.nanoTime() >= 1650000000;
    }

    public final boolean a(int i, int i2) {
        if (this.g != null) {
            ArrayList arrayList = this.h;
            int size = arrayList.size();
            int i3 = 0;
            while (i3 < size) {
                Object obj = arrayList.get(i3);
                i3++;
                S0 s0 = (S0) obj;
                if (s0.f24a == i && s0.b == i2) {
                    return true;
                }
            }
            S0 s1 = this.k;
            if (s1 != null && s1.f24a == i && s1.b == i2) {
                return true;
            }
        } else if (i == 0 && i2 == 23) {
            return true;
        }
        return false;
    }

    public final void c() throws IOException {
        if (!this.l && this.c.getAsBoolean()) {
            Socket socket = this.b;
            if (!socket.isClosed() && socket.isConnected()) {
                int port = socket.getPort();
                C0000a c0000a = this.f27a;
                if (port != c0000a.e || !socket.getInetAddress().getHostAddress().equals(c0000a.f38a)) {
                    throw new IOException("Змінився пристрій сеансу");
                }
                return;
            }
        }
        throw new IOException("Cancelled");
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        try {
            this.b.close();
        } catch (IOException unused) {
        }
    }

    public final synchronized void e() {
        try {
            if (this.g != null) {
                throw new IOException("Сеанс уже визначено");
            }
            int[] iArrM = m(new S0(0, 23), 6000000000L);
            O0 o0K = AbstractC0028o.k(iArrM, this.f27a.b);
            String str = "auto".equals(this.f27a.b) ? o0K.c : this.f27a.b;
            if (str == null) {
                throw new R0("Тип пристрою не розпізнано. Обери сумісний профіль вручну");
            }
            Q0 q0G = AbstractC0028o.g(str);
            int i = o0K.f19a;
            if (i != (q0G.c ? 3 : 1)) {
                throw new R0("Фазність не відповідає профілю");
            }
            this.g = q0G;
            this.f = o0K;
            this.h = q0G.c(i, o0K.b);
            if (o0K.b == 0) {
                int i2 = o0K.f19a;
                TreeSet treeSet = new TreeSet();
                ((N0) q0G.d.get("pv")).a(treeSet, i2, 4);
                this.j = Q0.b(treeSet, 1);
            }
            String str2 = q0G.f22a;
            int i3 = o0K.f19a;
            int i4 = o0K.b;
            C0024m c0024m = new C0024m(new C0008e(str2, i3, i4 == 0 ? 4 : i4, AbstractC0030p.a(iArrM), o0K.d, AbstractC0028o.C(iArrM), o0K.b > 0));
            this.i = c0024m;
            c0024m.a(0, iArrM, System.currentTimeMillis());
        } catch (Throwable th) {
            throw th;
        }
    }

    public final LinkedHashMap f() {
        C0026n c0026nN;
        C0026n c0026nN2;
        C0024m c0024m = this.i;
        long jCurrentTimeMillis = System.currentTimeMillis();
        c0024m.getClass();
        HashMap map = new HashMap();
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        C0008e c0008e = c0024m.f65a;
        for (C0012g c0012g : c0008e.d.values()) {
            if (!c0012g.f54a.containsKey("enabled_lookup") && !c0012g.f54a.containsKey("validation") && (c0026nN2 = c0024m.n(c0012g, map, jCurrentTimeMillis)) != null) {
                Object obj = c0026nN2.f67a;
                String str = c0012g.b;
                map.put(str, obj);
                linkedHashMap.put(str, c0026nN2);
            }
        }
        for (C0012g c0012g2 : c0008e.d.values()) {
            if (!linkedHashMap.containsKey(c0012g2.b) && (c0026nN = c0024m.n(c0012g2, map, jCurrentTimeMillis)) != null) {
                Object obj2 = c0026nN.f67a;
                String str2 = c0012g2.b;
                map.put(str2, obj2);
                linkedHashMap.put(str2, c0026nN);
            }
        }
        return linkedHashMap;
    }

    public final synchronized LinkedHashMap g() {
        LinkedHashMap linkedHashMapA;
        try {
            if (this.l) {
                throw new IOException("Discard incomplete PV stream");
            }
            if (this.g == null || this.h == null) {
                throw new IOException("Спочатку визнач профіль");
            }
            C0024m c0024m = this.i;
            c0024m.f.clear();
            c0024m.j.clear();
            HashMap map = new HashMap();
            int i = 0;
            if (this.g.c) {
                ArrayList arrayList = new ArrayList();
                ArrayList arrayList2 = new ArrayList();
                ArrayList arrayList3 = new ArrayList();
                ArrayList arrayList4 = this.h;
                int size = arrayList4.size();
                int i2 = 0;
                while (i2 < size) {
                    Object obj = arrayList4.get(i2);
                    i2++;
                    S0 s0 = (S0) obj;
                    if (b(s0, 690) || b(s0, 699)) {
                        arrayList.add(s0);
                    } else if (b(s0, 625) || b(s0, 643)) {
                        arrayList2.add(s0);
                    } else {
                        int i3 = s0.f24a;
                        if ((i3 != 672 || s0.b > 4) && (i3 != 727 || s0.b > 4)) {
                            l(s0, map);
                        } else {
                            arrayList3.add(s0);
                        }
                    }
                }
                int size2 = arrayList.size();
                int i4 = 0;
                while (i4 < size2) {
                    Object obj2 = arrayList.get(i4);
                    i4++;
                    l((S0) obj2, map);
                }
                for (int i5 = 0; i5 < 3; i5++) {
                    int iIntValue = ((Integer) map.get(690)).intValue();
                    int iIntValue2 = ((Integer) map.get(699)).intValue();
                    int size3 = arrayList2.size();
                    int i6 = 0;
                    while (i6 < size3) {
                        Object obj3 = arrayList2.get(i6);
                        i6++;
                        l((S0) obj3, map);
                    }
                    int size4 = arrayList.size();
                    int i7 = 0;
                    while (i7 < size4) {
                        Object obj4 = arrayList.get(i7);
                        i7++;
                        l((S0) obj4, map);
                    }
                    if (iIntValue == ((Integer) map.get(690)).intValue() && iIntValue2 == ((Integer) map.get(699)).intValue()) {
                        break;
                    }
                    if (i5 == 2) {
                        throw new P0("Unstable GRID/LOAD");
                    }
                }
                int size5 = arrayList3.size();
                int i8 = 0;
                while (i8 < size5) {
                    Object obj5 = arrayList3.get(i8);
                    i8++;
                    S0 s1 = (S0) obj5;
                    try {
                        int[] iArrM = m(s1, 1500000000L);
                        for (int i9 = 0; i9 < iArrM.length; i9++) {
                            map.put(Integer.valueOf(s1.f24a + i9), Integer.valueOf(iArrM[i9]));
                        }
                    } catch (Z0 e) {
                        int i10 = e.f37a;
                        if (i10 != 2 && i10 != 3 && i10 != 6) {
                            throw e;
                        }
                        this.i.o(s1);
                    } catch (EOFException | SocketTimeoutException unused) {
                        this.i.o(s1);
                        this.l = true;
                        close();
                    }
                }
            } else {
                ArrayList arrayList5 = this.h;
                int size6 = arrayList5.size();
                while (i < size6) {
                    Object obj6 = arrayList5.get(i);
                    i++;
                    l((S0) obj6, map);
                }
            }
            if (!this.c.getAsBoolean()) {
                throw new IOException("Cancelled");
            }
            this.i.b(map, System.currentTimeMillis());
            Q0 q0 = this.g;
            O0 o0 = this.f;
            linkedHashMapA = q0.a(map, o0.f19a, o0.b);
            this.i.i(linkedHashMapA, System.currentTimeMillis());
        } catch (Throwable th) {
            throw th;
        }
        return linkedHashMapA;
    }

    public final synchronized void h(String[] strArr, C0016i c0016i, Y y, long j) {
        ArrayList arrayList;
        try {
            ArrayList arrayListK = this.i.k(c0016i, System.currentTimeMillis());
            int size = arrayListK.size();
            int i = 0;
            while (i < size) {
                Object obj = arrayListK.get(i);
                i++;
                S0 s0 = (S0) obj;
                if (!d(j)) {
                    break;
                } else {
                    k(s0, c0016i);
                }
            }
            if (this.c.getAsBoolean()) {
                y.run();
            }
            if (d(j)) {
                ArrayList arrayList2 = new ArrayList();
                ArrayList arrayList3 = new ArrayList();
                ArrayList arrayListL = this.i.l(strArr, c0016i, System.currentTimeMillis());
                int size2 = arrayListL.size();
                int i2 = 0;
                while (i2 < size2) {
                    Object obj2 = arrayListL.get(i2);
                    i2++;
                    S0 s1 = (S0) obj2;
                    C0024m c0024m = this.i;
                    c0024m.getClass();
                    int i3 = 0;
                    while (true) {
                        if (i3 >= s1.b) {
                            arrayList = arrayList3;
                            break;
                        } else {
                            if (c0024m.k.contains(Integer.valueOf(s1.f24a + i3))) {
                                arrayList = arrayList2;
                                break;
                            }
                            i3++;
                        }
                    }
                    arrayList.add(s1);
                }
                if (!arrayList2.isEmpty()) {
                    try {
                        int size3 = arrayList2.size();
                        int i4 = 0;
                        while (i4 < size3) {
                            Object obj3 = arrayList2.get(i4);
                            i4++;
                            S0 s2 = (S0) obj3;
                            if (!d(j)) {
                                break;
                            }
                            k(s2, c0016i);
                            if (((Long) c0016i.getOrDefault(Integer.valueOf(s2.f24a), 0L)).longValue() > System.currentTimeMillis()) {
                                break;
                            }
                        }
                        this.i.f();
                    } catch (Throwable th) {
                        this.i.f();
                        throw th;
                    }
                }
                int i5 = 0;
                while (i5 < arrayList3.size() && ((S0) arrayList3.get(i5)).f24a < this.m) {
                    i5++;
                }
                for (int i6 = 0; i6 < arrayList3.size(); i6++) {
                    S0 s3 = (S0) arrayList3.get((i5 + i6) % arrayList3.size());
                    if (!d(j)) {
                        this.m = s3.f24a;
                        return;
                    }
                    k(s3, c0016i);
                }
                this.m = 0;
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public final synchronized Double i(C0016i c0016i) {
        if (this.j.isEmpty()) {
            return null;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        Iterator it = this.j.iterator();
        while (it.hasNext()) {
            if (((Long) c0016i.getOrDefault(Integer.valueOf(((S0) it.next()).f24a), 0L)).longValue() > jCurrentTimeMillis) {
                return null;
            }
        }
        HashMap map = new HashMap();
        for (S0 s0 : this.j) {
            this.k = s0;
            try {
                try {
                    int[] iArrM = m(s0, 1500000000L);
                    for (int i = 0; i < iArrM.length; i++) {
                        if (iArrM[i] == 65535) {
                            this.i.o(s0);
                            this.k = null;
                            return null;
                        }
                        map.put(Integer.valueOf(s0.f24a + i), Integer.valueOf(iArrM[i]));
                    }
                    this.k = null;
                } catch (Throwable th) {
                    this.k = null;
                    throw th;
                }
            } catch (Z0 unused) {
                C0024m.c(c0016i, s0, jCurrentTimeMillis);
                this.k = null;
                return null;
            } catch (IOException e) {
                C0024m.c(c0016i, s0, jCurrentTimeMillis);
                throw e;
            }
        }
        try {
            Q0 q0 = this.g;
            Double dB = ((N0) q0.d.get("pv")).b(map, this.f.f19a, 4);
            if (dB != null) {
                this.i.b(map, System.currentTimeMillis());
            }
            return dB;
        } catch (P0 unused2) {
            return null;
        }
    }

    public final synchronized boolean j(C0014h c0014h, C0016i c0016i) {
        int i;
        S0 s0M = this.i.m(c0014h, c0016i, System.currentTimeMillis());
        if (s0M == null) {
            return false;
        }
        this.k = s0M;
        try {
            try {
                this.i.a(s0M.f24a, m(s0M, 1500000000L), System.currentTimeMillis());
                c0014h.c(s0M);
            } catch (Z0 e) {
                int i2 = e.f37a;
                if ((i2 == 2 || i2 == 3) && (i = s0M.b) >= 2) {
                    int i3 = i / 2;
                    HashMap map = (HashMap) c0014h.d;
                    int i4 = s0M.f24a;
                    map.put(Integer.valueOf(i4), Integer.valueOf(i3));
                    map.put(Integer.valueOf(i4 + i3), Integer.valueOf(s0M.b - i3));
                } else {
                    c0014h.c(s0M);
                }
            } catch (IOException e2) {
                c0014h.c(s0M);
                C0024m.c(c0016i, s0M, System.currentTimeMillis());
                throw e2;
            }
            this.k = null;
            return true;
        } catch (Throwable th) {
            this.k = null;
            throw th;
        }
    }

    public final void k(S0 s0, C0016i c0016i) {
        this.k = s0;
        try {
            try {
                this.i.a(s0.f24a, m(s0, 1500000000L), System.currentTimeMillis());
                if (c0016i != null) {
                    c0016i.a(s0);
                }
                this.k = null;
            } catch (Z0 unused) {
                this.i.o(s0);
                C0024m.c(c0016i, s0, System.currentTimeMillis());
                this.k = null;
            } catch (IOException e) {
                this.i.o(s0);
                if (this.c.getAsBoolean()) {
                    C0024m.c(c0016i, s0, System.currentTimeMillis());
                }
                throw e;
            }
        } catch (Throwable th) {
            this.k = null;
            throw th;
        }
    }

    public final void l(S0 s0, HashMap map) throws IOException {
        int[] iArrM = m(s0, 6000000000L);
        for (int i = 0; i < iArrM.length; i++) {
            map.put(Integer.valueOf(s0.f24a + i), Integer.valueOf(iArrM[i]));
        }
    }

    public final int[] m(S0 s0, long j) throws IOException {
        int i;
        byte[] bArr;
        int i2;
        byte[] bArrU;
        long j2;
        int i3;
        int i4;
        char c;
        byte b;
        int i5;
        S0 s1 = s0;
        int i6 = this.d + 1;
        this.d = i6;
        C0000a c0000a = this.f27a;
        boolean z = c0000a.c;
        int i7 = i6 & (z ? 65535 : 255);
        int i8 = c0000a.f;
        long j3 = c0000a.d;
        char c2 = 26;
        int i9 = 27;
        if (!z) {
            int i10 = s1.f24a;
            if (j3 < 1 || j3 > 4294967295L || i8 < 1 || i8 > 247 || i10 < 0 || i10 > 65535 || (i = s1.b) < 1 || i > 125 || i10 + i > 65536) {
                throw new IllegalArgumentException("Invalid read parameters");
            }
            byte[] bArr2 = new byte[36];
            bArr2[0] = -91;
            bArr2[1] = 23;
            bArr2[3] = 16;
            bArr2[4] = 69;
            bArr2[5] = (byte) i7;
            AbstractC0028o.n(7, j3, bArr2);
            bArr2[11] = 2;
            bArr2[26] = (byte) i8;
            bArr2[27] = 3;
            bArr2[28] = (byte) (i10 >>> 8);
            bArr2[29] = (byte) i10;
            bArr2[30] = (byte) (i >>> 8);
            bArr2[31] = (byte) i;
            int iF = AbstractC0028o.f(bArr2, 26, 6);
            bArr2[32] = (byte) iF;
            bArr2[33] = (byte) (iF >>> 8);
            bArr2[34] = (byte) AbstractC0028o.d(bArr2);
            bArr2[35] = 21;
            bArr = bArr2;
        } else {
            if (i8 < 1 || i8 > 247) {
                throw new IllegalArgumentException("Invalid unit");
            }
            int i11 = s1.f24a;
            int i12 = s1.b;
            bArr = new byte[]{(byte) (i7 >>> 8), (byte) i7, 0, 0, 0, 6, (byte) i8, 3, (byte) (i11 >>> 8), (byte) i11, (byte) (i12 >>> 8), (byte) i12};
        }
        long jNanoTime = (this.e + 100000000) - System.nanoTime();
        if (this.e != 0 && jNanoTime > 0) {
            try {
                Thread.sleep(jNanoTime / 1000000, (int) (jNanoTime % 1000000));
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                throw new IOException("Cancelled", e);
            }
        }
        c();
        boolean z2 = c0000a.c;
        if (z2) {
            if (bArr.length == 12 && (bArr[7] & 255) == 3 && a(AbstractC0028o.A(bArr, 8), AbstractC0028o.A(bArr, 10))) {
                i2 = 0;
                if (AbstractC0028o.A(bArr, 0) == i7 && AbstractC0028o.A(bArr, 2) == 0 && AbstractC0028o.A(bArr, 4) == 6 && (bArr[6] & 255) == i8) {
                }
            }
            throw new IOException("Запит не входить до плану читання");
        }
        i2 = 0;
        if ((bArr[27] & 255) != 3 || !a(AbstractC0028o.A(bArr, 28), AbstractC0028o.A(bArr, 30)) || (bArr[26] & 255) != i8 || AbstractC0028o.m(bArr) != j3 || (bArr[5] & 255) != (i7 & 255) || AbstractC0028o.f(bArr, 26, 8) != 0) {
            throw new IOException("Запит не входить до плану читання");
        }
        c();
        Socket socket = this.b;
        socket.getOutputStream().write(bArr);
        socket.getOutputStream().flush();
        this.e = System.nanoTime();
        long jNanoTime2 = System.nanoTime() + j;
        int soTimeout = socket.getSoTimeout();
        try {
            if (z2) {
                int[] iArrV = AbstractC0028o.v(new Y0(socket, jNanoTime2, soTimeout), i7, i8, s1.b);
                c();
                try {
                    socket.setSoTimeout(soTimeout);
                } catch (IOException unused) {
                }
                return iArrV;
            }
            int i13 = 16;
            while (true) {
                if (i2 >= i13 || !this.c.getAsBoolean()) {
                    throw new IOException("No matching V5 response");
                }
                bArrU = AbstractC0028o.u(new Y0(socket, jNanoTime2, soTimeout));
                c();
                long jM = AbstractC0028o.m(bArrU);
                long j4 = j3;
                long j5 = c0000a.d;
                if (jM != j5) {
                    throw new T0("SN відповіді не збігається зі SN логера");
                }
                long j6 = jNanoTime2;
                byte[] bArrE = AbstractC0028o.e(bArrU, j5, i7, System.currentTimeMillis() / 1000);
                if (bArrE != null) {
                    c();
                    socket.getOutputStream().write(bArrE);
                    socket.getOutputStream().flush();
                } else {
                    if (AbstractC0028o.p(i7, j4, bArrU)) {
                        j2 = c0000a.d;
                        i3 = c0000a.f;
                        i4 = s1.b;
                        c = c2;
                        int i14 = i9;
                        if (bArrU.length <= i14) {
                            break;
                        }
                        i9 = i14;
                        if ((bArrU[c] & 255) != 3 || (i5 = (b = bArrU[i9]) & 255) == i4 * 2) {
                            break;
                            break;
                        }
                        if (i5 < 2 || i5 > 250 || (b & 1) != 0) {
                            throw new IOException("Invalid Modbus register count");
                        }
                        AbstractC0028o.w(bArrU, j2, i7, i3, i5 / 2);
                    }
                    i2++;
                    s1 = s0;
                    j3 = j4;
                    jNanoTime2 = j6;
                    c2 = c;
                    i13 = 16;
                }
                c = c2;
                i2++;
                s1 = s0;
                j3 = j4;
                jNanoTime2 = j6;
                c2 = c;
                i13 = 16;
            }
            int[] iArrW = AbstractC0028o.w(bArrU, j2, i7, i3, i4);
            try {
                socket.setSoTimeout(soTimeout);
            } catch (IOException unused2) {
            }
            return iArrW;
        } catch (Throwable th) {
            try {
                socket.setSoTimeout(soTimeout);
            } catch (IOException unused3) {
            }
            throw th;
        }
    }
}
