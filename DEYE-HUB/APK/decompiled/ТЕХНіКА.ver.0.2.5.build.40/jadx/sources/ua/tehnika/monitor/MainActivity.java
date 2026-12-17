package ua.tehnika.monitor;

import a.A;
import a.AbstractC0028o;
import a.B;
import a.C;
import a.C0;
import a.C0000a;
import a.C0002b;
import a.C0005c0;
import a.C0007d0;
import a.C0008e;
import a.C0009e0;
import a.C0012g;
import a.C0026n;
import a.C0034r0;
import a.D;
import a.D0;
import a.H0;
import a.I0;
import a.K0;
import a.M0;
import a.N;
import a.R0;
import a.RunnableC0017i0;
import a.S0;
import a.T0;
import a.W0;
import a.x0;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Insets;
import android.net.ConnectivityManager;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.NetworkRequest;
import android.net.RouteInfo;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.widget.FrameLayout;
import android.window.OnBackInvokedCallback;
import java.io.IOException;
import java.net.InetAddress;
import java.net.Socket;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArraySet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class MainActivity extends Activity {
    public static final /* synthetic */ int Q = 0;
    public final CopyOnWriteArraySet A;
    public boolean B;
    public final RunnableC0017i0 C;
    public volatile long D;
    public int E;
    public boolean F;
    public D0 G;
    public boolean H;
    public final C0005c0 I;
    public AlertDialog J;
    public View K;
    public boolean L;
    public volatile C0000a M;
    public volatile C0000a N;
    public C0000a O;
    public C0008e P;
    public WebView b;
    public JSONObject c;
    public SharedPreferences d;
    public H0 e;
    public x0 f;
    public I0 g;
    public boolean h;
    public boolean i;
    public boolean j;
    public boolean k;
    public boolean l;
    public long n;
    public final C0002b o;
    public final T0 p;
    public final R0 q;
    public final ExecutorService r;
    public S0 s;
    public long t;
    public final ExecutorService u;
    public volatile B v;
    public volatile W0 w;
    public volatile W0 x;
    public C0007d0 y;
    public C0007d0 z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Handler f85a = new Handler(Looper.getMainLooper());
    public String m = "";

    public MainActivity() {
        C0002b c0002b = new C0002b();
        c0002b.f39a = "";
        this.o = c0002b;
        this.p = new T0();
        R0 r0 = new R0();
        r0.f23a = "";
        this.q = r0;
        this.r = Executors.newSingleThreadExecutor();
        this.u = Executors.newSingleThreadExecutor();
        this.A = new CopyOnWriteArraySet();
        this.C = new RunnableC0017i0(this, 7);
        this.E = 8899;
        this.I = new C0005c0();
    }

    public static void B(JSONObject jSONObject, String str, Object obj) {
        if (obj == null) {
            try {
                obj = JSONObject.NULL;
            } catch (JSONException unused) {
                return;
            }
        }
        jSONObject.put(str, obj);
    }

    public static JSONArray F(D0 d0) {
        JSONArray jSONArray = new JSONArray();
        ArrayList arrayListB = d0.b();
        int size = arrayListB.size();
        int i = 0;
        while (i < size) {
            Object obj = arrayListB.get(i);
            i++;
            jSONArray.put(j((C0000a) obj));
        }
        return jSONArray;
    }

    public static JSONArray M(String[] strArr) {
        JSONArray jSONArray = new JSONArray();
        for (String str : strArr) {
            jSONArray.put(str);
        }
        return jSONArray;
    }

    public static JSONObject a(C0000a c0000a, M0 m0, K0 k0, LinkedHashMap linkedHashMap, long j) {
        JSONObject jSONObject = new JSONObject();
        JSONObject jSONObject2 = new JSONObject();
        B(jSONObject, "connection", j(c0000a));
        B(jSONObject, "profile", m0.f16a);
        B(jSONObject, "profileLabel", m0.b);
        B(jSONObject, "inverterSerial", k0.d);
        B(jSONObject, "nominal", k0.e);
        B(jSONObject, "mppts", Integer.valueOf(k0.b));
        B(jSONObject, "at", Long.valueOf(j));
        for (Map.Entry entry : linkedHashMap.entrySet()) {
            B(jSONObject2, (String) entry.getKey(), entry.getValue());
        }
        B(jSONObject, "values", jSONObject2);
        return jSONObject;
    }

    public static void b(MainActivity mainActivity) {
        mainActivity.j = false;
        x0 x0Var = mainActivity.f;
        if (x0Var != null) {
            x0Var.b();
            for (int i = 0; i < 2; i++) {
                x0 x0Var2 = mainActivity.f;
                long j = x0Var2.c[i].u;
                JSONObject jSONObject = new JSONObject();
                x0Var2.c(jSONObject, i, j);
                B(jSONObject, "kind", "permission-denied");
                B(jSONObject, "message", "Android не надав доступ до локальної мережі");
                x0Var2.f.o("onGroupStatus", jSONObject);
            }
        }
    }

    public static void c(MainActivity mainActivity, Network network) {
        W0 w0 = mainActivity.w;
        if (!mainActivity.l || w0 == null) {
            return;
        }
        if ((network.equals(w0.f33a) || network.equals(w0.b)) && !mainActivity.G()) {
            mainActivity.v();
        }
    }

    public static boolean d(ConnectivityManager connectivityManager) {
        Network activeNetwork = connectivityManager.getActiveNetwork();
        NetworkCapabilities networkCapabilities = activeNetwork == null ? null : connectivityManager.getNetworkCapabilities(activeNetwork);
        return networkCapabilities != null && networkCapabilities.hasTransport(4);
    }

    public static JSONObject j(C0000a c0000a) {
        JSONObject jSONObject = new JSONObject();
        B(jSONObject, "host", c0000a.f37a);
        B(jSONObject, "serial", c0000a.d());
        B(jSONObject, "transport", c0000a.c ? "modbus-tcp" : "v5");
        B(jSONObject, "port", Integer.valueOf(c0000a.e));
        B(jSONObject, "unit", Integer.valueOf(c0000a.f));
        B(jSONObject, "profile", c0000a.b);
        return jSONObject;
    }

    public static String r(C0000a c0000a, C0000a c0000a2) {
        StringBuilder sb;
        String strB = c0000a.b();
        String strB2 = c0000a2.b();
        if (strB.compareTo(strB2) < 0) {
            sb = new StringBuilder(strB);
            sb.append("|");
            sb.append(strB2);
        } else {
            sb = new StringBuilder(String.valueOf(strB2));
            sb.append("|");
            sb.append(strB);
        }
        return sb.toString();
    }

    public static String s(C0000a c0000a) {
        return "indicator." + c0000a.b();
    }

    public static JSONObject t(Map map) {
        JSONObject jSONObject = new JSONObject();
        for (Map.Entry entry : map.entrySet()) {
            C0026n c0026n = (C0026n) entry.getValue();
            JSONObject jSONObject2 = new JSONObject();
            Object jSONArray = c0026n.f61a;
            if (jSONArray instanceof List) {
                jSONArray = new JSONArray((Collection) c0026n.f61a);
            }
            B(jSONObject2, "value", jSONArray);
            B(jSONObject2, "at", Long.valueOf(c0026n.b));
            Integer num = c0026n.c;
            if (num != null) {
                B(jSONObject2, "settingWord", num);
            }
            B(jSONObject, (String) entry.getKey(), jSONObject2);
        }
        return jSONObject;
    }

    public static C0000a x(String str) throws JSONException {
        if (str == null || str.length() > 2048) {
            throw new IllegalArgumentException("Некоректні параметри підключення");
        }
        JSONObject jSONObject = new JSONObject(str);
        String strOptString = jSONObject.optString("transport", "v5");
        String string = jSONObject.getString("host");
        String strOptString2 = jSONObject.optString("profile", "auto");
        int i = jSONObject.getInt("port");
        int i2 = jSONObject.getInt("unit");
        if ("modbus-tcp".equals(strOptString)) {
            return new C0000a(string, null, i, i2, strOptString2, true);
        }
        if ("v5".equals(strOptString)) {
            return new C0000a(string, jSONObject.getString("serial"), i, i2, strOptString2, false);
        }
        throw new IllegalArgumentException("Некоректні параметри підключення");
    }

    public static C0000a y(JSONObject jSONObject) throws JSONException {
        String strOptString = jSONObject.optString("profile", "auto");
        if (strOptString.matches("hint:[013]:[0-9]{1,6}:(lv|hv|unknown):(auto|p1-[012]|p3-[01])")) {
            jSONObject.put("profile", strOptString.substring(strOptString.lastIndexOf(58) + 1));
        }
        return x(jSONObject.toString());
    }

    public final int A(String str) {
        return this.d.getInt("poll." + str, this.d.getInt("poll.".concat("default"), 8));
    }

    public final boolean C(long j, C0000a c0000a) {
        C0000a c0000aA;
        return this.h && this.i && this.j && !this.k && !this.l && this.f == null && !L() && c0000a != null && !c0000a.c && this.M == c0000a && this.e.b(j, c0000a) && q() && !d((ConnectivityManager) getSystemService("connectivity")) && (c0000aA = this.G.a(c0000a.d(), c0000a.f)) != null && c0000aA.a().equals(c0000a.a());
    }

    public final void D(C0000a c0000a) {
        String[] strArr = (String[]) Arrays.copyOf(u(c0000a), Q(c0000a));
        x0 x0Var = this.f;
        H0 h0 = x0Var == null ? this.e : x0Var.c[0];
        h0.getClass();
        h0.m = new D0(c0000a, strArr);
        x0 x0Var2 = this.f;
        if (x0Var2 == null || !x0Var2.e) {
            return;
        }
        H0 h1 = x0Var2.c[1];
        C0000a c0000a2 = x0Var2.b[1];
        h1.getClass();
        h1.m = new D0(c0000a2, strArr);
    }

    public final SharedPreferences.Editor E(D0 d0) {
        SharedPreferences.Editor editorPutString = this.d.edit().putString("connections", F(d0).toString());
        C0000a c0000a = d0.f6a;
        return c0000a == null ? editorPutString.remove("connection") : editorPutString.putString("connection", j(c0000a).toString());
    }

    public final boolean G() {
        W0 w0 = this.w;
        if (w0 == null) {
            return false;
        }
        try {
            if (w0.d(W0.c(this))) {
                T0 t0 = this.p;
                String str = w0.e;
                C c = w0.c;
                if (t0.e(str, c.f3a, c.d)) {
                    return true;
                }
            }
        } catch (IOException | RuntimeException unused) {
        }
        return false;
    }

    public final void H(C0000a c0000a, String str, String str2, Map map, boolean z) {
        JSONObject jSONObject = new JSONObject();
        B(jSONObject, "connection", j(c0000a));
        B(jSONObject, "profile", str);
        B(jSONObject, "id", str2);
        B(jSONObject, "values", t(map));
        B(jSONObject, "done", Boolean.valueOf(z));
        o("onIndicatorPreview", jSONObject);
    }

    public final void I(C0000a c0000a, C0008e c0008e, LinkedHashMap linkedHashMap, String str, long j) {
        C0008e c0008e2;
        JSONObject jSONObject = new JSONObject();
        if (str != null) {
            B(jSONObject, "groupId", str);
            B(jSONObject, "cycle", Long.valueOf(j));
        }
        B(jSONObject, "connection", j(c0000a));
        B(jSONObject, "profile", c0008e.f44a);
        B(jSONObject, "slots", M(u(c0000a)));
        if (this.O != c0000a || (c0008e2 = this.P) == null || !c0008e2.a().equals(c0008e.a())) {
            JSONArray jSONArray = new JSONArray();
            for (C0012g c0012g : c0008e.d.values()) {
                JSONObject jSONObject2 = new JSONObject();
                B(jSONObject2, "id", c0012g.b);
                B(jSONObject2, "name", c0012g.c);
                B(jSONObject2, "group", c0012g.d);
                B(jSONObject2, "unit", c0012g.e);
                B(jSONObject2, "selectable", Boolean.valueOf(c0012g.i));
                B(jSONObject2, "period", Long.valueOf(c0012g.h));
                Object obj = c0012g.f48a.get("range");
                if (obj instanceof Map) {
                    B(jSONObject2, "range", new JSONObject((Map) obj));
                }
                JSONArray jSONArray2 = new JSONArray();
                Iterator it = c0012g.f.iterator();
                while (it.hasNext()) {
                    jSONArray2.put(((Integer) it.next()).intValue());
                }
                B(jSONObject2, "registers", jSONArray2);
                jSONArray.put(jSONObject2);
            }
            B(jSONObject, "catalog", jSONArray);
        }
        this.O = c0000a;
        this.P = c0008e;
        B(jSONObject, "values", t(linkedHashMap));
        o("onIndicators", jSONObject);
    }

    public final void J(String str, String str2) {
        K(str, str2, this.M, this.o.a(this.M));
    }

    /* JADX WARN: Code duplicated, block: B:39:0x007f  */
    /* JADX WARN: Code duplicated, block: B:43:0x008e  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final void K(String str, String str2, C0000a c0000a, String str3) {
        if (this.k) {
            return;
        }
        C0005c0 c0005c0 = this.I;
        c0005c0.getClass();
        switch (str.hashCode()) {
            case -1855984298:
                if (str.equals("retrying-transport")) {
                    c0005c0.i(D.j);
                }
                break;
            case -1095382695:
                if (str.equals("permission-denied")) {
                    c0005c0.i(D.l);
                }
                break;
            case -775651656:
                if (str.equals("connecting")) {
                    c0005c0.i(D.h);
                }
                break;
            case -579210487:
                if (str.equals("connected")) {
                    c0005c0.i(D.i);
                }
                break;
            case -517618225:
                if (str.equals("permission")) {
                    c0005c0.i(D.l);
                }
                break;
            case -309554118:
                if (str.equals("retrying")) {
                    c0005c0.i(D.j);
                }
                break;
            case -53480637:
                if (str.equals("profile-required")) {
                    c0005c0.i(D.m);
                }
                break;
            case -28583866:
                if (str.equals("retrying-stale")) {
                    c0005c0.i(D.j);
                }
                break;
            case 96784904:
                if (str.equals("error")) {
                    c0005c0.i(D.k);
                }
                break;
            case 158634593:
                if (str.equals("permission-settings")) {
                    c0005c0.i(D.l);
                }
                break;
        }
        JSONObject jSONObject = new JSONObject();
        B(jSONObject, "kind", str);
        B(jSONObject, "message", str2);
        B(jSONObject, "attempt", str3);
        B(jSONObject, "connection", c0000a == null ? null : j(c0000a));
        o("onConnectionStatus", jSONObject);
    }

    public final boolean L() {
        return this.d.getBoolean("simpleMode", false);
    }

    public final void N(C0000a c0000a) {
        ScheduledFuture scheduledFuture;
        C0 c0;
        int i;
        long j;
        x0 x0Var = this.f;
        if (x0Var == null) {
            H0 h0 = this.e;
            String[] strArr = (String[]) Arrays.copyOf(u(c0000a), Q(c0000a));
            h0.getClass();
            h0.m = new D0(c0000a, strArr);
            H0 h1 = this.e;
            int iA = A(c0000a == null ? "default" : c0000a.b());
            synchronized (h1) {
                try {
                    if (!(iA >= 5 && iA <= 60)) {
                        throw new IllegalArgumentException("interval");
                    }
                    long nanos = TimeUnit.SECONDS.toNanos(iA);
                    if (h1.h && h1.i && !h1.s && h1.j == c0000a) {
                        if (nanos != h1.f11a) {
                            h1.f11a = nanos;
                            if (h1.b != 0 && (scheduledFuture = h1.q) != null) {
                                scheduledFuture.cancel(false);
                                h1.h(h1.g, c0000a, Math.max(0L, nanos - (System.nanoTime() - h1.b)));
                            }
                        }
                        return;
                    }
                    h1.j();
                    h1.f11a = nanos;
                    h1.b = 0L;
                    h1.h = true;
                    h1.i = true;
                    h1.j = c0000a;
                    h1.h(h1.g, c0000a, 0L);
                    return;
                } catch (Throwable th) {
                    throw th;
                }
            }
        }
        MainActivity mainActivity = x0Var.f;
        C0000a[] c0000aArr = x0Var.b;
        int iA2 = mainActivity.A(r(c0000aArr[0], c0000aArr[1]));
        C0 c1 = x0Var.d;
        long jNanoTime = System.nanoTime();
        c1.getClass();
        if (iA2 < 5 || iA2 > 60) {
            throw new IllegalArgumentException("interval");
        }
        long j2 = iA2;
        long nanos2 = TimeUnit.SECONDS.toNanos(j2);
        int i2 = iA2;
        long j3 = c1.d;
        if (nanos2 != j3) {
            if (c1.c) {
                long jMax = (Math.max(0L, jNanoTime - c1.b) / j3) + 1;
                c0 = c1;
                c0.f4a = jMax;
                c0.c = false;
            } else {
                c0 = c1;
            }
            c0.d = nanos2;
        } else {
            c0 = c1;
        }
        if (!c0.c) {
            c0.b = jNanoTime - (c0.f4a * c0.d);
            c0.c = true;
        }
        long j4 = c0.b;
        x0Var.f.D(x0Var.b[0]);
        int i3 = 0;
        while (i3 < 2) {
            H0 h2 = x0Var.c[i3];
            C0000a c0000a2 = x0Var.b[i3];
            synchronized (h2) {
                i = i2;
                if (!(i >= 5 && i <= 60)) {
                    throw new IllegalArgumentException("interval");
                }
                long nanos3 = TimeUnit.SECONDS.toNanos(j2);
                if (h2.h && h2.j == c0000a2 && h2.s) {
                    j = j2;
                    if (h2.t != j4 || h2.f11a != nanos3) {
                    }
                } else {
                    j = j2;
                }
                h2.j();
                h2.f11a = nanos3;
                h2.s = true;
                h2.t = j4;
                h2.h = true;
                h2.i = true;
                h2.j = c0000a2;
                h2.h(h2.g, c0000a2, Math.max(0L, j4 - System.nanoTime()));
                throw th;
            }
            i3++;
            i2 = i;
            j2 = j;
        }
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x0089 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void O(final long r12, final java.lang.String r14) throws java.lang.Throwable {
        /*
            r11 = this;
            a.T0 r0 = r11.p
            boolean r0 = r0.d(r12, r14)
            if (r0 == 0) goto Lc
            a.B r0 = r11.v
            if (r0 == 0) goto Lf
        Lc:
            r2 = r11
            goto L9c
        Lf:
            a.W0 r3 = a.W0.c(r11)     // Catch: java.lang.Exception -> L7e
            r11.w = r3     // Catch: java.lang.Exception -> L7e
            a.C r8 = r3.c     // Catch: java.lang.Exception -> L7e
            a.T0 r1 = r11.p     // Catch: java.lang.Exception -> L7e
            java.lang.String r0 = r3.e     // Catch: java.lang.Exception -> L7e
            int r2 = r11.E     // Catch: java.lang.Exception -> L7e
            monitor-enter(r1)     // Catch: java.lang.Exception -> L7e
            boolean r4 = r1.d(r12, r14)     // Catch: java.lang.Throwable -> L81
            if (r4 == 0) goto L34
            if (r0 == 0) goto L34
            boolean r4 = r0.isEmpty()     // Catch: java.lang.Throwable -> L81
            if (r4 != 0) goto L34
            r7 = 1
            if (r2 < r7) goto L34
            r4 = 65535(0xffff, float:9.1834E-41)
            if (r2 <= r4) goto L36
        L34:
            r2 = r11
            goto L85
        L36:
            r1.c()     // Catch: java.lang.Throwable -> L81
            r1.c = r0     // Catch: java.lang.Throwable -> L81
            r1.f = r8     // Catch: java.lang.Throwable -> L81
            r1.g = r2     // Catch: java.lang.Throwable -> L81
            monitor-exit(r1)     // Catch: java.lang.Exception -> L7e
            java.util.ArrayList r0 = r3.d     // Catch: java.lang.Exception -> L7e
            a.h r1 = new a.h     // Catch: java.lang.Exception -> L7e
            r2 = r11
            r5 = r14
            r6 = r3
            r3 = r12
            r1.<init>(r2, r3, r5, r6)     // Catch: java.lang.Exception -> L7b
            boolean r12 = r2.F     // Catch: java.lang.Exception -> L7b
            if (r12 == 0) goto L5b
            a.B r12 = new a.B     // Catch: java.lang.Exception -> L7b
            java.util.List r13 = java.util.Collections.EMPTY_LIST     // Catch: java.lang.Exception -> L7b
            r14 = 8899(0x22c3, float:1.247E-41)
            r12.<init>(r8, r14, r13, r1)     // Catch: java.lang.Exception -> L7b
            r12.v = r7     // Catch: java.lang.Exception -> L7b
            goto L62
        L5b:
            a.B r12 = new a.B     // Catch: java.lang.Exception -> L7b
            int r13 = r2.E     // Catch: java.lang.Exception -> L7b
            r12.<init>(r8, r13, r0, r1)     // Catch: java.lang.Exception -> L7b
        L62:
            r2.v = r12     // Catch: java.lang.Exception -> L7b
            java.lang.String r13 = "scanning"
            java.lang.String r14 = "Перевіряю IP-адреси…"
            r11.p(r13, r14, r12, r8)     // Catch: java.lang.Exception -> L7b
            java.util.concurrent.ExecutorService r13 = r2.u     // Catch: java.lang.Exception -> L7b
            a.S r1 = new a.S     // Catch: java.lang.Exception -> L7b
            r7 = r5
            r9 = r3
            r4 = r12
            r3 = r6
            r5 = r9
            r1.<init>()     // Catch: java.lang.Exception -> L7b
            r13.execute(r1)     // Catch: java.lang.Exception -> L7b
            return
        L7b:
            r0 = move-exception
        L7c:
            r12 = r0
            goto L8b
        L7e:
            r0 = move-exception
            r2 = r11
            goto L7c
        L81:
            r0 = move-exception
            r2 = r11
        L83:
            r12 = r0
            goto L87
        L85:
            monitor-exit(r1)     // Catch: java.lang.Exception -> L7b
            return
        L87:
            monitor-exit(r1)     // Catch: java.lang.Throwable -> L89
            throw r12     // Catch: java.lang.Exception -> L7b
        L89:
            r0 = move-exception
            goto L83
        L8b:
            java.lang.String r13 = "error"
            boolean r14 = r12 instanceof java.io.IOException
            if (r14 == 0) goto L96
            java.lang.String r12 = r12.getMessage()
            goto L98
        L96:
            java.lang.String r12 = "Не вдалося почати пошук. Перевір дозвіл локальної мережі"
        L98:
            r14 = 0
            r11.p(r13, r12, r14, r14)
        L9c:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: ua.tehnika.monitor.MainActivity.O(long, java.lang.String):void");
    }

    public final void P() {
        JSONObject jSONObject = new JSONObject();
        B(jSONObject, "system", Integer.valueOf(Math.round(getResources().getConfiguration().fontScale * 100.0f)));
        B(jSONObject, "custom", Integer.valueOf(this.d.getInt("fontPercent", 0)));
        o("onAppFontSize", jSONObject);
        o("onSystemLanguage", "uk".equals(getResources().getConfiguration().getLocales().get(0).getLanguage()) ? "uk" : "en");
        o("onSystemTheme", Boolean.valueOf((getResources().getConfiguration().uiMode & 48) == 32));
    }

    public final int Q(C0000a c0000a) {
        int i;
        StringBuilder sb = new StringBuilder("tiles.");
        sb.append(c0000a == null ? "default" : c0000a.b());
        String string = sb.toString();
        Integer numValueOf = this.d.contains(string) ? Integer.valueOf(this.d.getInt(string, 3)) : null;
        Integer numValueOf2 = this.d.contains("tiles.default") ? Integer.valueOf(this.d.getInt("tiles.default", 3)) : null;
        boolean z = this.H;
        String[] strArrU = u(c0000a);
        if (numValueOf != null) {
            return numValueOf.intValue();
        }
        int length = strArrU.length - 1;
        while (true) {
            if (length < 3) {
                i = 3;
                break;
            }
            if (!strArrU[length].isEmpty()) {
                i = ((length / 3) + 1) * 3;
                break;
            }
            length--;
        }
        if (i == 9) {
            return i;
        }
        if (numValueOf2 != null) {
            return numValueOf2.intValue();
        }
        return Math.max(z ? 6 : 3, i);
    }

    public final Socket R(C0000a c0000a, C0000a c0000a2, W0 w0) throws IOException {
        LinkProperties linkProperties;
        if (c0000a == null) {
            throw new IOException("Cancelled");
        }
        ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
        String str = c0000a.f37a;
        InetAddress byName = InetAddress.getByName(str);
        if (w0 != null) {
            W0 w0C = W0.c(this);
            if (w0.d(w0C) && w0C.c.a(str)) {
                return w0C.e();
            }
            throw new IOException("Мережа змінилася. Повтори пошук");
        }
        if (d(connectivityManager) && c0000a == c0000a2) {
            return new Socket();
        }
        if (d(connectivityManager)) {
            W0 w0C2 = W0.c(this);
            if (w0C2.c.a(str)) {
                return w0C2.e();
            }
            throw new IOException("IP поза локальною підмережею Wi-Fi");
        }
        Network network = null;
        int prefixLength = -1;
        for (Network network2 : connectivityManager.getAllNetworks()) {
            NetworkCapabilities networkCapabilities = connectivityManager.getNetworkCapabilities(network2);
            if (networkCapabilities != null && networkCapabilities.hasTransport(1) && !networkCapabilities.hasTransport(4) && (linkProperties = connectivityManager.getLinkProperties(network2)) != null) {
                for (RouteInfo routeInfo : linkProperties.getRoutes()) {
                    if (routeInfo.matches(byName) && routeInfo.getDestination().getPrefixLength() > prefixLength) {
                        prefixLength = routeInfo.getDestination().getPrefixLength();
                        network = network2;
                    }
                }
            }
        }
        if (network != null) {
            return network.getSocketFactory().createSocket();
        }
        throw new IOException("Wi-Fi не підключено. Підключи телефон до мережі логера");
    }

    public final void e() {
        int iRound = this.d.getInt("fontPercent", 0);
        WebSettings settings = this.b.getSettings();
        if (iRound == 0) {
            iRound = Math.round(getResources().getConfiguration().fontScale * 100.0f);
        }
        settings.setTextZoom(iRound);
    }

    public final void f() {
        if (this.k || this.l || !this.h || !this.i || !this.j || this.M == null) {
            return;
        }
        if (q()) {
            N(this.M);
        } else {
            J("permission", "Потрібен доступ до локальної мережі");
            w();
        }
    }

    public final void g() {
        this.t++;
        S0 s0 = this.s;
        this.s = null;
        if (s0 != null) {
            s0.close();
        }
        R0 r0 = this.q;
        r0.d = false;
        r0.b = 0;
    }

    public final void h(boolean z) {
        g();
        if (z) {
            i();
        }
        T0 t0 = this.p;
        synchronized (t0) {
            t0.f27a++;
            t0.d = false;
            t0.b = "";
            t0.c();
        }
        this.l = false;
        B b = this.v;
        this.v = null;
        if (b != null) {
            b.m.set(true);
            b.u.b();
            b.b();
            ExecutorService executorService = b.p;
            if (executorService != null) {
                executorService.shutdownNow();
            }
        }
        this.w = null;
        I0 i0 = this.g;
        i0.b = null;
        i0.c = new String[0];
        if (z) {
            C0000a c0000a = this.G.f6a;
            this.o.c();
            this.x = null;
            if (this.M != c0000a || c0000a == null) {
                this.e.j();
            }
            this.M = c0000a;
            this.N = c0000a;
            this.j = this.M != null;
            f();
        }
    }

    public final void i() {
        x0 x0Var = this.f;
        if (x0Var == null) {
            return;
        }
        this.f = null;
        for (H0 h0 : x0Var.c) {
            h0.close();
        }
        this.O = null;
        this.P = null;
    }

    public final boolean k() {
        W0 w0 = this.x;
        if (w0 == null) {
            return true;
        }
        try {
            return q() && w0.d(W0.c(this));
        } catch (IOException | RuntimeException unused) {
        }
    }

    public final void l(String str, String str2, boolean z) throws Throwable {
        long j;
        if (!this.h || this.k || L()) {
            return;
        }
        this.I.i(D.f);
        if (str2 == null || !str2.matches("[0-9]{1,15}")) {
            return;
        }
        try {
            int i = Integer.parseInt(str);
            if (i < 1 || i > 65535) {
                throw new NumberFormatException();
            }
            i();
            h(false);
            this.o.c();
            this.x = null;
            C0000a c0000a = this.G.f6a;
            this.M = c0000a;
            this.N = c0000a;
            this.j = this.M != null;
            this.l = true;
            this.e.j();
            this.m = str2;
            this.E = i;
            this.F = z;
            T0 t0 = this.p;
            synchronized (t0) {
                t0.f27a++;
                t0.b = str2;
                t0.d = true;
                t0.c();
                j = t0.f27a;
            }
            this.D = j;
            p("scanning", "Визначаю підмережу…", null, null);
            if (q()) {
                O(this.D, str2);
            } else {
                w();
            }
        } catch (Exception unused) {
            h(false);
            this.m = str2;
            this.F = z;
            p("error", "Порт має бути від 1 до 65535", null, null);
        }
    }

    public final void m(String str, String str2) {
        JSONObject jSONObjectN = n();
        B(jSONObjectN, "action", str);
        B(jSONObjectN, "error", str2);
        o("onDisplayPreferences", jSONObjectN);
    }

    public final JSONObject n() {
        JSONObject jSONObject = new JSONObject();
        JSONObject jSONObject2 = new JSONObject();
        JSONObject jSONObject3 = new JSONObject();
        Iterator<Map.Entry<String, ?>> it = this.d.getAll().entrySet().iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Map.Entry<String, ?> next = it.next();
            String key = next.getKey();
            if (key.startsWith("poll.")) {
                B(jSONObject2, key.substring(5), next.getValue());
            }
            if (key.startsWith("tiles.")) {
                B(jSONObject3, key.substring(6), next.getValue());
            }
        }
        ArrayList arrayListB = this.G.b();
        int size = arrayListB.size();
        int i = 0;
        while (true) {
            String strB = "default";
            if (i >= size) {
                break;
            }
            Object obj = arrayListB.get(i);
            i++;
            C0000a c0000a = (C0000a) obj;
            if (c0000a != null) {
                strB = c0000a.b();
            }
            B(jSONObject3, strB, Integer.valueOf(Q(c0000a)));
        }
        if (!jSONObject3.has("default")) {
            B(jSONObject3, "default", Integer.valueOf(this.H ? 6 : 3));
        }
        B(jSONObject, "poll", jSONObject2);
        B(jSONObject, "counts", jSONObject3);
        B(jSONObject, "simple", Boolean.valueOf(L()));
        return jSONObject;
    }

    public final void o(String str, Object obj) {
        String string;
        if (!this.i || this.b == null || isDestroyed()) {
            return;
        }
        if ((obj instanceof JSONObject) || (obj instanceof JSONArray)) {
            string = obj.toString();
        } else if ((obj instanceof Boolean) || (obj instanceof Number)) {
            string = String.valueOf(obj);
        } else {
            string = obj == null ? "null" : JSONObject.quote(String.valueOf(obj));
        }
        this.b.evaluateJavascript("window." + str + " && window." + str + "(" + string.replace("\u2028", "\\u2028").replace("\u2029", "\\u2029") + ")", null);
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        WebView webView = this.b;
        if (webView == null) {
            finish();
        } else {
            webView.evaluateJavascript("window.handleBack ? window.handleBack() : false", new N(this));
        }
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        if (this.b != null) {
            e();
        }
        P();
    }

    /* JADX WARN: Type inference failed for: r0v5, types: [a.M] */
    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        C0000a c0000aY;
        super.onCreate(bundle);
        this.d = getSharedPreferences("monitor", 0);
        if (Build.VERSION.SDK_INT >= 33) {
            setRecentsScreenshotEnabled(false);
        }
        this.I.i(D.f5a);
        if (this.d.getAll().isEmpty()) {
            this.d.edit().putBoolean("install022.english", true).putBoolean("dashboard020.newInstall", true).apply();
        }
        Map<String, ?> all = this.d.getAll();
        this.H = all.containsKey("dashboard020.newInstall") ? Boolean.TRUE.equals(all.get("dashboard020.newInstall")) : all.isEmpty();
        if (!this.d.contains("dashboard020.newInstall")) {
            this.d.edit().putBoolean("dashboard020.newInstall", this.H).apply();
        }
        ArrayList arrayList = new ArrayList();
        try {
            c0000aY = y(new JSONObject(this.d.getString("connection", "")));
        } catch (Exception unused) {
            c0000aY = null;
        }
        try {
            JSONArray jSONArray = new JSONArray(this.d.getString("connections", "[]"));
            for (int i = 0; i < jSONArray.length(); i++) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    try {
                        arrayList.add(y(jSONObjectOptJSONObject));
                    } catch (Exception unused2) {
                    }
                }
            }
        } catch (Exception unused3) {
        }
        D0 d0 = new D0(arrayList, c0000aY);
        this.G = d0;
        if (d0.b().isEmpty() && L()) {
            this.d.edit().remove("simpleScope").remove("simpleMode").apply();
        }
        C0000a c0000a = this.G.f6a;
        this.M = c0000a;
        this.N = c0000a;
        this.j = this.M != null;
        this.e = new H0(new C0005c0(this), new C0005c0(this));
        this.g = new I0(new C0005c0(this));
        ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
        this.y = new C0007d0(this, 0);
        connectivityManager.registerNetworkCallback(new NetworkRequest.Builder().removeCapability(14).addTransportType(1).addCapability(15).build(), this.y, this.f85a);
        this.z = new C0007d0(this, 1);
        this.B = d(connectivityManager);
        connectivityManager.registerDefaultNetworkCallback(this.z, this.f85a);
        WebView webView = new WebView(this);
        this.b = webView;
        webView.setDefaultFocusHighlightEnabled(false);
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.addView(this.b, new FrameLayout.LayoutParams(-1, -1));
        frameLayout.setBackgroundColor(-16777216);
        int i2 = Build.VERSION.SDK_INT;
        if (i2 < 33) {
            View view = new View(this);
            this.K = view;
            view.setBackgroundColor(Color.rgb(26, 34, 31));
            this.K.setVisibility(8);
            frameLayout.addView(this.K, new FrameLayout.LayoutParams(-1, -1));
        }
        setContentView(frameLayout);
        WebSettings settings = this.b.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setAllowFileAccess(false);
        settings.setAllowContentAccess(false);
        settings.setSupportMultipleWindows(false);
        settings.setMediaPlaybackRequiresUserGesture(true);
        settings.setMixedContentMode(1);
        e();
        this.b.setBackgroundColor(-16777216);
        this.b.addJavascriptInterface(new C0034r0(this), "Native");
        this.b.setWebViewClient(new C0009e0(this));
        Window window = getWindow();
        if (i2 >= 30) {
            window.setDecorFitsSystemWindows(false);
        } else {
            window.getDecorView().setSystemUiVisibility(1792);
        }
        window.setStatusBarColor(0);
        window.setNavigationBarColor(0);
        if (i2 >= 28) {
            window.setNavigationBarDividerColor(0);
        }
        if (i2 >= 29) {
            window.setStatusBarContrastEnforced(false);
            window.setNavigationBarContrastEnforced(false);
        }
        frameLayout.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: a.O
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view2, WindowInsets windowInsets) {
                int systemWindowInsetLeft;
                int systemWindowInsetTop;
                int systemWindowInsetRight;
                int i3;
                int i4;
                int i5 = MainActivity.Q;
                MainActivity mainActivity = this.f18a;
                int i6 = Build.VERSION.SDK_INT;
                if (i6 >= 30) {
                    Insets insets = windowInsets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                    systemWindowInsetLeft = insets.left;
                    systemWindowInsetTop = insets.top;
                    systemWindowInsetRight = insets.right;
                    i4 = insets.bottom;
                    i3 = windowInsets.getInsets(WindowInsets.Type.ime()).bottom;
                } else {
                    systemWindowInsetLeft = windowInsets.getSystemWindowInsetLeft();
                    systemWindowInsetTop = windowInsets.getSystemWindowInsetTop();
                    systemWindowInsetRight = windowInsets.getSystemWindowInsetRight();
                    int systemWindowInsetBottom = windowInsets.getSystemWindowInsetBottom();
                    int iMin = Math.min(systemWindowInsetBottom, windowInsets.getStableInsetBottom());
                    if (systemWindowInsetBottom <= iMin) {
                        systemWindowInsetBottom = 0;
                    }
                    i3 = systemWindowInsetBottom;
                    i4 = iMin;
                }
                boolean z = i3 > i4;
                if (!z) {
                    i3 = 0;
                }
                view2.setPadding(0, 0, 0, i3);
                JSONObject jSONObject = new JSONObject();
                mainActivity.c = jSONObject;
                MainActivity.B(jSONObject, "top", Integer.valueOf(systemWindowInsetTop));
                MainActivity.B(mainActivity.c, "left", Integer.valueOf(systemWindowInsetLeft));
                MainActivity.B(mainActivity.c, "right", Integer.valueOf(systemWindowInsetRight));
                MainActivity.B(mainActivity.c, "bottom", Integer.valueOf(z ? 0 : i4));
                mainActivity.o("onSystemInsets", mainActivity.c);
                if (i6 >= 30) {
                    return WindowInsets.CONSUMED;
                }
                WindowInsets windowInsetsConsumeStableInsets = windowInsets.consumeSystemWindowInsets().consumeStableInsets();
                return i6 >= 28 ? windowInsetsConsumeStableInsets.consumeDisplayCutout() : windowInsetsConsumeStableInsets;
            }
        });
        frameLayout.requestApplyInsets();
        if (i2 >= 33) {
            getOnBackInvokedDispatcher().registerOnBackInvokedCallback(0, new OnBackInvokedCallback() { // from class: a.M
                @Override // android.window.OnBackInvokedCallback
                public final void onBackInvoked() {
                    MainActivity mainActivity = this.f15a;
                    int i3 = MainActivity.Q;
                    WebView webView2 = mainActivity.b;
                    if (webView2 == null) {
                        mainActivity.finish();
                    } else {
                        webView2.evaluateJavascript("window.handleBack ? window.handleBack() : false", new N(mainActivity));
                    }
                }
            });
        }
        this.b.loadUrl("https://appassets.androidplatform.net/assets/index.html");
    }

    @Override // android.app.Activity
    public void onDestroy() {
        this.i = false;
        i();
        h(false);
        this.u.shutdownNow();
        this.r.shutdownNow();
        ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
        ConnectivityManager.NetworkCallback[] networkCallbackArr = {this.y, this.z};
        for (int i = 0; i < 2; i++) {
            ConnectivityManager.NetworkCallback networkCallback = networkCallbackArr[i];
            if (networkCallback != null) {
                try {
                    connectivityManager.unregisterNetworkCallback(networkCallback);
                } catch (IllegalArgumentException unused) {
                }
            }
        }
        this.z = null;
        this.y = null;
        H0 h0 = this.e;
        if (h0 != null) {
            h0.close();
        }
        this.f85a.removeCallbacksAndMessages(null);
        WebView webView = this.b;
        if (webView != null) {
            webView.removeJavascriptInterface("Native");
            this.b.destroy();
            this.b = null;
        }
        super.onDestroy();
    }

    @Override // android.app.Activity
    public void onPause() {
        this.L = false;
        if (this.K != null && !isInMultiWindowMode()) {
            this.K.setVisibility(0);
        }
        AlertDialog alertDialog = this.J;
        if (alertDialog != null) {
            alertDialog.dismiss();
        }
        super.onPause();
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == 41) {
            I0 i0 = this.g;
            i0.e = false;
            Runnable runnable = i0.b;
            i0.b = null;
            if (runnable == null) {
                return;
            }
            for (String str : i0.c) {
                if (Arrays.asList(i0.d).contains(str)) {
                    MainActivity mainActivity = (MainActivity) i0.f12a.f41a;
                    if (mainActivity.checkSelfPermission(str) != 0) {
                        if (mainActivity.f != null) {
                            b(mainActivity);
                            return;
                        } else if (mainActivity.l) {
                            mainActivity.h(false);
                            mainActivity.p("permission-denied", "Android не надав доступ до локальної мережі", null, null);
                            return;
                        } else {
                            mainActivity.j = false;
                            mainActivity.J("permission-denied", "Android не надав доступ до локальної мережі. Повтори підключення");
                            return;
                        }
                    }
                }
            }
            i0.b(i0.c, runnable);
        }
    }

    @Override // android.app.Activity
    public void onResume() {
        super.onResume();
        this.h = true;
        this.L = true;
        this.I.i(D.b);
        View view = this.K;
        if (view != null) {
            view.setVisibility(8);
        }
        WebView webView = this.b;
        if (webView != null) {
            webView.onResume();
            this.b.resumeTimers();
        }
        if (this.i) {
            P();
            o("onAppResumed", Long.valueOf(SystemClock.elapsedRealtime()));
            if (this.g.e) {
                return;
            }
            f();
        }
    }

    @Override // android.app.Activity
    public void onStop() {
        this.I.i(D.c);
        x0 x0Var = this.f;
        if (x0Var != null) {
            x0Var.b();
        }
        if (this.l) {
            h(false);
            p("paused", "Пошук призупинено. Натисни «Повторити пошук»", null, null);
        }
        this.h = false;
        g();
        H0 h0 = this.e;
        if (h0 != null) {
            h0.j();
        }
        I0 i0 = this.g;
        if (i0 != null) {
            i0.b = null;
            i0.c = new String[0];
        }
        o("onAppPaused", Boolean.TRUE);
        WebView webView = this.b;
        if (webView != null) {
            webView.onPause();
            this.b.pauseTimers();
        }
        super.onStop();
    }

    public final void p(String str, String str2, B b, C c) {
        if ("error".equals(str)) {
            this.I.i(D.g);
        }
        JSONObject jSONObject = new JSONObject();
        B(jSONObject, "requestId", this.m);
        B(jSONObject, "transport", this.F ? "modbus-tcp" : "v5");
        B(jSONObject, "port", Integer.valueOf(this.E));
        B(jSONObject, "phase", str);
        B(jSONObject, "text", str2);
        B(jSONObject, "network", c == null ? "" : c.b);
        int i = 0;
        B(jSONObject, "checked", Integer.valueOf(b == null ? 0 : b.n.get()));
        B(jSONObject, "total", Integer.valueOf(b == null ? 0 : b.b.size()));
        B(jSONObject, "limited", Boolean.valueOf(c != null && c.e));
        B(jSONObject, "timeLimited", Boolean.valueOf(b != null && b.r));
        JSONArray jSONArray = new JSONArray();
        if (b != null) {
            ArrayList arrayListH = b.h();
            int size = arrayListH.size();
            while (i < size) {
                Object obj = arrayListH.get(i);
                i++;
                A a2 = (A) obj;
                JSONObject jSONObject2 = new JSONObject();
                B(jSONObject2, "host", a2.f0a);
                B(jSONObject2, "serial", a2.b);
                B(jSONObject2, "kind", a2.c);
                B(jSONObject2, "name", a2.d);
                B(jSONObject2, "source", a2.e);
                if (!this.F && a2.a()) {
                    B(jSONObject2, "early", Boolean.TRUE);
                }
                if (this.F) {
                    B(jSONObject2, "port", Integer.valueOf(a2.f));
                }
                jSONArray.put(jSONObject2);
            }
        }
        B(jSONObject, "items", jSONArray);
        o("onLanScan", jSONObject);
    }

    public final boolean q() {
        for (String str : I0.a(Build.VERSION.SDK_INT, getApplicationInfo().targetSdkVersion)) {
            if (checkSelfPermission(str) != 0) {
                return false;
            }
        }
        return true;
    }

    public final String[] u(C0000a c0000a) {
        if (c0000a == null || !this.d.contains(s(c0000a))) {
            String[] strArr = new String[9];
            Arrays.fill(strArr, "");
            return strArr;
        }
        String[] strArr2 = new String[9];
        Arrays.fill(strArr2, "");
        try {
            JSONArray jSONArray = new JSONArray(this.d.getString(s(c0000a), "[]"));
            for (int i = 0; i < 9; i++) {
                String strOptString = jSONArray.optString(i, "");
                if (AbstractC0028o.j(strOptString)) {
                    strArr2[i] = strOptString;
                }
            }
        } catch (ClassCastException | JSONException unused) {
        }
        return strArr2;
    }

    public final void v() {
        if (this.l) {
            h(false);
            p("error", "Мережа змінилася. Повтори пошук", null, null);
        }
    }

    public final void w() {
        JSONObject jSONObject = new JSONObject();
        B(jSONObject, "requestId", this.l ? this.m : "");
        B(jSONObject, "attempt", this.l ? "" : this.o.a(this.M));
        o("onPermissionNeeded", jSONObject);
    }

    public final String z() {
        x0 x0Var = this.f;
        if (x0Var == null) {
            C0000a c0000a = this.k ? null : this.G.f6a;
            return c0000a == null ? "default" : c0000a.b();
        }
        C0000a[] c0000aArr = x0Var.b;
        return r(c0000aArr[0], c0000aArr[1]);
    }
}
