package a;

import android.content.SharedPreferences;
import android.webkit.JavascriptInterface;
import java.util.Collections;
import java.util.LinkedHashSet;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.u0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0040u0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MainActivity f81a;

    public C0040u0(MainActivity mainActivity) {
        this.f81a = mainActivity;
    }

    @JavascriptInterface
    public void cancelPermission() {
        this.f81a.f92a.post(new RunnableC0023l0(this, 4));
    }

    @JavascriptInterface
    public void confirmConnection(String str) {
        this.f81a.f92a.post(new RunnableC0021k0(this, str, 4));
    }

    @JavascriptInterface
    public void connect(String str) {
        this.f81a.f92a.post(new RunnableC0021k0(this, str, 2));
    }

    @JavascriptInterface
    public void deleteSavedConnection(String str, int i) {
        this.f81a.f92a.post(new RunnableC0029o0(this, str, i));
    }

    @JavascriptInterface
    public void discover(String str, String str2) {
        this.f81a.f92a.post(new RunnableC0041v(this, str, str2, 2));
    }

    @JavascriptInterface
    public void discoverModbus(String str) {
        this.f81a.f92a.post(new RunnableC0021k0(this, str, 0));
    }

    @JavascriptInterface
    public void discoverSubnet(String str, String str2, String str3) {
        this.f81a.f92a.post(new RunnableC0033q0(1, this, str, str2, str3));
    }

    @JavascriptInterface
    public void grantLocalNetwork() {
        this.f81a.f92a.post(new RunnableC0023l0(this, 5));
    }

    @JavascriptInterface
    public void openWifiSettings() {
        this.f81a.f92a.post(new RunnableC0023l0(this, 1));
    }

    @JavascriptInterface
    public void previewDiagnostics(boolean z) {
        this.f81a.f92a.post(new RunnableC0027n0(this, z, 2));
    }

    @JavascriptInterface
    public void ready() {
        this.f81a.f92a.post(new RunnableC0023l0(this, 2));
    }

    @JavascriptInterface
    public void refreshReadings(String str, int i) {
        this.f81a.f92a.post(new RunnableC0029o0(this, i, str));
    }

    @JavascriptInterface
    public void repairSimpleConnection() {
        this.f81a.f92a.post(new RunnableC0023l0(this, 6));
    }

    @JavascriptInterface
    public void resumeMonitoring() {
        this.f81a.f92a.post(new RunnableC0023l0(this, 3));
    }

    @JavascriptInterface
    public void setAppFontSize(final int i) {
        if (i == 0 || (i >= 75 && i <= 200 && i % 5 == 0)) {
            this.f81a.f92a.post(new Runnable() { // from class: a.t0
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity mainActivity = this.f80a.f81a;
                    if (mainActivity.b == null || !mainActivity.i) {
                        return;
                    }
                    mainActivity.d.edit().putInt("fontPercent", i).apply();
                    mainActivity.g();
                }
            });
        }
    }

    @JavascriptInterface
    public void setDemo(boolean z) {
        this.f81a.f92a.post(new RunnableC0027n0(this, z, 0));
    }

    @JavascriptInterface
    public void setDisplayNumber(final String str, final String str2, final int i) {
        this.f81a.f92a.post(new Runnable() { // from class: a.r0
            /* JADX WARN: Code restructure failed: missing block: B:45:0x0086, code lost:
            
                if (r2.equals(r4 == null ? "default" : r4.b()) == false) goto L64;
             */
            @Override // java.lang.Runnable
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct add '--show-bad-code' argument
            */
            public final void run() {
                /*
                    Method dump skipped, instruction units count: 202
                    To view this dump add '--comments-level debug' option
                */
                throw new UnsupportedOperationException("Method not decompiled: a.RunnableC0034r0.run():void");
            }
        });
    }

    @JavascriptInterface
    public void setIndicatorTile(final String str, final String str2, final int i, final String str3) {
        this.f81a.f92a.post(new Runnable() { // from class: a.m0
            @Override // java.lang.Runnable
            public final void run() {
                C0008e c0008e;
                C0012g c0012g;
                C0040u0 c0040u0 = this;
                String str4 = str;
                String str5 = str2;
                int i2 = i;
                String str6 = str3;
                MainActivity mainActivity = c0040u0.f81a;
                C0000a c0000a = mainActivity.O;
                if (!mainActivity.i || !mainActivity.h || mainActivity.k || mainActivity.l || c0000a == null) {
                    return;
                }
                B0 b0 = mainActivity.f;
                if (b0 == null) {
                    if (c0000a != mainActivity.I.f11a) {
                        return;
                    }
                } else if (c0000a != b0.b[0]) {
                    return;
                }
                if (!c0000a.b().equals(str4) || i2 < 0 || i2 >= mainActivity.V(c0000a) || mainActivity.Q() || !AbstractC0028o.j(str6) || mainActivity.Q != c0000a || (c0008e = mainActivity.R) == null || !c0008e.f48a.equals(str5)) {
                    return;
                }
                if (str6.isEmpty() || "calculated_battery_time".equals(str6) || ((c0012g = (C0012g) mainActivity.R.d.get(str6)) != null && c0012g.i)) {
                    String[] strArrY = mainActivity.y(c0000a);
                    strArrY[i2] = str6;
                    mainActivity.d.edit().putString(MainActivity.w(c0000a), MainActivity.R(strArrY).toString()).apply();
                    mainActivity.I(c0000a);
                    JSONObject jSONObject = new JSONObject();
                    MainActivity.G(jSONObject, "connection", MainActivity.m(c0000a));
                    MainActivity.G(jSONObject, "profile", str5);
                    MainActivity.G(jSONObject, "slots", MainActivity.R(strArrY));
                    mainActivity.r("onIndicatorBindings", jSONObject);
                }
            }
        });
    }

    @JavascriptInterface
    public void setLightSystemBars(boolean z) {
        this.f81a.f92a.post(new RunnableC0027n0(this, z, 1));
    }

    @JavascriptInterface
    public void setSimpleMode(final boolean z, final String str) {
        this.f81a.f92a.post(new Runnable() { // from class: a.p0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity mainActivity = this.f72a.f81a;
                if (mainActivity.i && mainActivity.h) {
                    boolean z2 = z;
                    if (z2 && (mainActivity.k || (mainActivity.f == null && mainActivity.I.f11a == null))) {
                        mainActivity.p("simple", "changed");
                        return;
                    }
                    if (!"5555".equals(str)) {
                        mainActivity.p("simple", "pin");
                        return;
                    }
                    if (z2 != mainActivity.Q()) {
                        if (z2 && !mainActivity.k && mainActivity.f == null) {
                            mainActivity.j(true);
                        }
                        SharedPreferences.Editor editorPutBoolean = mainActivity.d.edit().putBoolean("simpleMode", z2);
                        if (z2) {
                            editorPutBoolean.putString("simpleScope", mainActivity.E());
                        } else {
                            editorPutBoolean.remove("simpleScope");
                        }
                        editorPutBoolean.apply();
                    }
                    mainActivity.p("simple", "");
                }
            }
        });
    }

    @JavascriptInterface
    public void startGroup(String str) {
        this.f81a.f92a.post(new RunnableC0021k0(this, str, 5));
    }

    @JavascriptInterface
    public void startIndicatorPreview(String str, String str2, String str3) {
        this.f81a.f92a.post(new RunnableC0033q0(0, this, str, str2, str3));
    }

    @JavascriptInterface
    public void startSettingsPreview(final String str, final String str2, final String str3, final String str4) {
        this.f81a.f92a.post(new Runnable() { // from class: a.s0
            @Override // java.lang.Runnable
            public final void run() {
                C0040u0 c0040u0 = this.f78a;
                String str5 = str;
                String str6 = str2;
                String str7 = str3;
                String str8 = str4;
                MainActivity mainActivity = c0040u0.f81a;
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
                        B0 b0 = mainActivity.f;
                        if ((b0 == null ? mainActivity.e : b0.c[0]).i(c0000a, str6, str7, linkedHashSet)) {
                            return;
                        }
                    }
                    mainActivity.M(c0000a, str6, str7, Collections.EMPTY_MAP, true);
                }
            }
        });
    }

    @JavascriptInterface
    public void stopDiscovery(String str) {
        this.f81a.f92a.post(new RunnableC0021k0(this, str, 3));
    }

    @JavascriptInterface
    public void stopGroup() {
        this.f81a.f92a.post(new RunnableC0023l0(this, 0));
    }

    @JavascriptInterface
    public void stopIndicatorPreview(String str) {
        this.f81a.f92a.post(new RunnableC0021k0(this, str, 1));
    }
}
