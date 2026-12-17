package a;

import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.ConnectivityManager;
import android.net.Uri;
import android.os.Build;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.l0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0023l0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f64a;
    public final /* synthetic */ Object b;

    public /* synthetic */ RunnableC0023l0(Object obj, int i) {
        this.f64a = i;
        this.b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i = 0;
        switch (this.f64a) {
            case 0:
                C0040u0 c0040u0 = (C0040u0) this.b;
                int i2 = MainActivity.T;
                MainActivity mainActivity = c0040u0.f81a;
                if (!mainActivity.Q() && mainActivity.f != null) {
                    mainActivity.k();
                    mainActivity.j(true);
                    break;
                }
                break;
            case 1:
                MainActivity mainActivity2 = ((C0040u0) this.b).f81a;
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
                    mainActivity2.r("onWifiSettingsUnavailable", Boolean.TRUE);
                    break;
                }
                break;
            case 2:
                MainActivity mainActivity3 = ((C0040u0) this.b).f81a;
                if (!mainActivity3.i) {
                    mainActivity3.i = true;
                    JSONObject jSONObject = new JSONObject();
                    C0000a c0000a = mainActivity3.I.f11a;
                    MainActivity.G(jSONObject, "connection", c0000a != null ? MainActivity.m(c0000a) : null);
                    MainActivity.G(jSONObject, "connections", MainActivity.K(mainActivity3.I));
                    MainActivity.G(jSONObject, "language", "uk".equals(mainActivity3.getResources().getConfiguration().getLocales().get(0).getLanguage()) ? "uk" : "en");
                    MainActivity.G(jSONObject, "freshLanguage", Boolean.valueOf(mainActivity3.d.getBoolean("install022.english", false)));
                    MainActivity.G(jSONObject, "display", mainActivity3.q());
                    mainActivity3.r("onReady", jSONObject);
                    JSONObject jSONObject2 = mainActivity3.c;
                    if (jSONObject2 != null) {
                        mainActivity3.r("onSystemInsets", jSONObject2);
                    }
                    mainActivity3.U();
                    mainActivity3.h();
                    break;
                }
                break;
            case 3:
                C0040u0 c0040u1 = (C0040u0) this.b;
                c0040u1.getClass();
                int i3 = MainActivity.T;
                MainActivity mainActivity4 = c0040u1.f81a;
                if (!mainActivity4.Q()) {
                    mainActivity4.j(true);
                }
                break;
            case 4:
                MainActivity mainActivity5 = ((C0040u0) this.b).f81a;
                if (!mainActivity5.l) {
                    M0 m0 = mainActivity5.g;
                    m0.c = null;
                    m0.d = new String[0];
                    if (mainActivity5.f == null) {
                        mainActivity5.e.j();
                        mainActivity5.j = false;
                        mainActivity5.O("permission-denied", "Доступ не надано. Повтори підключення, коли будеш готовий");
                        mainActivity5.o.c();
                    } else {
                        MainActivity.c(mainActivity5);
                    }
                } else {
                    mainActivity5.j(false);
                    mainActivity5.t("permission-denied", "Доступ не надано. Повтори пошук", null, null);
                }
                break;
            case 5:
                final MainActivity mainActivity6 = ((C0040u0) this.b).f81a;
                if (!mainActivity6.k && mainActivity6.h) {
                    if (mainActivity6.l || mainActivity6.O != null) {
                        int i4 = Build.VERSION.SDK_INT;
                        if (i4 >= 37 && mainActivity6.d.getBoolean("lanAsked", false) && !mainActivity6.u() && !mainActivity6.shouldShowRequestPermissionRationale("android.permission.ACCESS_LOCAL_NETWORK")) {
                            mainActivity6.O("permission-settings", "Увімкни доступ до локальної мережі в налаштуваннях Android");
                            mainActivity6.startActivity(new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + mainActivity6.getPackageName())));
                        } else if (!mainActivity6.l) {
                            mainActivity6.g.e(M0.d(i4, mainActivity6.getApplicationInfo().targetSdkVersion), new T(mainActivity6, mainActivity6.O, i));
                        } else {
                            final long j = mainActivity6.F;
                            final String str = mainActivity6.m;
                            mainActivity6.g.e(M0.d(i4, mainActivity6.getApplicationInfo().targetSdkVersion), new Runnable() { // from class: a.S
                                @Override // java.lang.Runnable
                                public final void run() {
                                    MainActivity mainActivity7 = mainActivity6;
                                    if (mainActivity7.h) {
                                        X0 x0 = mainActivity7.p;
                                        long j2 = j;
                                        String str2 = str;
                                        if (x0.d(j2, str2)) {
                                            mainActivity7.T(j2, str2);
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
                MainActivity mainActivity7 = ((C0040u0) this.b).f81a;
                if (mainActivity7.i && mainActivity7.h && mainActivity7.Q() && !mainActivity7.k && mainActivity7.O != null) {
                    B0 b0 = mainActivity7.f;
                    if (b0 == null) {
                        mainActivity7.e.j();
                    } else {
                        b0.b();
                    }
                    mainActivity7.j = true;
                    mainActivity7.h();
                    break;
                }
                break;
            default:
                MainActivity mainActivity8 = (MainActivity) this.b;
                if (mainActivity8.l && ((mainActivity8.w != null || mainActivity8.z != null) && !mainActivity8.L())) {
                    mainActivity8.z();
                }
                boolean zF = MainActivity.f((ConnectivityManager) mainActivity8.getSystemService("connectivity"));
                if (mainActivity8.D != zF) {
                    mainActivity8.D = zF;
                    mainActivity8.i();
                    if (mainActivity8.h && mainActivity8.i && mainActivity8.j && !mainActivity8.k && !mainActivity8.l) {
                        boolean z = mainActivity8.x != null;
                        C0000a c0000a2 = mainActivity8.O;
                        C0000a c0000a3 = mainActivity8.P;
                        if (z || c0000a2 == null || c0000a2 != c0000a3) {
                            if (!mainActivity8.o.d(mainActivity8.O, mainActivity8.x != null)) {
                            }
                        }
                        B0 b1 = mainActivity8.f;
                        if (b1 != null) {
                            b1.b();
                        } else {
                            mainActivity8.e.j();
                        }
                        mainActivity8.h();
                        break;
                    }
                }
                break;
        }
    }
}
