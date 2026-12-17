package a;

import android.content.SharedPreferences;
import android.webkit.JavascriptInterface;
import java.util.Collections;
import java.util.LinkedHashSet;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.r0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0034r0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MainActivity f70a;

    public C0034r0(MainActivity mainActivity) {
        this.f70a = mainActivity;
    }

    @JavascriptInterface
    public void cancelPermission() {
        this.f70a.f85a.post(new RunnableC0017i0(this, 4));
    }

    @JavascriptInterface
    public void confirmConnection(String str) {
        this.f70a.f85a.post(new RunnableC0015h0(this, str, 4));
    }

    @JavascriptInterface
    public void connect(String str) {
        this.f70a.f85a.post(new RunnableC0015h0(this, str, 2));
    }

    @JavascriptInterface
    public void deleteSavedConnection(String str, int i) {
        this.f70a.f85a.post(new RunnableC0023l0(this, str, i));
    }

    @JavascriptInterface
    public void discover(String str, String str2) {
        this.f70a.f85a.post(new RunnableC0041v(this, str, str2, 1));
    }

    @JavascriptInterface
    public void discoverModbus(String str) {
        this.f70a.f85a.post(new RunnableC0015h0(this, str, 0));
    }

    @JavascriptInterface
    public void grantLocalNetwork() {
        this.f70a.f85a.post(new RunnableC0017i0(this, 5));
    }

    @JavascriptInterface
    public void openWifiSettings() {
        this.f70a.f85a.post(new RunnableC0017i0(this, 1));
    }

    @JavascriptInterface
    public void previewDiagnostics(boolean z) {
        this.f70a.f85a.post(new RunnableC0021k0(this, z, 2));
    }

    @JavascriptInterface
    public void ready() {
        this.f70a.f85a.post(new RunnableC0017i0(this, 2));
    }

    @JavascriptInterface
    public void refreshReadings(String str, int i) {
        this.f70a.f85a.post(new RunnableC0023l0(this, i, str));
    }

    @JavascriptInterface
    public void repairSimpleConnection() {
        this.f70a.f85a.post(new RunnableC0017i0(this, 6));
    }

    @JavascriptInterface
    public void resumeMonitoring() {
        this.f70a.f85a.post(new RunnableC0017i0(this, 3));
    }

    @JavascriptInterface
    public void setAppFontSize(final int i) {
        if (i == 0 || (i >= 75 && i <= 200 && i % 5 == 0)) {
            this.f70a.f85a.post(new Runnable() { // from class: a.q0
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity mainActivity = this.f68a.f70a;
                    if (mainActivity.b == null || !mainActivity.i) {
                        return;
                    }
                    mainActivity.d.edit().putInt("fontPercent", i).apply();
                    mainActivity.e();
                }
            });
        }
    }

    @JavascriptInterface
    public void setDemo(boolean z) {
        this.f70a.f85a.post(new RunnableC0021k0(this, z, 0));
    }

    @JavascriptInterface
    public void setDisplayNumber(final String str, final String str2, final int i) {
        this.f70a.f85a.post(new Runnable() { // from class: a.o0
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
                throw new UnsupportedOperationException("Method not decompiled: a.RunnableC0029o0.run():void");
            }
        });
    }

    @JavascriptInterface
    public void setIndicatorTile(final String str, final String str2, final int i, final String str3) {
        this.f70a.f85a.post(new Runnable() { // from class: a.j0
            @Override // java.lang.Runnable
            public final void run() {
                C0008e c0008e;
                C0012g c0012g;
                C0034r0 c0034r0 = this.f55a;
                String str4 = str;
                String str5 = str2;
                int i2 = i;
                String str6 = str3;
                MainActivity mainActivity = c0034r0.f70a;
                C0000a c0000a = mainActivity.M;
                if (!mainActivity.i || !mainActivity.h || mainActivity.k || mainActivity.l || c0000a == null) {
                    return;
                }
                x0 x0Var = mainActivity.f;
                if (x0Var == null) {
                    if (c0000a != mainActivity.G.f6a) {
                        return;
                    }
                } else if (c0000a != x0Var.b[0]) {
                    return;
                }
                if (!c0000a.b().equals(str4) || i2 < 0 || i2 >= mainActivity.Q(c0000a) || mainActivity.L() || !AbstractC0028o.j(str6) || mainActivity.O != c0000a || (c0008e = mainActivity.P) == null || !c0008e.f44a.equals(str5)) {
                    return;
                }
                if (str6.isEmpty() || "calculated_battery_time".equals(str6) || ((c0012g = (C0012g) mainActivity.P.d.get(str6)) != null && c0012g.i)) {
                    String[] strArrU = mainActivity.u(c0000a);
                    strArrU[i2] = str6;
                    mainActivity.d.edit().putString(MainActivity.s(c0000a), MainActivity.M(strArrU).toString()).apply();
                    mainActivity.D(c0000a);
                    JSONObject jSONObject = new JSONObject();
                    MainActivity.B(jSONObject, "connection", MainActivity.j(c0000a));
                    MainActivity.B(jSONObject, "profile", str5);
                    MainActivity.B(jSONObject, "slots", MainActivity.M(strArrU));
                    mainActivity.o("onIndicatorBindings", jSONObject);
                }
            }
        });
    }

    @JavascriptInterface
    public void setLightSystemBars(boolean z) {
        this.f70a.f85a.post(new RunnableC0021k0(this, z, 1));
    }

    @JavascriptInterface
    public void setSimpleMode(final boolean z, final String str) {
        this.f70a.f85a.post(new Runnable() { // from class: a.m0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity mainActivity = this.f60a.f70a;
                if (mainActivity.i && mainActivity.h) {
                    boolean z2 = z;
                    if (z2 && (mainActivity.k || (mainActivity.f == null && mainActivity.G.f6a == null))) {
                        mainActivity.m("simple", "changed");
                        return;
                    }
                    if (!"5555".equals(str)) {
                        mainActivity.m("simple", "pin");
                        return;
                    }
                    if (z2 != mainActivity.L()) {
                        if (z2 && !mainActivity.k && mainActivity.f == null) {
                            mainActivity.h(true);
                        }
                        SharedPreferences.Editor editorPutBoolean = mainActivity.d.edit().putBoolean("simpleMode", z2);
                        if (z2) {
                            editorPutBoolean.putString("simpleScope", mainActivity.z());
                        } else {
                            editorPutBoolean.remove("simpleScope");
                        }
                        editorPutBoolean.apply();
                    }
                    mainActivity.m("simple", "");
                }
            }
        });
    }

    @JavascriptInterface
    public void startGroup(String str) {
        this.f70a.f85a.post(new RunnableC0015h0(this, str, 5));
    }

    @JavascriptInterface
    public void startIndicatorPreview(final String str, final String str2, final String str3) {
        this.f70a.f85a.post(new Runnable() { // from class: a.n0
            @Override // java.lang.Runnable
            public final void run() {
                C0008e c0008e;
                C0034r0 c0034r0 = this.f62a;
                String str4 = str;
                String str5 = str2;
                String str6 = str3;
                MainActivity mainActivity = c0034r0.f70a;
                C0000a c0000a = mainActivity.M;
                if (str6 != null && str6.matches("[0-9]{1,16}") && mainActivity.i && mainActivity.h && !mainActivity.k && !mainActivity.l && c0000a != null && c0000a.b().equals(str4) && mainActivity.O == c0000a && (c0008e = mainActivity.P) != null && c0008e.f44a.equals(str5)) {
                    x0 x0Var = mainActivity.f;
                    if ((x0Var == null ? mainActivity.e : x0Var.c[0]).i(c0000a, str5, str6, null)) {
                        return;
                    }
                    mainActivity.H(c0000a, str5, str6, Collections.EMPTY_MAP, true);
                }
            }
        });
    }

    @JavascriptInterface
    public void startSettingsPreview(final String str, final String str2, final String str3, final String str4) {
        this.f70a.f85a.post(new Runnable() { // from class: a.p0
            @Override // java.lang.Runnable
            public final void run() {
                C0034r0 c0034r0 = this.f66a;
                String str5 = str;
                String str6 = str2;
                String str7 = str3;
                String str8 = str4;
                MainActivity mainActivity = c0034r0.f70a;
                C0000a c0000a = mainActivity.M;
                if (c0000a != null && mainActivity.i && mainActivity.h && !mainActivity.k && !mainActivity.l && mainActivity.O == c0000a && mainActivity.P != null && c0000a.b().equals(str5) && mainActivity.P.f44a.equals(str6) && str7 != null && str7.matches("s[0-9]{1,16}")) {
                    LinkedHashSet linkedHashSet = new LinkedHashSet();
                    if (str8 != null && str8.length() <= 4096) {
                        for (String str9 : str8.split(",")) {
                            C0012g c0012g = (C0012g) mainActivity.P.d.get(str9);
                            if (c0012g != null && c0012g.i) {
                                linkedHashSet.add(str9);
                            }
                        }
                    }
                    if (!linkedHashSet.isEmpty() && linkedHashSet.size() <= 48) {
                        x0 x0Var = mainActivity.f;
                        if ((x0Var == null ? mainActivity.e : x0Var.c[0]).i(c0000a, str6, str7, linkedHashSet)) {
                            return;
                        }
                    }
                    mainActivity.H(c0000a, str6, str7, Collections.EMPTY_MAP, true);
                }
            }
        });
    }

    @JavascriptInterface
    public void stopDiscovery(String str) {
        this.f70a.f85a.post(new RunnableC0015h0(this, str, 3));
    }

    @JavascriptInterface
    public void stopGroup() {
        this.f70a.f85a.post(new RunnableC0017i0(this, 0));
    }

    @JavascriptInterface
    public void stopIndicatorPreview(String str) {
        this.f70a.f85a.post(new RunnableC0015h0(this, str, 1));
    }
}
