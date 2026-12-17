package a;

import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.f0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0011f0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f47a;
    public final /* synthetic */ C0013g0 b;
    public final /* synthetic */ long c;
    public final /* synthetic */ String d;
    public final /* synthetic */ B e;
    public final /* synthetic */ C f;

    public /* synthetic */ RunnableC0011f0(C0013g0 c0013g0, long j, String str, B b, C c, int i) {
        this.f47a = i;
        this.b = c0013g0;
        this.c = j;
        this.d = str;
        this.e = b;
        this.f = c;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str;
        switch (this.f47a) {
            case 0:
                C0013g0 c0013g0 = this.b;
                long j = this.c;
                String str2 = this.d;
                B b = this.e;
                C c = this.f;
                if (c0013g0.f49a.p.d(j, str2)) {
                    MainActivity mainActivity = c0013g0.f49a;
                    if (mainActivity.h && mainActivity.v == b) {
                        c0013g0.f49a.p("scanning", "Перевіряю IP-адреси…", b, c);
                        break;
                    }
                }
                break;
            default:
                C0013g0 c0013g1 = this.b;
                long j2 = this.c;
                String str3 = this.d;
                B b2 = this.e;
                C c2 = this.f;
                if (c0013g1.f49a.p.d(j2, str3)) {
                    MainActivity mainActivity2 = c0013g1.f49a;
                    if (mainActivity2.h && mainActivity2.v == b2) {
                        MainActivity mainActivity3 = c0013g1.f49a;
                        if (b2.s.equals("retry")) {
                            str = "Повторно перевіряю порти…";
                        } else if (b2.s.equals("identity")) {
                            str = "Отримую SN із пакета логера…";
                        } else {
                            str = b2.s.equals("names") ? "Уточнюю назви пристроїв…" : "Перевіряю IP-адреси…";
                        }
                        mainActivity3.p("scanning", str, b2, c2);
                        break;
                    }
                }
                break;
        }
    }
}
