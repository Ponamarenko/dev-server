package a;

import android.os.SystemClock;
import java.util.concurrent.atomic.AtomicLong;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.j0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0019j0 implements B {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicLong f61a = new AtomicLong();
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ d1 c;

    public C0019j0(MainActivity mainActivity, d1 d1Var) {
        this.b = mainActivity;
        this.c = d1Var;
    }

    @Override // a.B
    public final void a() {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        AtomicLong atomicLong = this.f61a;
        long j = atomicLong.get();
        if (jElapsedRealtime - j < 250 || !atomicLong.compareAndSet(j, jElapsedRealtime)) {
            return;
        }
        this.b.f92a.post(new T(this, this.c, 1));
    }

    @Override // a.B
    public final void b(int i, int i2) {
        this.f61a.set(0L);
        a();
    }
}
