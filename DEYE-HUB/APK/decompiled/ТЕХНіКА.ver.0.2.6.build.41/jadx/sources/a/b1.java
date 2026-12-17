package a;

/* JADX INFO: loaded from: classes.dex */
public final class b1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f42a;
    public final long b;
    public final int c;
    public final boolean d;

    public b1(String str, int i, boolean z) {
        if (i < 0 || i > 32) {
            throw new IllegalArgumentException();
        }
        this.c = i;
        long j = (1 << (32 - i)) - 1;
        long jG = E.g(str) & (~j);
        this.f42a = jG;
        this.b = jG | j;
        this.d = z;
    }

    public static String a(long j) {
        return String.valueOf(j >>> 24) + "." + ((j >> 16) & 255) + "." + ((j >> 8) & 255) + "." + (j & 255);
    }

    public final boolean b() {
        return this.c >= 22 && C0000a.c(a(this.f42a)) && C0000a.c(a(this.b));
    }

    public final String toString() {
        return (this.d ? "+" : "-") + a(this.f42a) + "/" + this.c;
    }
}
