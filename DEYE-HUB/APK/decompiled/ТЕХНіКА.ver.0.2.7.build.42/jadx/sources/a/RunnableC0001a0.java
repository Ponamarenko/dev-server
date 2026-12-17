package a;

import java.io.IOException;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.a0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0001a0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f39a;
    public final /* synthetic */ long b;
    public final /* synthetic */ Object c;
    public final /* synthetic */ Object d;
    public final /* synthetic */ Object e;

    public /* synthetic */ RunnableC0001a0(Object obj, long j, Object obj2, Object obj3, int i) {
        this.f39a = i;
        this.c = obj;
        this.b = j;
        this.d = obj2;
        this.e = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f39a) {
            case 0:
                MainActivity mainActivity = (MainActivity) this.c;
                long j = this.b;
                String str = (String) this.d;
                Exception exc = (Exception) this.e;
                if (mainActivity.p.d(j, str) && mainActivity.h) {
                    mainActivity.v = null;
                    mainActivity.u("error", ((exc instanceof IOException) && String.valueOf(exc.getMessage()).startsWith("VPN ")) ? exc.getMessage() : "Не вдалося завершити пошук. Повтори або введи IP вручну", null, null);
                    break;
                }
                break;
            case 1:
                C0015h0 c0015h0 = (C0015h0) this.c;
                long j2 = this.b;
                C0000a c0000a = (C0000a) this.d;
                G g = (G) this.e;
                if (((MainActivity) c0015h0.f58a).e.b(j2, c0000a) && ((MainActivity) c0015h0.f58a).O == c0000a) {
                    MainActivity mainActivity2 = (MainActivity) c0015h0.f58a;
                    if (mainActivity2.f == null && !mainActivity2.k && !mainActivity2.l) {
                        mainActivity2.K.d(1, c0000a.c, g);
                        break;
                    }
                }
                break;
            default:
                O0 o0 = (O0) this.c;
                long j3 = this.b;
                C0000a c0000a2 = (C0000a) this.d;
                if (o0.b(j3, c0000a2)) {
                    X0 x0 = (X0) this.e;
                    o0.i.a(j3, c0000a2, x0.i.f68a, x0.f());
                }
                break;
        }
    }
}
