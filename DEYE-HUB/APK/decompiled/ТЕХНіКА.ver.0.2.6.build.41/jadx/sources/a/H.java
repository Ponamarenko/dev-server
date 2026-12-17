package a;

import android.os.Handler;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class H implements I0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10a;
    public final Object b;

    public /* synthetic */ H(Object obj, int i) {
        this.b = obj;
        this.f10a = i;
    }

    @Override // a.I0
    public void a(final long j, final C0000a c0000a, final C0008e c0008e, final LinkedHashMap linkedHashMap) {
        final long j2 = ((B0) this.b).c[this.f10a].u;
        Handler handler = ((B0) this.b).f.f92a;
        final int i = this.f10a;
        handler.post(new Runnable() { // from class: a.y0
            @Override // java.lang.Runnable
            public final void run() {
                B0 b0 = (B0) this.f89a.b;
                long j3 = j;
                int i2 = i;
                if (b0.a(i2, j3)) {
                    JSONObject jSONObject = new JSONObject();
                    long j4 = j2;
                    b0.c(jSONObject, i2, j4);
                    C0000a c0000a2 = c0000a;
                    MainActivity.G(jSONObject, "connection", MainActivity.m(c0000a2));
                    C0008e c0008e2 = c0008e;
                    MainActivity.G(jSONObject, "profile", c0008e2.f48a);
                    LinkedHashMap linkedHashMap2 = linkedHashMap;
                    MainActivity.G(jSONObject, "values", MainActivity.x(linkedHashMap2));
                    MainActivity mainActivity = b0.f;
                    mainActivity.r("onGroupEnergy", jSONObject);
                    if (i2 == 0) {
                        mainActivity.N(c0000a2, c0008e2, linkedHashMap2, b0.f2a, j4);
                    }
                }
            }
        });
    }

    @Override // a.I0
    public void d(final long j, final C0000a c0000a, final String str, final String str2, final Map map, final boolean z) {
        final int i = this.f10a;
        if (i == 0) {
            ((B0) this.b).f.f92a.post(new Runnable() { // from class: a.x0
                @Override // java.lang.Runnable
                public final void run() {
                    B0 b0 = (B0) this.f87a.b;
                    if (b0.a(i, j)) {
                        b0.f.M(c0000a, str, str2, map, z);
                    }
                }
            });
        }
    }

    @Override // a.I0
    public void e(final long j, final C0000a c0000a, boolean z) {
        if (z) {
            return;
        }
        Handler handler = ((B0) this.b).f.f92a;
        final int i = this.f10a;
        handler.post(new Runnable() { // from class: a.z0
            @Override // java.lang.Runnable
            public final void run() {
                B0 b0 = (B0) this.f91a.b;
                int i2 = i;
                if (b0.a(i2, j)) {
                    MainActivity.a(b0.f, c0000a, b0.f2a, i2);
                }
            }
        });
    }

    @Override // a.I0
    public void f(final long j, C0000a c0000a, final String str, final String str2) {
        final long j2 = ((B0) this.b).c[this.f10a].u;
        Handler handler = ((B0) this.b).f.f92a;
        final int i = this.f10a;
        handler.post(new Runnable() { // from class: a.w0
            @Override // java.lang.Runnable
            public final void run() {
                H h = this.f85a;
                B0 b0 = (B0) h.b;
                long j3 = j;
                int i2 = i;
                if (b0.a(i2, j3)) {
                    String str3 = str;
                    B0 b1 = (B0) h.b;
                    b1.getClass();
                    JSONObject jSONObject = new JSONObject();
                    b1.c(jSONObject, i2, j2);
                    MainActivity.G(jSONObject, "kind", str3);
                    MainActivity.G(jSONObject, "message", str2);
                    b1.f.r("onGroupStatus", jSONObject);
                }
            }
        });
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0072  */
    /* JADX WARN: Code duplicated, block: B:7:0x0036  */
    @Override // a.I0
    public void g(final long j, final C0000a c0000a, final Q0 q0, final O0 o0, final LinkedHashMap linkedHashMap, final long j2) {
        final boolean z;
        final boolean z2;
        final long j3 = ((B0) this.b).c[this.f10a].u;
        L0 l0 = ((B0) this.b).c[this.f10a];
        if (l0.s) {
            if (Math.max(0L, System.nanoTime() - l0.t) / l0.f15a == l0.u) {
                z = true;
            } else {
                z = false;
            }
        } else {
            z = false;
        }
        if (z) {
            z2 = true;
        } else {
            L0 l1 = ((B0) this.b).c[this.f10a];
            if (l1.s) {
                long jNanoTime = System.nanoTime();
                long j4 = l1.t;
                long j5 = l1.f15a;
                long j6 = (jNanoTime - j4) - (l1.u * j5);
                if (j6 >= 0 && j6 < Math.min(TimeUnit.SECONDS.toNanos(2L), j5 / 4) + j5) {
                    z2 = true;
                }
            }
            z2 = false;
        }
        Handler handler = ((B0) this.b).f.f92a;
        final int i = this.f10a;
        handler.post(new Runnable() { // from class: a.A0
            @Override // java.lang.Runnable
            public final void run() {
                B0 b0 = (B0) this.f1a.b;
                long j7 = j;
                int i2 = i;
                if (b0.a(i2, j7)) {
                    JSONObject jSONObjectB = MainActivity.b(c0000a, q0, o0, linkedHashMap, j2);
                    b0.c(jSONObjectB, i2, j3);
                    MainActivity.G(jSONObjectB, "inCycle", Boolean.valueOf(z));
                    MainActivity.G(jSONObjectB, "withinWindow", Boolean.valueOf(z2));
                    b0.f.r("onGroupTelemetry", jSONObjectB);
                }
            }
        });
    }
}
