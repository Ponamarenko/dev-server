package a;

import android.os.SystemClock;
import java.util.concurrent.atomic.AtomicLong;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.g0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0013g0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MainActivity f49a;
    public final /* synthetic */ AtomicLong b;
    public final /* synthetic */ long c;
    public final /* synthetic */ String d;
    public final /* synthetic */ B e;
    public final /* synthetic */ C f;

    public C0013g0(MainActivity mainActivity, AtomicLong atomicLong, long j, String str, B b, C c) {
        this.f49a = mainActivity;
        this.b = atomicLong;
        this.c = j;
        this.d = str;
        this.e = b;
        this.f = c;
    }

    public final void a() {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        AtomicLong atomicLong = this.b;
        long j = atomicLong.get();
        if (jElapsedRealtime - j < 250 || !atomicLong.compareAndSet(j, jElapsedRealtime)) {
            return;
        }
        this.f49a.f85a.post(new RunnableC0011f0(this, this.c, this.d, this.e, this.f, 1));
    }

    public final void b() {
        this.b.set(SystemClock.elapsedRealtime());
        this.f49a.f85a.post(new RunnableC0011f0(this, this.c, this.d, this.e, this.f, 0));
    }
}
