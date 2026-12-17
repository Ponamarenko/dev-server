package a;

import java.io.IOException;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class W implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32a;
    public final /* synthetic */ long b;
    public final /* synthetic */ Object c;
    public final /* synthetic */ Object d;
    public final /* synthetic */ Object e;

    public /* synthetic */ W(Object obj, long j, Object obj2, Object obj3, int i) {
        this.f32a = i;
        this.c = obj;
        this.b = j;
        this.d = obj2;
        this.e = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f32a) {
            case 0:
                MainActivity mainActivity = (MainActivity) this.c;
                long j = this.b;
                String str = (String) this.d;
                Exception exc = (Exception) this.e;
                if (mainActivity.p.d(j, str) && mainActivity.h) {
                    mainActivity.v = null;
                    mainActivity.p("error", ((exc instanceof IOException) && String.valueOf(exc.getMessage()).startsWith("VPN ")) ? exc.getMessage() : "Не вдалося завершити пошук. Повтори або введи IP вручну", null, null);
                    break;
                }
                break;
            default:
                H0 h0 = (H0) this.c;
                long j2 = this.b;
                C0000a c0000a = (C0000a) this.d;
                if (h0.b(j2, c0000a)) {
                    Q0 q0 = (Q0) this.e;
                    h0.e.a(j2, c0000a, q0.i.f59a, q0.f());
                }
                break;
        }
    }
}
