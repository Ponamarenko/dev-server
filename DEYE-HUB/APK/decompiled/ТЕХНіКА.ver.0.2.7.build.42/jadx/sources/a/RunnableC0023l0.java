package a;

import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.l0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0023l0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f67a;
    public final /* synthetic */ C0025m0 b;
    public final /* synthetic */ long c;
    public final /* synthetic */ String d;
    public final /* synthetic */ D e;
    public final /* synthetic */ E f;

    public /* synthetic */ RunnableC0023l0(C0025m0 c0025m0, long j, String str, D d, E e, int i) {
        this.f67a = i;
        this.b = c0025m0;
        this.c = j;
        this.d = str;
        this.e = d;
        this.f = e;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str;
        switch (this.f67a) {
            case 0:
                C0025m0 c0025m0 = this.b;
                long j = this.c;
                String str2 = this.d;
                D d = this.e;
                E e = this.f;
                if (c0025m0.f69a.p.d(j, str2)) {
                    MainActivity mainActivity = c0025m0.f69a;
                    if (mainActivity.h && mainActivity.v == d) {
                        c0025m0.f69a.u("scanning", "Перевіряю IP-адреси…", d, e);
                        break;
                    }
                }
                break;
            default:
                C0025m0 c0025m1 = this.b;
                long j2 = this.c;
                String str3 = this.d;
                D d2 = this.e;
                E e2 = this.f;
                if (c0025m1.f69a.p.d(j2, str3)) {
                    MainActivity mainActivity2 = c0025m1.f69a;
                    if (mainActivity2.h && mainActivity2.v == d2) {
                        MainActivity mainActivity3 = c0025m1.f69a;
                        if (d2.s.equals("retry")) {
                            str = "Повторно перевіряю порти…";
                        } else if (d2.s.equals("identity")) {
                            str = "Отримую SN із пакета логера…";
                        } else {
                            str = d2.s.equals("names") ? "Уточнюю назви пристроїв…" : "Перевіряю IP-адреси…";
                        }
                        mainActivity3.u("scanning", str, d2, e2);
                        break;
                    }
                }
                break;
        }
    }
}
