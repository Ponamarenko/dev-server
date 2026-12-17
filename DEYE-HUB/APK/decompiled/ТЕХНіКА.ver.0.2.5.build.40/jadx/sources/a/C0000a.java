package a;

import java.util.Arrays;

/* JADX INFO: renamed from: a.a, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0000a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f37a;
    public final String b;
    public final boolean c;
    public final long d;
    public final int e;
    public final int f;

    public C0000a(String str, String str2, int i, int i2, String str3, boolean z) {
        long j;
        if (!c(str)) {
            throw new IllegalArgumentException("Вкажи локальну IP-адресу логера");
        }
        if (z) {
            j = 0;
        } else {
            if (str2 == null || !str2.matches("[0-9]{1,10}")) {
                throw new IllegalArgumentException("Вкажи числовий SN логера");
            }
            j = Long.parseLong(str2);
            if (j < 1 || j > 4294967295L) {
                throw new IllegalArgumentException("SN логера має бути від 1 до 4294967295");
            }
        }
        if (i < 1 || i > 65535) {
            throw new IllegalArgumentException("Порт має бути від 1 до 65535");
        }
        if (i2 < 1 || i2 > 247) {
            throw new IllegalArgumentException("Unit ID має бути від 1 до 247");
        }
        if (!"auto".equals(str3) && !Arrays.asList("p1-0", "p1-1", "p1-2", "p3-0", "p3-1").contains(str3)) {
            throw new IllegalArgumentException("Невідомий профіль");
        }
        this.f37a = str;
        this.d = j;
        this.e = i;
        this.f = i2;
        this.b = str3;
        this.c = z;
    }

    public static boolean c(String str) {
        int i;
        if (str == null || !str.matches("(?:[0-9]{1,3}\\.){3}[0-9]{1,3}")) {
            return false;
        }
        String[] strArrSplit = str.split("\\.");
        int[] iArr = new int[4];
        for (int i2 = 0; i2 < 4; i2++) {
            if (strArrSplit[i2].length() > 1 && strArrSplit[i2].startsWith("0")) {
                return false;
            }
            int i3 = Integer.parseInt(strArrSplit[i2]);
            iArr[i2] = i3;
            if (i3 > 255) {
                return false;
            }
        }
        int i4 = iArr[0];
        return i4 == 10 || (i4 == 172 && (i = iArr[1]) >= 16 && i <= 31) || (i4 == 192 && iArr[1] == 168);
    }

    public final String a() {
        return String.valueOf(this.f37a) + ":" + this.e + "/" + b() + "/" + this.b;
    }

    public final String b() {
        return String.valueOf(d()) + ":" + this.f;
    }

    public final String d() {
        if (!this.c) {
            return Long.toString(this.d);
        }
        return "tcp:" + this.f37a + ":" + this.e;
    }
}
