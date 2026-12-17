package a;

import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.ConnectivityManager;
import android.net.Uri;
import android.os.Build;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.p0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0031p0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f75a;
    public final /* synthetic */ Object b;

    public /* synthetic */ RunnableC0031p0(Object obj, int i) {
        this.f75a = i;
        this.b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i = 0;
        switch (this.f75a) {
            case 0:
                C0048y0 c0048y0 = (C0048y0) this.b;
                int i2 = MainActivity.T;
                MainActivity mainActivity = c0048y0.f92a;
                if (!mainActivity.R() && mainActivity.f != null) {
                    mainActivity.l();
                    mainActivity.k(true);
                    break;
                }
                break;
            case 1:
                MainActivity mainActivity2 = ((C0048y0) this.b).f92a;
                if (mainActivity2.h && mainActivity2.N) {
                    String[] strArr = {"android.settings.WIFI_SETTINGS", "android.settings.WIRELESS_SETTINGS", "android.settings.SETTINGS"};
                    while (i < 3) {
                        try {
                            mainActivity2.startActivity(new Intent(strArr[i]));
                        } catch (ActivityNotFoundException | SecurityException unused) {
                            i++;
                        }
                        break;
                    }
                    mainActivity2.s("onWifiSettingsUnavailable", Boolean.TRUE);
                    break;
                }
                break;
            case 2:
                MainActivity mainActivity3 = ((C0048y0) this.b).f92a;
                if (!mainActivity3.i) {
                    mainActivity3.i = true;
                    JSONObject jSONObject = new JSONObject();
                    C0000a c0000a = (C0000a) mainActivity3.I.b;
                    MainActivity.H(jSONObject, "connection", c0000a != null ? MainActivity.n(c0000a) : null);
                    MainActivity.H(jSONObject, "connections", MainActivity.L(mainActivity3.I));
                    MainActivity.H(jSONObject, "language", "uk".equals(mainActivity3.getResources().getConfiguration().getLocales().get(0).getLanguage()) ? "uk" : "en");
                    MainActivity.H(jSONObject, "freshLanguage", Boolean.valueOf(mainActivity3.d.getBoolean("install022.english", false)));
                    MainActivity.H(jSONObject, "display", mainActivity3.r());
                    mainActivity3.s("onReady", jSONObject);
                    JSONObject jSONObject2 = mainActivity3.c;
                    if (jSONObject2 != null) {
                        mainActivity3.s("onSystemInsets", jSONObject2);
                    }
                    mainActivity3.V();
                    mainActivity3.i();
                    break;
                }
                break;
            case 3:
                C0048y0 c0048y1 = (C0048y0) this.b;
                c0048y1.getClass();
                int i3 = MainActivity.T;
                MainActivity mainActivity4 = c0048y1.f92a;
                if (!mainActivity4.R()) {
                    mainActivity4.k(true);
                }
                break;
            case 4:
                MainActivity mainActivity5 = ((C0048y0) this.b).f92a;
                if (!mainActivity5.l) {
                    P0 p0 = mainActivity5.g;
                    p0.c = null;
                    p0.d = new String[0];
                    if (mainActivity5.f == null) {
                        mainActivity5.e.k();
                        mainActivity5.j = false;
                        mainActivity5.P("permission-denied", "Доступ не надано. Повтори підключення, коли будеш готовий");
                        mainActivity5.o.c();
                    } else {
                        MainActivity.d(mainActivity5);
                    }
                } else {
                    mainActivity5.k(false);
                    mainActivity5.u("permission-denied", "Доступ не надано. Повтори пошук", null, null);
                }
                break;
            case 5:
                final MainActivity mainActivity6 = ((C0048y0) this.b).f92a;
                if (!mainActivity6.k && mainActivity6.h) {
                    if (mainActivity6.l || mainActivity6.O != null) {
                        int i4 = Build.VERSION.SDK_INT;
                        if (i4 >= 37 && mainActivity6.d.getBoolean("lanAsked", false) && !mainActivity6.v() && !mainActivity6.shouldShowRequestPermissionRationale("android.permission.ACCESS_LOCAL_NETWORK")) {
                            mainActivity6.P("permission-settings", "Увімкни доступ до локальної мережі в налаштуваннях Android");
                            mainActivity6.startActivity(new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + mainActivity6.getPackageName())));
                        } else if (!mainActivity6.l) {
                            mainActivity6.g.e(P0.d(i4, mainActivity6.getApplicationInfo().targetSdkVersion), new V(mainActivity6, mainActivity6.O, i));
                        } else {
                            final long j = mainActivity6.F;
                            final String str = mainActivity6.m;
                            mainActivity6.g.e(P0.d(i4, mainActivity6.getApplicationInfo().targetSdkVersion), new Runnable() { // from class: a.U
                                @Override // java.lang.Runnable
                                public final void run() {
                                    MainActivity mainActivity7 = mainActivity6;
                                    if (mainActivity7.h) {
                                        a1 a1Var = mainActivity7.p;
                                        long j2 = j;
                                        String str2 = str;
                                        if (a1Var.d(j2, str2)) {
                                            mainActivity7.U(j2, str2);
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
                MainActivity mainActivity7 = ((C0048y0) this.b).f92a;
                if (mainActivity7.i && mainActivity7.h && mainActivity7.R() && !mainActivity7.k && mainActivity7.O != null) {
                    F0 f0 = mainActivity7.f;
                    if (f0 == null) {
                        mainActivity7.e.k();
                    } else {
                        f0.b();
                    }
                    mainActivity7.j = true;
                    mainActivity7.i();
                    break;
                }
                break;
            default:
                MainActivity mainActivity8 = (MainActivity) this.b;
                if (mainActivity8.l && ((mainActivity8.w != null || mainActivity8.z != null) && !mainActivity8.M())) {
                    mainActivity8.A();
                }
                boolean zG = MainActivity.g((ConnectivityManager) mainActivity8.getSystemService("connectivity"));
                if (mainActivity8.D != zG) {
                    mainActivity8.D = zG;
                    I i5 = mainActivity8.K;
                    i5.getClass();
                    i5.f(zG ? 16 : 17);
                    mainActivity8.j();
                    if (mainActivity8.h && mainActivity8.i && mainActivity8.j && !mainActivity8.k && !mainActivity8.l) {
                        boolean z = mainActivity8.x != null;
                        C0000a c0000a2 = mainActivity8.O;
                        C0000a c0000a3 = mainActivity8.P;
                        if (z || c0000a2 == null || c0000a2 != c0000a3) {
                            if (!mainActivity8.o.d(mainActivity8.O, mainActivity8.x != null)) {
                            }
                        }
                        F0 f1 = mainActivity8.f;
                        if (f1 != null) {
                            f1.b();
                        } else {
                            mainActivity8.e.k();
                        }
                        mainActivity8.i();
                        break;
                    }
                }
                break;
        }
    }
}
