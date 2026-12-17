package a;

import java.io.IOException;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class Y implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f34a;
    public final /* synthetic */ long b;
    public final /* synthetic */ Object c;
    public final /* synthetic */ Object d;
    public final /* synthetic */ Object e;

    public /* synthetic */ Y(Object obj, long j, Object obj2, Object obj3, int i) {
        this.f34a = i;
        this.c = obj;
        this.b = j;
        this.d = obj2;
        this.e = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f34a) {
            case 0:
                MainActivity mainActivity = (MainActivity) this.c;
                long j = this.b;
                String str = (String) this.d;
                Exception exc = (Exception) this.e;
                if (mainActivity.p.d(j, str) && mainActivity.h) {
                    mainActivity.v = null;
                    mainActivity.t("error", ((exc instanceof IOException) && String.valueOf(exc.getMessage()).startsWith("VPN ")) ? exc.getMessage() : "Не вдалося завершити пошук. Повтори або введи IP вручну", null, null);
                    break;
                }
                break;
            default:
                L0 l0 = (L0) this.c;
                long j2 = this.b;
                C0000a c0000a = (C0000a) this.d;
                if (l0.b(j2, c0000a)) {
                    U0 u0 = (U0) this.e;
                    l0.e.a(j2, c0000a, u0.i.f65a, u0.f());
                }
                break;
        }
    }
}
