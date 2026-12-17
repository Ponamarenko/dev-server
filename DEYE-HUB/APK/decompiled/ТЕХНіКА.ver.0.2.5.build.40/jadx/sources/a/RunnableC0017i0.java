package a;

import android.content.Intent;
import android.net.ConnectivityManager;
import android.net.Uri;
import android.os.Build;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.i0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0017i0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f53a;
    public final /* synthetic */ Object b;

    public /* synthetic */ RunnableC0017i0(Object obj, int i) {
        this.f53a = i;
        this.b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i = 0;
        switch (this.f53a) {
            case 0:
                C0034r0 c0034r0 = (C0034r0) this.b;
                int i2 = MainActivity.Q;
                MainActivity mainActivity = c0034r0.f70a;
                if (!mainActivity.L() && mainActivity.f != null) {
                    mainActivity.i();
                    mainActivity.h(true);
                    break;
                }
                break;
            case 1:
                MainActivity mainActivity2 = ((C0034r0) this.b).f70a;
                if (mainActivity2.h) {
                    mainActivity2.startActivity(new Intent("android.settings.WIFI_SETTINGS"));
                }
                break;
            case 2:
                MainActivity mainActivity3 = ((C0034r0) this.b).f70a;
                if (!mainActivity3.i) {
                    mainActivity3.i = true;
                    JSONObject jSONObject = new JSONObject();
                    C0000a c0000a = mainActivity3.G.f6a;
                    MainActivity.B(jSONObject, "connection", c0000a != null ? MainActivity.j(c0000a) : null);
                    MainActivity.B(jSONObject, "connections", MainActivity.F(mainActivity3.G));
                    MainActivity.B(jSONObject, "language", "uk".equals(mainActivity3.getResources().getConfiguration().getLocales().get(0).getLanguage()) ? "uk" : "en");
                    MainActivity.B(jSONObject, "freshLanguage", Boolean.valueOf(mainActivity3.d.getBoolean("install022.english", false)));
                    MainActivity.B(jSONObject, "display", mainActivity3.n());
                    mainActivity3.o("onReady", jSONObject);
                    JSONObject jSONObject2 = mainActivity3.c;
                    if (jSONObject2 != null) {
                        mainActivity3.o("onSystemInsets", jSONObject2);
                    }
                    mainActivity3.P();
                    mainActivity3.f();
                    break;
                }
                break;
            case 3:
                C0034r0 c0034r1 = (C0034r0) this.b;
                c0034r1.getClass();
                int i3 = MainActivity.Q;
                MainActivity mainActivity4 = c0034r1.f70a;
                if (!mainActivity4.L()) {
                    mainActivity4.h(true);
                }
                break;
            case 4:
                MainActivity mainActivity5 = ((C0034r0) this.b).f70a;
                if (!mainActivity5.l) {
                    I0 i0 = mainActivity5.g;
                    i0.b = null;
                    i0.c = new String[0];
                    if (mainActivity5.f == null) {
                        mainActivity5.e.j();
                        mainActivity5.j = false;
                        mainActivity5.J("permission-denied", "Доступ не надано. Повтори підключення, коли будеш готовий");
                        mainActivity5.o.c();
                    } else {
                        MainActivity.b(mainActivity5);
                    }
                } else {
                    mainActivity5.h(false);
                    mainActivity5.p("permission-denied", "Доступ не надано. Повтори пошук", null, null);
                }
                break;
            case 5:
                final MainActivity mainActivity6 = ((C0034r0) this.b).f70a;
                if (!mainActivity6.k && mainActivity6.h) {
                    if (mainActivity6.l || mainActivity6.M != null) {
                        int i4 = Build.VERSION.SDK_INT;
                        if (i4 >= 37 && mainActivity6.d.getBoolean("lanAsked", false) && !mainActivity6.q() && !mainActivity6.shouldShowRequestPermissionRationale("android.permission.ACCESS_LOCAL_NETWORK")) {
                            mainActivity6.J("permission-settings", "Увімкни доступ до локальної мережі в налаштуваннях Android");
                            mainActivity6.startActivity(new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + mainActivity6.getPackageName())));
                        } else if (!mainActivity6.l) {
                            mainActivity6.g.b(I0.a(i4, mainActivity6.getApplicationInfo().targetSdkVersion), new Q(mainActivity6, mainActivity6.M, i));
                        } else {
                            final long j = mainActivity6.D;
                            final String str = mainActivity6.m;
                            mainActivity6.g.b(I0.a(i4, mainActivity6.getApplicationInfo().targetSdkVersion), new Runnable() { // from class: a.P
                                @Override // java.lang.Runnable
                                public final void run() throws Throwable {
                                    MainActivity mainActivity7 = mainActivity6;
                                    if (mainActivity7.h) {
                                        T0 t0 = mainActivity7.p;
                                        long j2 = j;
                                        String str2 = str;
                                        if (t0.d(j2, str2)) {
                                            mainActivity7.O(j2, str2);
                                        }
                                    }
                                }
                            });
                        }
                    }
                    break;
                }
                break;
            case 6:
                MainActivity mainActivity7 = ((C0034r0) this.b).f70a;
                if (mainActivity7.i && mainActivity7.h && mainActivity7.L() && !mainActivity7.k && mainActivity7.M != null) {
                    x0 x0Var = mainActivity7.f;
                    if (x0Var == null) {
                        mainActivity7.e.j();
                    } else {
                        x0Var.b();
                    }
                    mainActivity7.j = true;
                    mainActivity7.f();
                    break;
                }
                break;
            default:
                MainActivity mainActivity8 = (MainActivity) this.b;
                if (mainActivity8.l && mainActivity8.w != null && !mainActivity8.G()) {
                    mainActivity8.v();
                }
                boolean zD = MainActivity.d((ConnectivityManager) mainActivity8.getSystemService("connectivity"));
                if (mainActivity8.B != zD) {
                    mainActivity8.B = zD;
                    mainActivity8.g();
                    if (mainActivity8.h && mainActivity8.i && mainActivity8.j && !mainActivity8.k && !mainActivity8.l) {
                        i = mainActivity8.x != null ? 1 : 0;
                        C0000a c0000a2 = mainActivity8.M;
                        C0000a c0000a3 = mainActivity8.N;
                        if (i == 0 && c0000a2 != null && c0000a2 == c0000a3) {
                            x0 x0Var2 = mainActivity8.f;
                            if (x0Var2 != null) {
                                x0Var2.b();
                            } else {
                                mainActivity8.e.j();
                            }
                            mainActivity8.f();
                            break;
                        }
                    }
                }
                break;
        }
    }
}
