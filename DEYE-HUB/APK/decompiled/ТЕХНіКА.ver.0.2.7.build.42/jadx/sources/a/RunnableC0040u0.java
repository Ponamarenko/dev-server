package a;

import java.util.ArrayList;
import java.util.Collections;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.u0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0040u0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f84a;
    public final /* synthetic */ C0048y0 b;
    public final /* synthetic */ String c;
    public final /* synthetic */ String d;
    public final /* synthetic */ String e;

    public /* synthetic */ RunnableC0040u0(int i, C0048y0 c0048y0, String str, String str2, String str3) {
        this.f84a = i;
        this.b = c0048y0;
        this.c = str;
        this.d = str2;
        this.e = str3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        C0008e c0008e;
        g1 g1Var;
        String str;
        switch (this.f84a) {
            case 0:
                C0048y0 c0048y0 = this.b;
                String str2 = this.c;
                String str3 = this.d;
                String str4 = this.e;
                MainActivity mainActivity = c0048y0.f92a;
                C0000a c0000a = mainActivity.O;
                if (str4 != null && str4.matches("[0-9]{1,16}") && mainActivity.i && mainActivity.h && !mainActivity.k && !mainActivity.l && c0000a != null && c0000a.b().equals(str2) && mainActivity.Q == c0000a && (c0008e = mainActivity.R) != null && c0008e.f48a.equals(str3)) {
                    F0 f0 = mainActivity.f;
                    if (!(f0 == null ? mainActivity.e : f0.c[0]).j(c0000a, str3, str4, null)) {
                        mainActivity.N(c0000a, str3, str4, Collections.EMPTY_MAP, true);
                    }
                    break;
                }
                break;
            default:
                MainActivity mainActivity2 = this.b.f92a;
                if (mainActivity2.h && mainActivity2.l && !mainActivity2.R() && !mainActivity2.k && (g1Var = mainActivity2.z) != null && g1Var.h && (str = this.c) != null && mainActivity2.m.equals(this.d)) {
                    if (str.isEmpty() || P0.b(str) != null) {
                        ArrayList arrayListB = mainActivity2.z.b();
                        int size = arrayListB.size();
                        int i = 0;
                        while (i < size) {
                            Object obj = arrayListB.get(i);
                            i++;
                            if (((f1) obj).b.a()) {
                                break;
                            }
                        }
                        String str5 = this.e;
                        if (str5 != null && str5.matches("[0-9]{1,15}")) {
                            if (!mainActivity2.z.a(mainActivity2)) {
                                mainActivity2.m = str5;
                                mainActivity2.A();
                            } else {
                                mainActivity2.d.edit().putString("vpnLan", str).apply();
                                mainActivity2.p(Integer.toString(mainActivity2.G), str5, false);
                            }
                            break;
                        }
                    }
                }
                break;
        }
    }
}
