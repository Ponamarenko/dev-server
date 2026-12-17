package a;

import android.os.SystemClock;
import java.util.concurrent.atomic.AtomicLong;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.n0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0027n0 implements B {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicLong f71a = new AtomicLong();
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ g1 c;

    public C0027n0(MainActivity mainActivity, g1 g1Var) {
        this.b = mainActivity;
        this.c = g1Var;
    }

    @Override // a.B
    public final void a() {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        AtomicLong atomicLong = this.f71a;
        long j = atomicLong.get();
        if (jElapsedRealtime - j < 250 || !atomicLong.compareAndSet(j, jElapsedRealtime)) {
            return;
        }
        this.b.f95a.post(new V(this, this.c, 1));
    }

    @Override // a.B
    public final void b(int i, int i2) {
        this.f71a.set(0L);
        a();
    }
}
