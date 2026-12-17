package a;

import java.net.Inet4Address;
import java.net.InetAddress;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class E {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f6a;
    public final String b;
    public final String c;
    public final int d;
    public final int e;
    public final boolean f;
    public final long g;
    public final long h;
    public final long i;

    public E(InetAddress inetAddress, int i) {
        this.f6a = inetAddress.getHostAddress();
        this.e = i;
        int iMax = Math.max(22, i);
        this.d = iMax;
        this.f = iMax != i;
        long jH = h(inetAddress.getAddress());
        this.i = jH;
        long j = (4294967295 << (32 - iMax)) & 4294967295L;
        long j2 = jH & j;
        this.g = j2;
        long j3 = ((~j) & 4294967295L) | j2;
        this.h = j3;
        this.b = String.valueOf(b(j2)) + "/" + iMax;
        this.c = b(j3);
    }

    public static String b(long j) {
        return String.valueOf((j >>> 24) & 255) + "." + ((j >>> 16) & 255) + "." + ((j >>> 8) & 255) + "." + (j & 255);
    }

    public static E c(InetAddress inetAddress, int i) {
        if (!(inetAddress instanceof Inet4Address) || !inetAddress.isSiteLocalAddress() || i < 1 || i > 30) {
            throw new IllegalArgumentException("Потрібна приватна IPv4-підмережа Wi-Fi");
        }
        return new E(inetAddress, i);
    }

    public static E d(int i, int i2, int i3, int i4) {
        if (i != 0 && i3 != 0 && i4 >= 1 && i4 <= 30) {
            if (i2 != 0) {
                long jH = h(new byte[]{(byte) i2, (byte) (i2 >>> 8), (byte) (i2 >>> 16), (byte) (i2 >>> 24)});
                int iBitCount = Long.bitCount(jH);
                if (jH != (iBitCount == 0 ? 0L : (4294967295 << (32 - iBitCount)) & 4294967295L)) {
                    iBitCount = -1;
                }
                if (iBitCount != i4) {
                    return null;
                }
            }
            long jH2 = h(f(i).getAddress());
            long jH3 = h(f(i3).getAddress());
            long j = (4294967295 << (32 - i4)) & 4294967295L;
            if (jH3 != jH2 && (jH3 & j) == (jH2 & j)) {
                long j2 = ~j;
                long j3 = jH3 & j2;
                if (j3 != 0 && j3 != (j2 & 4294967295L)) {
                    try {
                        return c(f(i), i4);
                    } catch (IllegalArgumentException unused) {
                    }
                }
            }
        }
        return null;
    }

    public static InetAddress f(int i) {
        return InetAddress.getByAddress(new byte[]{(byte) i, (byte) (i >>> 8), (byte) (i >>> 16), (byte) (i >>> 24)});
    }

    public static long g(String str) {
        long j = 0;
        for (String str2 : str.split("\\.")) {
            j = (j << 8) | ((long) Integer.parseInt(str2));
        }
        return j;
    }

    public static long h(byte[] bArr) {
        long j = 0;
        for (byte b : bArr) {
            j = (j << 8) | (((long) b) & 255);
        }
        return j;
    }

    public final boolean a(String str) {
        long jG = g(str);
        return jG > this.g && jG < this.h && jG != this.i;
    }

    public final ArrayList e() {
        ArrayList arrayList = new ArrayList();
        long j = this.g;
        while (true) {
            j++;
            if (j >= this.h) {
                return arrayList;
            }
            if (j != this.i) {
                arrayList.add(b(j));
            }
        }
    }
}
