package ua.tehnika.monitor;

import a.A;
import a.AbstractC0028o;
import a.B0;
import a.C0000a;
import a.C0002b;
import a.C0008e;
import a.C0009e0;
import a.C0011f0;
import a.C0012g;
import a.C0013g0;
import a.C0014h;
import a.C0026n;
import a.C0040u0;
import a.D;
import a.E;
import a.F;
import a.G;
import a.G0;
import a.H0;
import a.L0;
import a.M0;
import a.O0;
import a.P;
import a.Q0;
import a.RunnableC0023l0;
import a.RunnableC0041v;
import a.V0;
import a.W0;
import a.X0;
import a.c1;
import a.d1;
import a.e1;
import a.f1;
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
import android.net.wifi.WifiManager;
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
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArraySet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class MainActivity extends Activity {
    public static final /* synthetic */ int T = 0;
    public C0011f0 A;
    public C0011f0 B;
    public final CopyOnWriteArraySet C;
    public boolean D;
    public final RunnableC0023l0 E;
    public volatile long F;
    public int G;
    public boolean H;
    public H0 I;
    public boolean J;
    public final G K;
    public AlertDialog L;
    public View M;
    public boolean N;
    public volatile C0000a O;
    public volatile C0000a P;
    public C0000a Q;
    public C0008e R;
    public boolean S;
    public WebView b;
    public JSONObject c;
    public SharedPreferences d;
    public L0 e;
    public B0 f;
    public M0 g;
    public boolean h;
    public boolean i;
    public boolean j;
    public boolean k;
    public boolean l;
    public long n;
    public final C0002b o;
    public final X0 p;
    public final V0 q;
    public final ExecutorService r;
    public W0 s;
    public long t;
    public final ExecutorService u;
    public volatile D v;
    public volatile f1 w;
    public volatile e1 x;
    public final ExecutorService y;
    public d1 z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Handler f92a = new Handler(Looper.getMainLooper());
    public String m = "";

    public MainActivity() {
        C0002b c0002b = new C0002b();
        c0002b.f40a = "";
        this.o = c0002b;
        this.p = new X0();
        V0 v0 = new V0();
        v0.f29a = "";
        this.q = v0;
        this.r = Executors.newSingleThreadExecutor();
        this.u = Executors.newSingleThreadExecutor();
        this.y = Executors.newSingleThreadExecutor();
        this.C = new CopyOnWriteArraySet();
        this.E = new RunnableC0023l0(this, 7);
        this.G = 8899;
        this.K = new G();
    }

    public static C0000a C(String str) throws JSONException {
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

    public static C0000a D(JSONObject jSONObject) throws JSONException {
        String strOptString = jSONObject.optString("profile", "auto");
        if (strOptString.matches("hint:[013]:[0-9]{1,6}:(lv|hv|unknown):(auto|p1-[012]|p3-[01])")) {
            jSONObject.put("profile", strOptString.substring(strOptString.lastIndexOf(58) + 1));
        }
        return C(jSONObject.toString());
    }

    public static void G(JSONObject jSONObject, String str, Object obj) {
        if (obj == null) {
            try {
                obj = JSONObject.NULL;
            } catch (JSONException unused) {
                return;
            }
        }
        jSONObject.put(str, obj);
    }

    public static JSONArray K(H0 h0) {
        JSONArray jSONArray = new JSONArray();
        ArrayList arrayListB = h0.b();
        int size = arrayListB.size();
        int i = 0;
        while (i < size) {
            Object obj = arrayListB.get(i);
            i++;
            jSONArray.put(m((C0000a) obj));
        }
        return jSONArray;
    }

    public static JSONArray R(String[] strArr) {
        JSONArray jSONArray = new JSONArray();
        for (String str : strArr) {
            jSONArray.put(str);
        }
        return jSONArray;
    }

    public static boolean a(MainActivity mainActivity, C0000a c0000a, String str, int i) {
        if (mainActivity.i && mainActivity.h && mainActivity.N && !mainActivity.k && !mainActivity.l && mainActivity.j && (mainActivity.x == null || !"vpn".equals(mainActivity.x.c))) {
            int iX = mainActivity.X();
            if (iX == 1) {
                JSONObject jSONObject = new JSONObject();
                G(jSONObject, "connection", m(c0000a));
                if (str == null) {
                    G(jSONObject, "attempt", mainActivity.o.a(c0000a));
                    if (mainActivity.A(c0000a)) {
                        G(jSONObject, "manualVpn", Boolean.TRUE);
                    }
                } else {
                    G(jSONObject, "groupId", str);
                    G(jSONObject, "member", Integer.valueOf(i));
                }
                mainActivity.S = true;
                mainActivity.r("onWifiDisabled", jSONObject);
                return true;
            }
            if (iX == 3) {
                mainActivity.l();
                return false;
            }
        }
        return false;
    }

    public static JSONObject b(C0000a c0000a, Q0 q0, O0 o0, LinkedHashMap linkedHashMap, long j) {
        JSONObject jSONObject = new JSONObject();
        JSONObject jSONObject2 = new JSONObject();
        G(jSONObject, "connection", m(c0000a));
        G(jSONObject, "profile", q0.f22a);
        G(jSONObject, "profileLabel", q0.b);
        G(jSONObject, "inverterSerial", o0.d);
        G(jSONObject, "nominal", o0.e);
        G(jSONObject, "mppts", Integer.valueOf(o0.b));
        G(jSONObject, "at", Long.valueOf(j));
        for (Map.Entry entry : linkedHashMap.entrySet()) {
            G(jSONObject2, (String) entry.getKey(), entry.getValue());
        }
        G(jSONObject, "values", jSONObject2);
        return jSONObject;
    }

    public static void c(MainActivity mainActivity) {
        mainActivity.j = false;
        B0 b0 = mainActivity.f;
        if (b0 != null) {
            b0.b();
            for (int i = 0; i < 2; i++) {
                B0 b1 = mainActivity.f;
                long j = b1.c[i].u;
                JSONObject jSONObject = new JSONObject();
                b1.c(jSONObject, i, j);
                G(jSONObject, "kind", "permission-denied");
                G(jSONObject, "message", "Android не надав доступ до локальної мережі");
                b1.f.r("onGroupStatus", jSONObject);
            }
        }
    }

    public static void d(MainActivity mainActivity, Network network) {
        d1 d1Var = mainActivity.z;
        if (d1Var != null && !d1Var.a(mainActivity)) {
            mainActivity.z();
            return;
        }
        f1 f1Var = mainActivity.w;
        if (!mainActivity.l || f1Var == null) {
            return;
        }
        if ((network.equals(f1Var.f53a) || network.equals(f1Var.b)) && !mainActivity.L()) {
            mainActivity.z();
        }
    }

    public static void e(MainActivity mainActivity) {
        Handler handler = mainActivity.f92a;
        RunnableC0023l0 runnableC0023l0 = mainActivity.E;
        handler.removeCallbacks(runnableC0023l0);
        handler.postDelayed(runnableC0023l0, 200L);
    }

    public static boolean f(ConnectivityManager connectivityManager) {
        Network activeNetwork = connectivityManager.getActiveNetwork();
        NetworkCapabilities networkCapabilities = activeNetwork == null ? null : connectivityManager.getNetworkCapabilities(activeNetwork);
        return networkCapabilities != null && networkCapabilities.hasTransport(4);
    }

    public static JSONObject m(C0000a c0000a) {
        JSONObject jSONObject = new JSONObject();
        G(jSONObject, "host", c0000a.f38a);
        G(jSONObject, "serial", c0000a.d());
        G(jSONObject, "transport", c0000a.c ? "modbus-tcp" : "v5");
        G(jSONObject, "port", Integer.valueOf(c0000a.e));
        G(jSONObject, "unit", Integer.valueOf(c0000a.f));
        G(jSONObject, "profile", c0000a.b);
        return jSONObject;
    }

    public static String v(C0000a c0000a, C0000a c0000a2) {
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

    public static String w(C0000a c0000a) {
        return "indicator." + c0000a.b();
    }

    public static JSONObject x(Map map) {
        JSONObject jSONObject = new JSONObject();
        for (Map.Entry entry : map.entrySet()) {
            C0026n c0026n = (C0026n) entry.getValue();
            JSONObject jSONObject2 = new JSONObject();
            Object jSONArray = c0026n.f67a;
            if (jSONArray instanceof List) {
                jSONArray = new JSONArray((Collection) c0026n.f67a);
            }
            G(jSONObject2, "value", jSONArray);
            G(jSONObject2, "at", Long.valueOf(c0026n.b));
            Integer num = c0026n.c;
            if (num != null) {
                G(jSONObject2, "settingWord", num);
            }
            G(jSONObject, (String) entry.getKey(), jSONObject2);
        }
        return jSONObject;
    }

    public final boolean A(C0000a c0000a) {
        return this.o.d(c0000a, this.x != null) && f((ConnectivityManager) getSystemService("connectivity"));
    }

    public final void B() {
        JSONObject jSONObject = new JSONObject();
        G(jSONObject, "requestId", this.l ? this.m : "");
        G(jSONObject, "attempt", this.l ? "" : this.o.a(this.O));
        r("onPermissionNeeded", jSONObject);
    }

    public final String E() {
        B0 b0 = this.f;
        if (b0 == null) {
            C0000a c0000a = this.k ? null : this.I.f11a;
            return c0000a == null ? "default" : c0000a.b();
        }
        C0000a[] c0000aArr = b0.b;
        return v(c0000aArr[0], c0000aArr[1]);
    }

    public final int F(String str) {
        return this.d.getInt("poll." + str, this.d.getInt("poll.".concat("default"), 8));
    }

    public final boolean H(long j, C0000a c0000a) {
        C0000a c0000aA;
        return this.h && this.i && this.j && !this.k && !this.l && this.f == null && !Q() && c0000a != null && !c0000a.c && this.O == c0000a && this.e.b(j, c0000a) && u() && !f((ConnectivityManager) getSystemService("connectivity")) && (c0000aA = this.I.a(c0000a.d(), c0000a.f)) != null && c0000aA.a().equals(c0000a.a());
    }

    public final void I(C0000a c0000a) {
        String[] strArr = (String[]) Arrays.copyOf(y(c0000a), V(c0000a));
        B0 b0 = this.f;
        L0 l0 = b0 == null ? this.e : b0.c[0];
        l0.getClass();
        l0.m = new H0(c0000a, strArr);
        B0 b1 = this.f;
        if (b1 == null || !b1.e) {
            return;
        }
        L0 l1 = b1.c[1];
        C0000a c0000a2 = b1.b[1];
        l1.getClass();
        l1.m = new H0(c0000a2, strArr);
    }

    public final SharedPreferences.Editor J(H0 h0) {
        SharedPreferences.Editor editorPutString = this.d.edit().putString("connections", K(h0).toString());
        C0000a c0000a = h0.f11a;
        return c0000a == null ? editorPutString.remove("connection") : editorPutString.putString("connection", m(c0000a).toString());
    }

    public final boolean L() {
        d1 d1Var = this.z;
        if (d1Var != null) {
            return d1Var.a(this);
        }
        f1 f1Var = this.w;
        if (f1Var == null) {
            return false;
        }
        try {
            if (f1Var.d(f1.c(this))) {
                X0 x0 = this.p;
                String str = f1Var.e;
                E e = f1Var.c;
                if (x0.e(str, e.f5a, e.e)) {
                    return true;
                }
            }
        } catch (IOException | RuntimeException unused) {
        }
        return false;
    }

    public final void M(C0000a c0000a, String str, String str2, Map map, boolean z) {
        JSONObject jSONObject = new JSONObject();
        G(jSONObject, "connection", m(c0000a));
        G(jSONObject, "profile", str);
        G(jSONObject, "id", str2);
        G(jSONObject, "values", x(map));
        G(jSONObject, "done", Boolean.valueOf(z));
        r("onIndicatorPreview", jSONObject);
    }

    public final void N(C0000a c0000a, C0008e c0008e, LinkedHashMap linkedHashMap, String str, long j) {
        C0008e c0008e2;
        JSONObject jSONObject = new JSONObject();
        if (str != null) {
            G(jSONObject, "groupId", str);
            G(jSONObject, "cycle", Long.valueOf(j));
        }
        G(jSONObject, "connection", m(c0000a));
        G(jSONObject, "profile", c0008e.f48a);
        G(jSONObject, "slots", R(y(c0000a)));
        if (this.Q != c0000a || (c0008e2 = this.R) == null || !c0008e2.a().equals(c0008e.a())) {
            JSONArray jSONArray = new JSONArray();
            for (C0012g c0012g : c0008e.d.values()) {
                JSONObject jSONObject2 = new JSONObject();
                G(jSONObject2, "id", c0012g.b);
                G(jSONObject2, "name", c0012g.c);
                G(jSONObject2, "group", c0012g.d);
                G(jSONObject2, "unit", c0012g.e);
                G(jSONObject2, "selectable", Boolean.valueOf(c0012g.i));
                G(jSONObject2, "period", Long.valueOf(c0012g.h));
                Object obj = c0012g.f54a.get("range");
                if (obj instanceof Map) {
                    G(jSONObject2, "range", new JSONObject((Map) obj));
                }
                JSONArray jSONArray2 = new JSONArray();
                Iterator it = c0012g.f.iterator();
                while (it.hasNext()) {
                    jSONArray2.put(((Integer) it.next()).intValue());
                }
                G(jSONObject2, "registers", jSONArray2);
                jSONArray.put(jSONObject2);
            }
            G(jSONObject, "catalog", jSONArray);
        }
        this.Q = c0000a;
        this.R = c0008e;
        G(jSONObject, "values", x(linkedHashMap));
        r("onIndicators", jSONObject);
    }

    public final void O(String str, String str2) {
        P(str, str2, this.O, this.o.a(this.O));
    }

    /* JADX WARN: Code duplicated, block: B:48:0x009f  */
    /* JADX WARN: Code duplicated, block: B:52:0x00ac  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final void P(String str, String str2, C0000a c0000a, String str3) {
        if (this.k) {
            return;
        }
        if ("retrying-transport".equals(str) && (A(c0000a) || (this.x != null && "vpn".equals(this.x.c)))) {
            str2 = "Логер не відповів. Перевір IP, порт і доступ VPN до мережі логера.";
        }
        G g = this.K;
        g.getClass();
        switch (str.hashCode()) {
            case -1855984298:
                if (str.equals("retrying-transport")) {
                    g.c(F.j);
                }
                break;
            case -1095382695:
                if (str.equals("permission-denied")) {
                    g.c(F.l);
                }
                break;
            case -775651656:
                if (str.equals("connecting")) {
                    g.c(F.h);
                }
                break;
            case -579210487:
                if (str.equals("connected")) {
                    g.c(F.i);
                }
                break;
            case -517618225:
                if (str.equals("permission")) {
                    g.c(F.l);
                }
                break;
            case -309554118:
                if (str.equals("retrying")) {
                    g.c(F.j);
                }
                break;
            case -53480637:
                if (str.equals("profile-required")) {
                    g.c(F.m);
                }
                break;
            case -28583866:
                if (str.equals("retrying-stale")) {
                    g.c(F.j);
                }
                break;
            case 96784904:
                if (str.equals("error")) {
                    g.c(F.k);
                }
                break;
            case 158634593:
                if (str.equals("permission-settings")) {
                    g.c(F.l);
                }
                break;
        }
        JSONObject jSONObject = new JSONObject();
        G(jSONObject, "kind", str);
        G(jSONObject, "message", str2);
        G(jSONObject, "attempt", str3);
        G(jSONObject, "connection", c0000a == null ? null : m(c0000a));
        r("onConnectionStatus", jSONObject);
    }

    public final boolean Q() {
        return this.d.getBoolean("simpleMode", false);
    }

    public final void S(C0000a c0000a) {
        ScheduledFuture scheduledFuture;
        G0 g0;
        int i;
        long j;
        B0 b0 = this.f;
        if (b0 == null) {
            L0 l0 = this.e;
            String[] strArr = (String[]) Arrays.copyOf(y(c0000a), V(c0000a));
            l0.getClass();
            l0.m = new H0(c0000a, strArr);
            L0 l1 = this.e;
            int iF = F(c0000a == null ? "default" : c0000a.b());
            synchronized (l1) {
                try {
                    if (!(iF >= 5 && iF <= 60)) {
                        throw new IllegalArgumentException("interval");
                    }
                    long nanos = TimeUnit.SECONDS.toNanos(iF);
                    if (l1.h && l1.i && !l1.s && l1.j == c0000a) {
                        if (nanos != l1.f15a) {
                            l1.f15a = nanos;
                            if (l1.b != 0 && (scheduledFuture = l1.q) != null) {
                                scheduledFuture.cancel(false);
                                l1.h(l1.g, c0000a, Math.max(0L, nanos - (System.nanoTime() - l1.b)));
                            }
                        }
                        return;
                    }
                    l1.j();
                    l1.f15a = nanos;
                    l1.b = 0L;
                    l1.h = true;
                    l1.i = true;
                    l1.j = c0000a;
                    l1.h(l1.g, c0000a, 0L);
                    return;
                } catch (Throwable th) {
                    throw th;
                }
            }
        }
        MainActivity mainActivity = b0.f;
        C0000a[] c0000aArr = b0.b;
        int iF2 = mainActivity.F(v(c0000aArr[0], c0000aArr[1]));
        G0 g1 = b0.d;
        long jNanoTime = System.nanoTime();
        g1.getClass();
        if (iF2 < 5 || iF2 > 60) {
            throw new IllegalArgumentException("interval");
        }
        long j2 = iF2;
        long nanos2 = TimeUnit.SECONDS.toNanos(j2);
        int i2 = iF2;
        long j3 = g1.d;
        if (nanos2 != j3) {
            if (g1.c) {
                long jMax = (Math.max(0L, jNanoTime - g1.b) / j3) + 1;
                g0 = g1;
                g0.f9a = jMax;
                g0.c = false;
            } else {
                g0 = g1;
            }
            g0.d = nanos2;
        } else {
            g0 = g1;
        }
        if (!g0.c) {
            g0.b = jNanoTime - (g0.f9a * g0.d);
            g0.c = true;
        }
        long j4 = g0.b;
        b0.f.I(b0.b[0]);
        int i3 = 0;
        while (i3 < 2) {
            L0 l2 = b0.c[i3];
            C0000a c0000a2 = b0.b[i3];
            synchronized (l2) {
                i = i2;
                if (!(i >= 5 && i <= 60)) {
                    throw new IllegalArgumentException("interval");
                }
                long nanos3 = TimeUnit.SECONDS.toNanos(j2);
                if (l2.h && l2.j == c0000a2 && l2.s) {
                    j = j2;
                    if (l2.t != j4 || l2.f15a != nanos3) {
                    }
                } else {
                    j = j2;
                }
                l2.j();
                l2.f15a = nanos3;
                l2.s = true;
                l2.t = j4;
                l2.h = true;
                l2.i = true;
                l2.j = c0000a2;
                l2.h(l2.g, c0000a2, Math.max(0L, j4 - System.nanoTime()));
                throw th;
            }
            i3++;
            i2 = i;
            j2 = j;
        }
    }

    public final void T(final long j, final String str) {
        final D d;
        if (this.p.d(j, str) && this.v == null && this.z == null) {
            try {
                ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
                Network activeNetwork = connectivityManager.getActiveNetwork();
                NetworkCapabilities networkCapabilities = activeNetwork == null ? null : connectivityManager.getNetworkCapabilities(activeNetwork);
                if (!this.H && networkCapabilities != null && networkCapabilities.hasTransport(4)) {
                    d1 d1Var = new d1(this, activeNetwork, this.I.b(), this.d.getString("vpnLan", ""), this.G);
                    this.z = d1Var;
                    this.w = d1Var.c;
                    s(d1Var);
                    D d2 = d1Var.e;
                    if (d2 != null) {
                        this.u.execute(new RunnableC0041v(this, d2, d1Var));
                    }
                    D d3 = d1Var.f;
                    if (d3 != null) {
                        this.y.execute(new RunnableC0041v(this, d3, d1Var));
                        return;
                    }
                    return;
                }
                if (X() == 1) {
                    t("error", "Wi-Fi вимкнено", null, null);
                    return;
                }
                final f1 f1VarC = f1.c(this);
                this.w = f1VarC;
                final E e = f1VarC.c;
                X0 x0 = this.p;
                String str2 = f1VarC.e;
                int i = this.G;
                synchronized (x0) {
                    try {
                        if (x0.d(j, str) && str2 != null && !str2.isEmpty() && i >= 1 && i <= 65535) {
                            x0.c();
                            x0.c = str2;
                            x0.f = e;
                            x0.g = i;
                            ArrayList arrayList = f1VarC.d;
                            C0014h c0014h = new C0014h(this, j, str, f1VarC);
                            if (this.H) {
                                d = new D(e, 8899, Collections.EMPTY_LIST, c0014h);
                                d.v = true;
                            } else {
                                d = new D(e, this.G, arrayList, c0014h);
                            }
                            this.v = d;
                            t("scanning", "Перевіряю IP-адреси…", d, e);
                            this.u.execute(new Runnable() { // from class: a.U
                                @Override // java.lang.Runnable
                                public final void run() throws Throwable {
                                    long j2;
                                    f1 f1Var = f1VarC;
                                    D d4 = d;
                                    long j3 = j;
                                    String str3 = str;
                                    E e2 = e;
                                    MainActivity mainActivity = this.f26a;
                                    Handler handler = mainActivity.f92a;
                                    try {
                                        f1Var.g();
                                        j2 = j3;
                                        try {
                                            try {
                                                C0017i0 c0017i0 = new C0017i0(mainActivity, new AtomicLong(), j2, str3, d4, e2);
                                                j2 = j2;
                                                str3 = str3;
                                                d4.k(c0017i0);
                                                j3 = j2;
                                                handler.post(new X(mainActivity, j3, str3, d4, e2, 0));
                                            } catch (Exception e3) {
                                                e = e3;
                                                j2 = j2;
                                                str3 = str3;
                                                handler.post(new Y(mainActivity, j2, str3, e, 0));
                                            }
                                        } catch (Exception e4) {
                                            e = e4;
                                        }
                                    } catch (Exception e5) {
                                        e = e5;
                                        j2 = j3;
                                    }
                                }
                            });
                        }
                    } catch (Throwable th) {
                        throw th;
                    }
                }
            } catch (Exception e2) {
                t("error", e2 instanceof IOException ? e2.getMessage() : "Не вдалося почати пошук. Перевір дозвіл локальної мережі", null, null);
            }
        }
    }

    public final void U() {
        JSONObject jSONObject = new JSONObject();
        G(jSONObject, "system", Integer.valueOf(Math.round(getResources().getConfiguration().fontScale * 100.0f)));
        G(jSONObject, "custom", Integer.valueOf(this.d.getInt("fontPercent", 0)));
        r("onAppFontSize", jSONObject);
        r("onSystemLanguage", "uk".equals(getResources().getConfiguration().getLocales().get(0).getLanguage()) ? "uk" : "en");
        r("onSystemTheme", Boolean.valueOf((getResources().getConfiguration().uiMode & 48) == 32));
    }

    public final int V(C0000a c0000a) {
        int i;
        StringBuilder sb = new StringBuilder("tiles.");
        sb.append(c0000a == null ? "default" : c0000a.b());
        String string = sb.toString();
        Integer numValueOf = this.d.contains(string) ? Integer.valueOf(this.d.getInt(string, 3)) : null;
        Integer numValueOf2 = this.d.contains("tiles.default") ? Integer.valueOf(this.d.getInt("tiles.default", 3)) : null;
        boolean z = this.J;
        String[] strArrY = y(c0000a);
        if (numValueOf != null) {
            return numValueOf.intValue();
        }
        int length = strArrY.length - 1;
        while (true) {
            if (length < 3) {
                i = 3;
                break;
            }
            if (!strArrY[length].isEmpty()) {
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

    public final Socket W(C0000a c0000a, C0000a c0000a2, e1 e1Var) throws IOException {
        LinkProperties linkProperties;
        if (c0000a == null) {
            throw new IOException("Cancelled");
        }
        ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
        String str = c0000a.f38a;
        InetAddress byName = InetAddress.getByName(str);
        if (e1Var != null) {
            if (!e1Var.d.equals(str) || !e1Var.a(this)) {
                throw new IOException("Мережа змінилася. Повтори пошук");
            }
            d1 d1Var = e1Var.b;
            return d1Var == null ? e1Var.f50a.e() : d1Var.d(e1Var.c).a();
        }
        if (f(connectivityManager) && c0000a == c0000a2) {
            return new Socket();
        }
        if (f(connectivityManager)) {
            if (this.o.d(c0000a, false)) {
                return new Socket();
            }
            f1 f1VarC = f1.c(this);
            if (f1VarC.c.a(str)) {
                return f1VarC.e();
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

    public final int X() {
        try {
            WifiManager wifiManager = (WifiManager) getApplicationContext().getSystemService("wifi");
            if (wifiManager == null) {
                return 4;
            }
            return wifiManager.getWifiState();
        } catch (RuntimeException unused) {
            return 4;
        }
    }

    public final void g() {
        int iRound = this.d.getInt("fontPercent", 0);
        WebSettings settings = this.b.getSettings();
        if (iRound == 0) {
            iRound = Math.round(getResources().getConfiguration().fontScale * 100.0f);
        }
        settings.setTextZoom(iRound);
    }

    public final void h() {
        if (this.k || this.l || !this.h || !this.i || !this.j || this.O == null) {
            return;
        }
        if (u()) {
            S(this.O);
        } else {
            O("permission", "Потрібен доступ до локальної мережі");
            B();
        }
    }

    public final void i() {
        this.t++;
        W0 w0 = this.s;
        this.s = null;
        if (w0 != null) {
            w0.close();
        }
        V0 v0 = this.q;
        v0.d = false;
        v0.b = 0;
    }

    public final void j(boolean z) {
        i();
        if (z) {
            k();
        }
        X0 x0 = this.p;
        synchronized (x0) {
            x0.f33a++;
            x0.d = false;
            x0.b = "";
            x0.c();
        }
        this.l = false;
        D d = this.v;
        this.v = null;
        if (d != null) {
            d.b();
        }
        d1 d1Var = this.z;
        if (d1Var != null) {
            D d2 = d1Var.e;
            if (d2 != null) {
                d2.b();
            }
            D d3 = d1Var.f;
            if (d3 != null) {
                d3.b();
            }
            this.z = null;
        }
        this.w = null;
        M0 m0 = this.g;
        m0.c = null;
        m0.d = new String[0];
        if (z) {
            C0000a c0000a = this.I.f11a;
            this.o.c();
            this.x = null;
            if (this.O != c0000a || c0000a == null) {
                this.e.j();
            }
            this.O = c0000a;
            this.P = c0000a;
            this.j = this.O != null;
            h();
        }
    }

    public final void k() {
        B0 b0 = this.f;
        if (b0 == null) {
            return;
        }
        this.f = null;
        for (L0 l0 : b0.c) {
            l0.close();
        }
        this.Q = null;
        this.R = null;
    }

    public final void l() {
        if (this.S && this.i && this.N && X() == 3) {
            this.S = false;
            r("onWifiEnabled", Boolean.TRUE);
        }
    }

    public final boolean n() {
        e1 e1Var = this.x;
        if (e1Var == null) {
            return true;
        }
        try {
            return u() && e1Var.a(this);
        } catch (IOException | RuntimeException unused) {
            return false;
        }
    }

    public final void o(String str, String str2, boolean z) {
        long j;
        if (!this.h || this.k || Q()) {
            return;
        }
        this.K.c(F.f);
        if (str2 == null || !str2.matches("[0-9]{1,15}")) {
            return;
        }
        try {
            int i = Integer.parseInt(str);
            if (i < 1 || i > 65535) {
                throw new NumberFormatException();
            }
            k();
            j(false);
            this.o.c();
            this.x = null;
            C0000a c0000a = this.I.f11a;
            this.O = c0000a;
            this.P = c0000a;
            this.j = this.O != null;
            this.l = true;
            this.e.j();
            this.m = str2;
            this.G = i;
            this.H = z;
            X0 x0 = this.p;
            synchronized (x0) {
                x0.f33a++;
                x0.b = str2;
                x0.d = true;
                x0.c();
                j = x0.f33a;
            }
            this.F = j;
            t("scanning", "Визначаю підмережу…", null, null);
            if (u()) {
                T(this.F, str2);
            } else {
                B();
            }
        } catch (Exception unused) {
            j(false);
            this.m = str2;
            this.H = z;
            t("error", "Порт має бути від 1 до 65535", null, null);
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        WebView webView = this.b;
        if (webView == null) {
            finish();
        } else {
            webView.evaluateJavascript("window.handleBack ? window.handleBack() : false", new P(this));
        }
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        if (this.b != null) {
            g();
        }
        U();
    }

    /* JADX WARN: Type inference failed for: r0v5, types: [a.O] */
    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        C0000a c0000aD;
        super.onCreate(bundle);
        this.d = getSharedPreferences("monitor", 0);
        if (Build.VERSION.SDK_INT >= 33) {
            setRecentsScreenshotEnabled(false);
        }
        this.K.c(F.f7a);
        if (this.d.getAll().isEmpty()) {
            this.d.edit().putBoolean("install022.english", true).putBoolean("dashboard020.newInstall", true).apply();
        }
        Map<String, ?> all = this.d.getAll();
        this.J = all.containsKey("dashboard020.newInstall") ? Boolean.TRUE.equals(all.get("dashboard020.newInstall")) : all.isEmpty();
        if (!this.d.contains("dashboard020.newInstall")) {
            this.d.edit().putBoolean("dashboard020.newInstall", this.J).apply();
        }
        ArrayList arrayList = new ArrayList();
        try {
            c0000aD = D(new JSONObject(this.d.getString("connection", "")));
        } catch (Exception unused) {
            c0000aD = null;
        }
        try {
            JSONArray jSONArray = new JSONArray(this.d.getString("connections", "[]"));
            for (int i = 0; i < jSONArray.length(); i++) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    try {
                        arrayList.add(D(jSONObjectOptJSONObject));
                    } catch (Exception unused2) {
                    }
                }
            }
        } catch (Exception unused3) {
        }
        H0 h0 = new H0(arrayList, c0000aD);
        this.I = h0;
        if (h0.b().isEmpty() && Q()) {
            this.d.edit().remove("simpleScope").remove("simpleMode").apply();
        }
        C0000a c0000a = this.I.f11a;
        this.O = c0000a;
        this.P = c0000a;
        this.j = this.O != null;
        this.e = new L0(new C0009e0(this), new C0009e0(this));
        this.g = new M0(new C0009e0(this));
        ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
        this.A = new C0011f0(this, 0);
        connectivityManager.registerNetworkCallback(new NetworkRequest.Builder().removeCapability(14).addTransportType(1).addCapability(15).build(), this.A, this.f92a);
        this.B = new C0011f0(this, 1);
        this.D = f(connectivityManager);
        connectivityManager.registerDefaultNetworkCallback(this.B, this.f92a);
        WebView webView = new WebView(this);
        this.b = webView;
        webView.setDefaultFocusHighlightEnabled(false);
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.addView(this.b, new FrameLayout.LayoutParams(-1, -1));
        frameLayout.setBackgroundColor(-16777216);
        int i2 = Build.VERSION.SDK_INT;
        if (i2 < 33) {
            View view = new View(this);
            this.M = view;
            view.setBackgroundColor(Color.rgb(26, 34, 31));
            this.M.setVisibility(8);
            frameLayout.addView(this.M, new FrameLayout.LayoutParams(-1, -1));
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
        g();
        this.b.setBackgroundColor(-16777216);
        this.b.addJavascriptInterface(new C0040u0(this), "Native");
        this.b.setWebViewClient(new C0013g0(this));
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
        frameLayout.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: a.Q
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view2, WindowInsets windowInsets) {
                int systemWindowInsetLeft;
                int systemWindowInsetTop;
                int systemWindowInsetRight;
                int i3;
                int i4;
                int i5 = MainActivity.T;
                MainActivity mainActivity = this.f21a;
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
                MainActivity.G(jSONObject, "top", Integer.valueOf(systemWindowInsetTop));
                MainActivity.G(mainActivity.c, "left", Integer.valueOf(systemWindowInsetLeft));
                MainActivity.G(mainActivity.c, "right", Integer.valueOf(systemWindowInsetRight));
                MainActivity.G(mainActivity.c, "bottom", Integer.valueOf(z ? 0 : i4));
                mainActivity.r("onSystemInsets", mainActivity.c);
                if (i6 >= 30) {
                    return WindowInsets.CONSUMED;
                }
                WindowInsets windowInsetsConsumeStableInsets = windowInsets.consumeSystemWindowInsets().consumeStableInsets();
                return i6 >= 28 ? windowInsetsConsumeStableInsets.consumeDisplayCutout() : windowInsetsConsumeStableInsets;
            }
        });
        frameLayout.requestApplyInsets();
        if (i2 >= 33) {
            getOnBackInvokedDispatcher().registerOnBackInvokedCallback(0, new OnBackInvokedCallback() { // from class: a.O
                @Override // android.window.OnBackInvokedCallback
                public final void onBackInvoked() {
                    MainActivity mainActivity = this.f18a;
                    int i3 = MainActivity.T;
                    WebView webView2 = mainActivity.b;
                    if (webView2 == null) {
                        mainActivity.finish();
                    } else {
                        webView2.evaluateJavascript("window.handleBack ? window.handleBack() : false", new P(mainActivity));
                    }
                }
            });
        }
        this.b.loadUrl("https://appassets.androidplatform.net/assets/index.html");
    }

    @Override // android.app.Activity
    public void onDestroy() {
        this.i = false;
        k();
        j(false);
        this.u.shutdownNow();
        this.r.shutdownNow();
        this.y.shutdownNow();
        ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
        ConnectivityManager.NetworkCallback[] networkCallbackArr = {this.A, this.B};
        for (int i = 0; i < 2; i++) {
            ConnectivityManager.NetworkCallback networkCallback = networkCallbackArr[i];
            if (networkCallback != null) {
                try {
                    connectivityManager.unregisterNetworkCallback(networkCallback);
                } catch (IllegalArgumentException unused) {
                }
            }
        }
        this.B = null;
        this.A = null;
        L0 l0 = this.e;
        if (l0 != null) {
            l0.close();
        }
        this.f92a.removeCallbacksAndMessages(null);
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
        this.N = false;
        if (this.M != null && !isInMultiWindowMode()) {
            this.M.setVisibility(0);
        }
        AlertDialog alertDialog = this.L;
        if (alertDialog != null) {
            alertDialog.dismiss();
        }
        super.onPause();
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == 41) {
            M0 m0 = this.g;
            m0.f16a = false;
            Runnable runnable = (Runnable) m0.c;
            m0.c = null;
            if (runnable == null) {
                return;
            }
            for (String str : (String[]) m0.d) {
                if (Arrays.asList((String[]) m0.e).contains(str)) {
                    MainActivity mainActivity = ((C0009e0) m0.b).f49a;
                    if (mainActivity.checkSelfPermission(str) != 0) {
                        if (mainActivity.f != null) {
                            c(mainActivity);
                            return;
                        } else if (mainActivity.l) {
                            mainActivity.j(false);
                            mainActivity.t("permission-denied", "Android не надав доступ до локальної мережі", null, null);
                            return;
                        } else {
                            mainActivity.j = false;
                            mainActivity.O("permission-denied", "Android не надав доступ до локальної мережі. Повтори підключення");
                            return;
                        }
                    }
                }
            }
            m0.e((String[]) m0.d, runnable);
        }
    }

    @Override // android.app.Activity
    public void onResume() {
        super.onResume();
        this.h = true;
        this.N = true;
        this.K.c(F.b);
        View view = this.M;
        if (view != null) {
            view.setVisibility(8);
        }
        WebView webView = this.b;
        if (webView != null) {
            webView.onResume();
            this.b.resumeTimers();
        }
        if (this.i) {
            U();
            r("onAppResumed", Long.valueOf(SystemClock.elapsedRealtime()));
            l();
            if (this.g.f16a) {
                return;
            }
            h();
        }
    }

    @Override // android.app.Activity
    public void onStop() {
        this.K.c(F.c);
        B0 b0 = this.f;
        if (b0 != null) {
            b0.b();
        }
        if (this.l) {
            j(false);
            t("paused", "Пошук призупинено. Натисни «Повторити пошук»", null, null);
        }
        this.h = false;
        i();
        L0 l0 = this.e;
        if (l0 != null) {
            l0.j();
        }
        M0 m0 = this.g;
        if (m0 != null) {
            m0.c = null;
            m0.d = new String[0];
        }
        r("onAppPaused", Boolean.TRUE);
        WebView webView = this.b;
        if (webView != null) {
            webView.onPause();
            this.b.pauseTimers();
        }
        super.onStop();
    }

    public final void p(String str, String str2) {
        JSONObject jSONObjectQ = q();
        G(jSONObjectQ, "action", str);
        G(jSONObjectQ, "error", str2);
        r("onDisplayPreferences", jSONObjectQ);
    }

    public final JSONObject q() {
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
                G(jSONObject2, key.substring(5), next.getValue());
            }
            if (key.startsWith("tiles.")) {
                G(jSONObject3, key.substring(6), next.getValue());
            }
        }
        ArrayList arrayListB = this.I.b();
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
            G(jSONObject3, strB, Integer.valueOf(V(c0000a)));
        }
        if (!jSONObject3.has("default")) {
            G(jSONObject3, "default", Integer.valueOf(this.J ? 6 : 3));
        }
        G(jSONObject, "poll", jSONObject2);
        G(jSONObject, "counts", jSONObject3);
        G(jSONObject, "simple", Boolean.valueOf(Q()));
        return jSONObject;
    }

    public final void r(String str, Object obj) {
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

    public final void s(d1 d1Var) {
        String str;
        String str2;
        JSONObject jSONObject = new JSONObject();
        G(jSONObject, "requestId", this.m);
        G(jSONObject, "transport", "v5");
        G(jSONObject, "phase", d1Var.h ? "done" : "scanning");
        f1 f1Var = d1Var.c;
        D d = d1Var.f;
        if (f1Var == null) {
            str = "VPN";
        } else {
            str = d == null ? "Wi-Fi" : "Wi-Fi + VPN";
        }
        G(jSONObject, "network", str);
        int i = 0;
        D d2 = d1Var.e;
        G(jSONObject, "checked", Integer.valueOf((d2 == null ? 0 : d2.n.get()) + (d == null ? 0 : d.n.get())));
        G(jSONObject, "total", Integer.valueOf((d2 == null ? 0 : d2.b.size()) + (d == null ? 0 : d.b.size())));
        G(jSONObject, "vpn", Boolean.TRUE);
        G(jSONObject, "subnet", this.d.getString("vpnLan", ""));
        if (!d1Var.h) {
            str2 = "Шукаю логери…";
        } else if (d == null) {
            str2 = "VPN не надав окремої підмережі.";
        } else {
            str2 = (d1Var.i || d1Var.d.f16a) ? "Перевірено частину адрес." : "Пошук завершено";
        }
        G(jSONObject, "text", str2);
        JSONArray jSONArray = new JSONArray();
        ArrayList arrayListB = d1Var.b();
        int size = arrayListB.size();
        while (i < size) {
            Object obj = arrayListB.get(i);
            i++;
            c1 c1Var = (c1) obj;
            A a2 = c1Var.b;
            JSONObject jSONObject2 = new JSONObject();
            G(jSONObject2, "route", c1Var.f44a);
            G(jSONObject2, "host", a2.f0a);
            G(jSONObject2, "source", a2.e);
            G(jSONObject2, "serial", a2.b);
            G(jSONObject2, "kind", a2.c);
            G(jSONObject2, "name", a2.d);
            G(jSONObject2, "early", Boolean.valueOf(a2.a()));
            jSONArray.put(jSONObject2);
        }
        G(jSONObject, "items", jSONArray);
        r("onLanScan", jSONObject);
    }

    public final void t(String str, String str2, D d, E e) {
        int i = 0;
        boolean z = "error".equals(str) && this.l && X() == 1 && (this.H || !f((ConnectivityManager) getSystemService("connectivity")));
        if (z) {
            this.S = true;
            str2 = "Wi-Fi вимкнено";
        }
        if ("error".equals(str)) {
            this.K.c(F.g);
        }
        JSONObject jSONObject = new JSONObject();
        G(jSONObject, "requestId", this.m);
        G(jSONObject, "transport", this.H ? "modbus-tcp" : "v5");
        G(jSONObject, "port", Integer.valueOf(this.G));
        G(jSONObject, "phase", str);
        if (z) {
            G(jSONObject, "wifiDisabled", Boolean.TRUE);
        }
        G(jSONObject, "text", str2);
        G(jSONObject, "network", e == null ? "" : e.b);
        G(jSONObject, "checked", Integer.valueOf(d == null ? 0 : d.n.get()));
        G(jSONObject, "total", Integer.valueOf(d == null ? 0 : d.b.size()));
        G(jSONObject, "limited", Boolean.valueOf(e != null && e.f));
        G(jSONObject, "timeLimited", Boolean.valueOf(d != null && d.r));
        JSONArray jSONArray = new JSONArray();
        if (d != null) {
            ArrayList arrayListJ = d.j();
            int size = arrayListJ.size();
            while (i < size) {
                Object obj = arrayListJ.get(i);
                i++;
                A a2 = (A) obj;
                JSONObject jSONObject2 = new JSONObject();
                G(jSONObject2, "host", a2.f0a);
                G(jSONObject2, "serial", a2.b);
                G(jSONObject2, "kind", a2.c);
                G(jSONObject2, "name", a2.d);
                G(jSONObject2, "source", a2.e);
                if (!this.H && a2.a()) {
                    G(jSONObject2, "early", Boolean.TRUE);
                }
                if (this.H) {
                    G(jSONObject2, "port", Integer.valueOf(a2.f));
                }
                jSONArray.put(jSONObject2);
            }
        }
        G(jSONObject, "items", jSONArray);
        r("onLanScan", jSONObject);
    }

    public final boolean u() {
        for (String str : M0.d(Build.VERSION.SDK_INT, getApplicationInfo().targetSdkVersion)) {
            if (checkSelfPermission(str) != 0) {
                return false;
            }
        }
        return true;
    }

    public final String[] y(C0000a c0000a) {
        if (c0000a == null || !this.d.contains(w(c0000a))) {
            String[] strArr = new String[9];
            Arrays.fill(strArr, "");
            return strArr;
        }
        String[] strArr2 = new String[9];
        Arrays.fill(strArr2, "");
        try {
            JSONArray jSONArray = new JSONArray(this.d.getString(w(c0000a), "[]"));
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

    public final void z() {
        if (this.l) {
            j(false);
            t("error", "Мережа змінилася. Повтори пошук", null, null);
        }
    }
}
