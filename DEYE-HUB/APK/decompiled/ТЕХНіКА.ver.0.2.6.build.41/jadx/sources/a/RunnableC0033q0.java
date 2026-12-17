package a;

import java.util.ArrayList;
import java.util.Collections;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.q0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0033q0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f74a;
    public final /* synthetic */ C0040u0 b;
    public final /* synthetic */ String c;
    public final /* synthetic */ String d;
    public final /* synthetic */ String e;

    public /* synthetic */ RunnableC0033q0(int i, C0040u0 c0040u0, String str, String str2, String str3) {
        this.f74a = i;
        this.b = c0040u0;
        this.c = str;
        this.d = str2;
        this.e = str3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        C0008e c0008e;
        d1 d1Var;
        String str;
        switch (this.f74a) {
            case 0:
                C0040u0 c0040u0 = this.b;
                String str2 = this.c;
                String str3 = this.d;
                String str4 = this.e;
                MainActivity mainActivity = c0040u0.f81a;
                C0000a c0000a = mainActivity.O;
                if (str4 != null && str4.matches("[0-9]{1,16}") && mainActivity.i && mainActivity.h && !mainActivity.k && !mainActivity.l && c0000a != null && c0000a.b().equals(str2) && mainActivity.Q == c0000a && (c0008e = mainActivity.R) != null && c0008e.f48a.equals(str3)) {
                    B0 b0 = mainActivity.f;
                    if (!(b0 == null ? mainActivity.e : b0.c[0]).i(c0000a, str3, str4, null)) {
                        mainActivity.M(c0000a, str3, str4, Collections.EMPTY_MAP, true);
                    }
                    break;
                }
                break;
            default:
                MainActivity mainActivity2 = this.b.f81a;
                if (mainActivity2.h && mainActivity2.l && !mainActivity2.Q() && !mainActivity2.k && (d1Var = mainActivity2.z) != null && d1Var.h && (str = this.c) != null && mainActivity2.m.equals(this.d)) {
                    if (str.isEmpty() || M0.b(str) != null) {
                        ArrayList arrayListB = mainActivity2.z.b();
                        int size = arrayListB.size();
                        int i = 0;
                        while (i < size) {
                            Object obj = arrayListB.get(i);
                            i++;
                            if (((c1) obj).b.a()) {
                                break;
                            }
                        }
                        String str5 = this.e;
                        if (str5 != null && str5.matches("[0-9]{1,15}")) {
                            if (!mainActivity2.z.a(mainActivity2)) {
                                mainActivity2.m = str5;
                                mainActivity2.z();
                            } else {
                                mainActivity2.d.edit().putString("vpnLan", str).apply();
                                mainActivity2.o(Integer.toString(mainActivity2.G), str5, false);
                            }
                            break;
                        }
                    }
                }
                break;
        }
    }
}
