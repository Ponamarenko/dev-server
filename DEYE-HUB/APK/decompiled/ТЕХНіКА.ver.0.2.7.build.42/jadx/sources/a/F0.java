package a;

import java.util.concurrent.TimeUnit;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class F0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f9a;
    public final C0000a[] b;
    public final O0[] c = new O0[2];
    public final K0 d;
    public final boolean e;
    public final /* synthetic */ MainActivity f;

    public F0(MainActivity mainActivity, String str, C0000a c0000a, C0000a c0000a2, boolean z) {
        this.f = mainActivity;
        K0 k0 = new K0();
        k0.d = TimeUnit.SECONDS.toNanos(8L);
        this.d = k0;
        this.e = z;
        this.f9a = str;
        this.b = new C0000a[]{c0000a, c0000a2};
        for (int i = 0; i < 2; i++) {
            this.c[i] = new O0(new J(this, i), new I(this, this.b[i]));
        }
    }

    public final boolean a(int i, long j) {
        MainActivity mainActivity = this.f;
        return mainActivity.f == this && mainActivity.h && mainActivity.i && this.c[i].b(j, this.b[i]);
    }

    public final void b() {
        for (O0 o0 : this.c) {
            o0.k();
        }
        long jNanoTime = System.nanoTime();
        K0 k0 = this.d;
        if (k0.c) {
            k0.f17a = (Math.max(0L, jNanoTime - k0.b) / k0.d) + 1;
            k0.c = false;
        }
    }

    public final void c(JSONObject jSONObject, int i, long j) {
        MainActivity.H(jSONObject, "groupId", this.f9a);
        MainActivity.H(jSONObject, "member", Integer.valueOf(i));
        MainActivity.H(jSONObject, "cycle", Long.valueOf(j));
    }
}
