package a;

import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class F {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f8a;
    public int b;
    public long c;
    public int d;

    public final void a(int i) {
        this.b = i;
        this.c = System.nanoTime();
        this.d = 0;
    }

    public final G b(int i, Exception exc) {
        int iG;
        int i2;
        int i3 = this.f8a;
        int i4 = this.b;
        if (exc != null) {
            int i5 = this.d;
            if (i5 != 0) {
                i2 = i5;
            } else {
                iG = I.g(exc);
            }
            return new G(i, i3, i4, i2, Math.max(0L, TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - this.c)));
        }
        iG = 0;
        i2 = iG;
        return new G(i, i3, i4, i2, Math.max(0L, TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - this.c)));
    }
}
