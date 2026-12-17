package a;

import android.content.SharedPreferences;
import android.webkit.JavascriptInterface;
import java.util.Collections;
import java.util.LinkedHashSet;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.y0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0048y0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MainActivity f92a;

    public C0048y0(MainActivity mainActivity) {
        this.f92a = mainActivity;
    }

    @JavascriptInterface
    public void cancelPermission() {
        this.f92a.f95a.post(new RunnableC0031p0(this, 4));
    }

    @JavascriptInterface
    public void confirmConnection(String str) {
        this.f92a.f95a.post(new RunnableC0029o0(this, str, 4));
    }

    @JavascriptInterface
    public void connect(String str) {
        this.f92a.f95a.post(new RunnableC0029o0(this, str, 2));
    }

    @JavascriptInterface
    public void deleteSavedConnection(String str, int i) {
        this.f92a.f95a.post(new RunnableC0036s0(this, str, i));
    }

    @JavascriptInterface
    public void discover(String str, String str2) {
        this.f92a.f95a.post(new RunnableC0041v(this, str, str2, 2));
    }

    @JavascriptInterface
    public void discoverModbus(String str) {
        this.f92a.f95a.post(new RunnableC0029o0(this, str, 0));
    }

    @JavascriptInterface
    public void discoverSubnet(String str, String str2, String str3) {
        this.f92a.f95a.post(new RunnableC0040u0(1, this, str, str2, str3));
    }

    @JavascriptInterface
    public void grantLocalNetwork() {
        this.f92a.f95a.post(new RunnableC0031p0(this, 5));
    }

    @JavascriptInterface
    public void openWifiSettings() {
        this.f92a.f95a.post(new RunnableC0031p0(this, 1));
    }

    @JavascriptInterface
    public void previewDiagnostics(boolean z) {
        this.f92a.f95a.post(new RunnableC0034r0(this, z, 2));
    }

    @JavascriptInterface
    public void ready() {
        this.f92a.f95a.post(new RunnableC0031p0(this, 2));
    }

    @JavascriptInterface
    public void refreshReadings(String str, int i) {
        this.f92a.f95a.post(new RunnableC0036s0(this, i, str));
    }

    @JavascriptInterface
    public void repairSimpleConnection() {
        this.f92a.f95a.post(new RunnableC0031p0(this, 6));
    }

    @JavascriptInterface
    public void resumeMonitoring() {
        this.f92a.f95a.post(new RunnableC0031p0(this, 3));
    }

    @JavascriptInterface
    public void setAppFontSize(final int i) {
        if (i == 0 || (i >= 75 && i <= 200 && i % 5 == 0)) {
            this.f92a.f95a.post(new Runnable() { // from class: a.x0
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity mainActivity = this.f90a.f92a;
                    if (mainActivity.b == null || !mainActivity.i) {
                        return;
                    }
                    mainActivity.d.edit().putInt("fontPercent", i).apply();
                    mainActivity.h();
                }
            });
        }
    }

    @JavascriptInterface
    public void setDemo(boolean z) {
        this.f92a.f95a.post(new RunnableC0034r0(this, z, 0));
    }

    @JavascriptInterface
    public void setDisplayNumber(final String str, final String str2, final int i) {
        this.f92a.f95a.post(new Runnable() { // from class: a.v0
            /* JADX WARN: Code restructure failed: missing block: B:56:0x00a2, code lost:
            
                if (r4.equals(r1 == null ? "default" : r1.b()) == false) goto L75;
             */
            @Override // java.lang.Runnable
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct add '--show-bad-code' argument
            */
            public final void run() {
                /*
                    Method dump skipped, instruction units count: 232
                    To view this dump add '--comments-level debug' option
                */
                throw new UnsupportedOperationException("Method not decompiled: a.RunnableC0042v0.run():void");
            }
        });
    }

    @JavascriptInterface
    public void setIndicatorTile(final String str, final String str2, final int i, final String str3) {
        this.f92a.f95a.post(new Runnable() { // from class: a.q0
            @Override // java.lang.Runnable
            public final void run() {
                C0008e c0008e;
                C0012g c0012g;
                C0048y0 c0048y0 = this;
                String str4 = str;
                String str5 = str2;
                int i2 = i;
                String str6 = str3;
                MainActivity mainActivity = c0048y0.f92a;
                C0000a c0000a = mainActivity.O;
                if (!mainActivity.i || !mainActivity.h || mainActivity.k || mainActivity.l || c0000a == null) {
                    return;
                }
                F0 f0 = mainActivity.f;
                if (f0 == null) {
                    if (c0000a != ((C0000a) mainActivity.I.b)) {
                        return;
                    }
                } else if (c0000a != f0.b[0]) {
                    return;
                }
                if (!c0000a.b().equals(str4) || i2 < 0 || i2 >= mainActivity.W(c0000a) || mainActivity.R() || !AbstractC0028o.j(str6) || mainActivity.Q != c0000a || (c0008e = mainActivity.R) == null || !c0008e.f48a.equals(str5)) {
                    return;
                }
                if (str6.isEmpty() || "calculated_battery_time".equals(str6) || ((c0012g = (C0012g) mainActivity.R.d.get(str6)) != null && c0012g.i)) {
                    String[] strArrZ = mainActivity.z(c0000a);
                    strArrZ[i2] = str6;
                    mainActivity.d.edit().putString(MainActivity.x(c0000a), MainActivity.S(strArrZ).toString()).apply();
                    mainActivity.J(c0000a);
                    JSONObject jSONObject = new JSONObject();
                    MainActivity.H(jSONObject, "connection", MainActivity.n(c0000a));
                    MainActivity.H(jSONObject, "profile", str5);
                    MainActivity.H(jSONObject, "slots", MainActivity.S(strArrZ));
                    mainActivity.s("onIndicatorBindings", jSONObject);
                }
            }
        });
    }

    @JavascriptInterface
    public void setLightSystemBars(boolean z) {
        this.f92a.f95a.post(new RunnableC0034r0(this, z, 1));
    }

    @JavascriptInterface
    public void setSimpleMode(final boolean z, final String str) {
        this.f92a.f95a.post(new Runnable() { // from class: a.t0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity mainActivity = this.f83a.f92a;
                if (mainActivity.i && mainActivity.h) {
                    boolean z2 = z;
                    if (z2 && (mainActivity.k || (mainActivity.f == null && ((C0000a) mainActivity.I.b) == null))) {
                        mainActivity.q("simple", "changed");
                        return;
                    }
                    if (!"5555".equals(str)) {
                        mainActivity.q("simple", "pin");
                        return;
                    }
                    if (z2 != mainActivity.R()) {
                        if (z2 && !mainActivity.k && mainActivity.f == null) {
                            mainActivity.k(true);
                        }
                        SharedPreferences.Editor editorPutBoolean = mainActivity.d.edit().putBoolean("simpleMode", z2);
                        if (z2) {
                            editorPutBoolean.putString("simpleScope", mainActivity.F());
                        } else {
                            editorPutBoolean.remove("simpleScope");
                        }
                        editorPutBoolean.apply();
                    }
                    mainActivity.q("simple", "");
                }
            }
        });
    }

    @JavascriptInterface
    public void startGroup(String str) {
        this.f92a.f95a.post(new RunnableC0029o0(this, str, 5));
    }

    @JavascriptInterface
    public void startIndicatorPreview(String str, String str2, String str3) {
        this.f92a.f95a.post(new RunnableC0040u0(0, this, str, str2, str3));
    }

    @JavascriptInterface
    public void startSettingsPreview(final String str, final String str2, final String str3, final String str4) {
        this.f92a.f95a.post(new Runnable() { // from class: a.w0
            @Override // java.lang.Runnable
            public final void run() {
                C0048y0 c0048y0 = this.f88a;
                String str5 = str;
                String str6 = str2;
                String str7 = str3;
                String str8 = str4;
                MainActivity mainActivity = c0048y0.f92a;
                C0000a c0000a = mainActivity.O;
                if (c0000a != null && mainActivity.i && mainActivity.h && !mainActivity.k && !mainActivity.l && mainActivity.Q == c0000a && mainActivity.R != null && c0000a.b().equals(str5) && mainActivity.R.f48a.equals(str6) && str7 != null && str7.matches("s[0-9]{1,16}")) {
                    LinkedHashSet linkedHashSet = new LinkedHashSet();
                    if (str8 != null && str8.length() <= 4096) {
                        for (String str9 : str8.split(",")) {
                            C0012g c0012g = (C0012g) mainActivity.R.d.get(str9);
                            if (c0012g != null && c0012g.i) {
                                linkedHashSet.add(str9);
                            }
                        }
                    }
                    if (!linkedHashSet.isEmpty() && linkedHashSet.size() <= 48) {
                        F0 f0 = mainActivity.f;
                        if ((f0 == null ? mainActivity.e : f0.c[0]).j(c0000a, str6, str7, linkedHashSet)) {
                            return;
                        }
                    }
                    mainActivity.N(c0000a, str6, str7, Collections.EMPTY_MAP, true);
                }
            }
        });
    }

    @JavascriptInterface
    public void stopDiscovery(String str) {
        this.f92a.f95a.post(new RunnableC0029o0(this, str, 3));
    }

    @JavascriptInterface
    public void stopGroup() {
        this.f92a.f95a.post(new RunnableC0031p0(this, 0));
    }

    @JavascriptInterface
    public void stopIndicatorPreview(String str) {
        this.f92a.f95a.post(new RunnableC0029o0(this, str, 1));
    }
}
