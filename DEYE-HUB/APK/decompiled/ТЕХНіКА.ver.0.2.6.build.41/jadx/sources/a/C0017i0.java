package a;

import android.os.SystemClock;
import java.util.concurrent.atomic.AtomicLong;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.i0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0017i0 implements B {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MainActivity f59a;
    public final /* synthetic */ AtomicLong b;
    public final /* synthetic */ long c;
    public final /* synthetic */ String d;
    public final /* synthetic */ D e;
    public final /* synthetic */ E f;

    public C0017i0(MainActivity mainActivity, AtomicLong atomicLong, long j, String str, D d, E e) {
        this.f59a = mainActivity;
        this.b = atomicLong;
        this.c = j;
        this.d = str;
        this.e = d;
        this.f = e;
    }

    @Override // a.B
    public final void a() {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        AtomicLong atomicLong = this.b;
        long j = atomicLong.get();
        if (jElapsedRealtime - j < 250 || !atomicLong.compareAndSet(j, jElapsedRealtime)) {
            return;
        }
        this.f59a.f92a.post(new RunnableC0015h0(this, this.c, this.d, this.e, this.f, 1));
    }

    @Override // a.B
    public final void b(int i, int i2) {
        this.b.set(SystemClock.elapsedRealtime());
        this.f59a.f92a.post(new RunnableC0015h0(this, this.c, this.d, this.e, this.f, 0));
    }
}
