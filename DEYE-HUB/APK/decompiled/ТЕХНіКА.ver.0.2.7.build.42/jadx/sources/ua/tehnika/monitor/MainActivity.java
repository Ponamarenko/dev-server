package ua.tehnika.monitor;

import a.A;
import a.AbstractC0028o;
import a.C0000a;
import a.C0002b;
import a.C0008e;
import a.C0012g;
import a.C0014h;
import a.C0015h0;
import a.C0017i0;
import a.C0019j0;
import a.C0021k0;
import a.C0026n;
import a.C0048y0;
import a.D;
import a.E;
import a.F;
import a.F0;
import a.I;
import a.K0;
import a.O0;
import a.P0;
import a.R0;
import a.RunnableC0031p0;
import a.RunnableC0041v;
import a.S;
import a.T0;
import a.Y0;
import a.Z0;
import a.a1;
import a.f1;
import a.g1;
import a.h1;
import a.i1;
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
    public C0017i0 A;
    public C0019j0 B;
    public final CopyOnWriteArraySet C;
    public boolean D;
    public final RunnableC0031p0 E;
    public volatile long F;
    public int G;
    public boolean H;
    public I I;
    public boolean J;
    public final I K;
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
    public O0 e;
    public F0 f;
    public P0 g;
    public boolean h;
    public boolean i;
    public boolean j;
    public boolean k;
    public boolean l;
    public long n;
    public final C0002b o;
    public final a1 p;
    public final Y0 q;
    public final ExecutorService r;
    public Z0 s;
    public long t;
    public final ExecutorService u;
    public volatile D v;
    public volatile i1 w;
    public volatile h1 x;
    public final ExecutorService y;
    public g1 z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Handler f95a = new Handler(Looper.getMainLooper());
    public String m = "";

    public MainActivity() {
        C0002b c0002b = new C0002b();
        c0002b.f41a = "";
        this.o = c0002b;
        this.p = new a1();
        Y0 y0 = new Y0();
        y0.f35a = "";
        this.q = y0;
        this.r = Executors.newSingleThreadExecutor();
        this.u = Executors.newSingleThreadExecutor();
        this.y = Executors.newSingleThreadExecutor();
        this.C = new CopyOnWriteArraySet();
        this.E = new RunnableC0031p0(this, 7);
        this.G = 8899;
        this.K = new I();
    }

    public static C0000a D(String str) throws JSONException {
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

    public static C0000a E(JSONObject jSONObject) throws JSONException {
        String strOptString = jSONObject.optString("profile", "auto");
        if (strOptString.matches("hint:[013]:[0-9]{1,6}:(lv|hv|unknown):(auto|p1-[012]|p3-[01])")) {
            jSONObject.put("profile", strOptString.substring(strOptString.lastIndexOf(58) + 1));
        }
        return D(jSONObject.toString());
    }

    public static void H(JSONObject jSONObject, String str, Object obj) {
        if (obj == null) {
            try {
                obj = JSONObject.NULL;
            } catch (JSONException unused) {
                return;
            }
        }
        jSONObject.put(str, obj);
    }

    public static JSONArray L(I i) {
        JSONArray jSONArray = new JSONArray();
        ArrayList arrayListJ = i.j();
        int size = arrayListJ.size();
        int i2 = 0;
        while (i2 < size) {
            Object obj = arrayListJ.get(i2);
            i2++;
            jSONArray.put(n((C0000a) obj));
        }
        return jSONArray;
    }

    public static JSONArray S(String[] strArr) {
        JSONArray jSONArray = new JSONArray();
        for (String str : strArr) {
            jSONArray.put(str);
        }
        return jSONArray;
    }

    public static Socket a(MainActivity mainActivity, C0000a c0000a, C0000a c0000a2, h1 h1Var, F f) throws IOException {
        LinkProperties linkProperties;
        if (c0000a == null) {
            throw new IOException("Cancelled");
        }
        ConnectivityManager connectivityManager = (ConnectivityManager) mainActivity.getSystemService("connectivity");
        String str = c0000a.f38a;
        InetAddress byName = InetAddress.getByName(str);
        if (h1Var != null) {
            String str2 = h1Var.c;
            f.f8a = "vpn".equals(str2) ? 5 : 4;
            if (!h1Var.d.equals(str) || !h1Var.a(mainActivity)) {
                throw new IOException("Мережа змінилася. Повтори пошук");
            }
            g1 g1Var = h1Var.b;
            return g1Var == null ? h1Var.f59a.e() : g1Var.d(str2).g();
        }
        if (g(connectivityManager) && c0000a == c0000a2) {
            f.f8a = 6;
            return new Socket();
        }
        if (g(connectivityManager)) {
            if (mainActivity.o.d(c0000a, false)) {
                f.f8a = 6;
                return new Socket();
            }
            i1 i1VarC = i1.c(mainActivity);
            if (!i1VarC.c.a(str)) {
                throw new IOException("IP поза локальною підмережею Wi-Fi");
            }
            f.f8a = 9;
            return i1VarC.e();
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
        if (network == null) {
            throw new IOException("Wi-Fi не підключено. Підключи телефон до мережі логера");
        }
        f.f8a = prefixLength >= 0 ? prefixLength == 0 ? 3 : 2 : 1;
        return network.getSocketFactory().createSocket();
    }

    public static boolean b(MainActivity mainActivity, C0000a c0000a, String str, int i) {
        if (mainActivity.i && mainActivity.h && mainActivity.N && !mainActivity.k && !mainActivity.l && mainActivity.j && (mainActivity.x == null || !"vpn".equals(mainActivity.x.c))) {
            int iX = mainActivity.X();
            if (iX == 1) {
                JSONObject jSONObject = new JSONObject();
                H(jSONObject, "connection", n(c0000a));
                if (str == null) {
                    H(jSONObject, "attempt", mainActivity.o.a(c0000a));
                    if (mainActivity.B(c0000a)) {
                        H(jSONObject, "manualVpn", Boolean.TRUE);
                    }
                } else {
                    H(jSONObject, "groupId", str);
                    H(jSONObject, "member", Integer.valueOf(i));
                }
                mainActivity.K.f(15);
                mainActivity.S = true;
                mainActivity.s("onWifiDisabled", jSONObject);
                return true;
            }
            if (iX == 3) {
                mainActivity.m();
                return false;
            }
        }
        return false;
    }

    public static JSONObject c(C0000a c0000a, T0 t0, R0 r0, LinkedHashMap linkedHashMap, long j) {
        JSONObject jSONObject = new JSONObject();
        JSONObject jSONObject2 = new JSONObject();
        H(jSONObject, "connection", n(c0000a));
        H(jSONObject, "profile", t0.f27a);
        H(jSONObject, "profileLabel", t0.b);
        H(jSONObject, "inverterSerial", r0.d);
        H(jSONObject, "nominal", r0.e);
        H(jSONObject, "mppts", Integer.valueOf(r0.b));
        H(jSONObject, "at", Long.valueOf(j));
        for (Map.Entry entry : linkedHashMap.entrySet()) {
            H(jSONObject2, (String) entry.getKey(), entry.getValue());
        }
        H(jSONObject, "values", jSONObject2);
        return jSONObject;
    }

    public static void d(MainActivity mainActivity) {
        mainActivity.j = false;
        F0 f0 = mainActivity.f;
        if (f0 != null) {
            f0.b();
            for (int i = 0; i < 2; i++) {
                F0 f1 = mainActivity.f;
                long j = f1.c[i].y;
                JSONObject jSONObject = new JSONObject();
                f1.c(jSONObject, i, j);
                H(jSONObject, "kind", "permission-denied");
                H(jSONObject, "message", "Android не надав доступ до локальної мережі");
                f1.f.s("onGroupStatus", jSONObject);
            }
        }
    }

    public static void e(MainActivity mainActivity, Network network) {
        g1 g1Var = mainActivity.z;
        if (g1Var != null && !g1Var.a(mainActivity)) {
            mainActivity.A();
            return;
        }
        i1 i1Var = mainActivity.w;
        if (!mainActivity.l || i1Var == null) {
            return;
        }
        if ((network.equals(i1Var.f62a) || network.equals(i1Var.b)) && !mainActivity.M()) {
            mainActivity.A();
        }
    }

    public static void f(MainActivity mainActivity) {
        Handler handler = mainActivity.f95a;
        RunnableC0031p0 runnableC0031p0 = mainActivity.E;
        handler.removeCallbacks(runnableC0031p0);
        handler.postDelayed(runnableC0031p0, 200L);
    }

    public static boolean g(ConnectivityManager connectivityManager) {
        Network activeNetwork = connectivityManager.getActiveNetwork();
        NetworkCapabilities networkCapabilities = activeNetwork == null ? null : connectivityManager.getNetworkCapabilities(activeNetwork);
        return networkCapabilities != null && networkCapabilities.hasTransport(4);
    }

    public static JSONObject n(C0000a c0000a) {
        JSONObject jSONObject = new JSONObject();
        H(jSONObject, "host", c0000a.f38a);
        H(jSONObject, "serial", c0000a.d());
        H(jSONObject, "transport", c0000a.c ? "modbus-tcp" : "v5");
        H(jSONObject, "port", Integer.valueOf(c0000a.e));
        H(jSONObject, "unit", Integer.valueOf(c0000a.f));
        H(jSONObject, "profile", c0000a.b);
        return jSONObject;
    }

    public static String w(C0000a c0000a, C0000a c0000a2) {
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

    public static String x(C0000a c0000a) {
        return "indicator." + c0000a.b();
    }

    public static JSONObject y(Map map) {
        JSONObject jSONObject = new JSONObject();
        for (Map.Entry entry : map.entrySet()) {
            C0026n c0026n = (C0026n) entry.getValue();
            JSONObject jSONObject2 = new JSONObject();
            if (c0026n.d && (((String) entry.getKey()).startsWith("grid_l") || ((String) entry.getKey()).startsWith("load_ups_l") || ((String) entry.getKey()).startsWith("output_l") || ((String) entry.getKey()).startsWith("internal_ct"))) {
                H(jSONObject2, "priorCycle", Boolean.TRUE);
            }
            Object jSONArray = c0026n.f70a;
            if (jSONArray instanceof List) {
                jSONArray = new JSONArray((Collection) jSONArray);
            }
            H(jSONObject2, "value", jSONArray);
            H(jSONObject2, "at", Long.valueOf(c0026n.b));
            Integer num = c0026n.c;
            if (num != null) {
                H(jSONObject2, "settingWord", num);
            }
            H(jSONObject, (String) entry.getKey(), jSONObject2);
        }
        return jSONObject;
    }

    public final void A() {
        if (this.l) {
            this.K.f(20);
            k(false);
            u("error", "Мережа змінилася. Повтори пошук", null, null);
        }
    }

    public final boolean B(C0000a c0000a) {
        return this.o.d(c0000a, this.x != null) && g((ConnectivityManager) getSystemService("connectivity"));
    }

    public final void C() {
        JSONObject jSONObject = new JSONObject();
        H(jSONObject, "requestId", this.l ? this.m : "");
        H(jSONObject, "attempt", this.l ? "" : this.o.a(this.O));
        s("onPermissionNeeded", jSONObject);
    }

    public final String F() {
        F0 f0 = this.f;
        if (f0 == null) {
            C0000a c0000a = this.k ? null : (C0000a) this.I.b;
            return c0000a == null ? "default" : c0000a.b();
        }
        C0000a[] c0000aArr = f0.b;
        return w(c0000aArr[0], c0000aArr[1]);
    }

    public final int G(String str) {
        return this.d.getInt("poll." + str, this.d.getInt("poll.".concat("default"), 8));
    }

    public final boolean I(long j, C0000a c0000a) {
        C0000a c0000aE;
        return this.h && this.i && this.j && !this.k && !this.l && this.f == null && !R() && c0000a != null && !c0000a.c && this.O == c0000a && this.e.b(j, c0000a) && v() && !g((ConnectivityManager) getSystemService("connectivity")) && (c0000aE = this.I.e(c0000a.d(), c0000a.f)) != null && c0000aE.a().equals(c0000a.a());
    }

    public final void J(C0000a c0000a) {
        String[] strArr = (String[]) Arrays.copyOf(z(c0000a), W(c0000a));
        F0 f0 = this.f;
        O0 o0 = f0 == null ? this.e : f0.c[0];
        o0.getClass();
        o0.q = new I(c0000a, strArr);
        F0 f1 = this.f;
        if (f1 == null || !f1.e) {
            return;
        }
        O0 o1 = f1.c[1];
        C0000a c0000a2 = f1.b[1];
        o1.getClass();
        o1.q = new I(c0000a2, strArr);
    }

    public final SharedPreferences.Editor K(I i) {
        SharedPreferences.Editor editorPutString = this.d.edit().putString("connections", L(i).toString());
        C0000a c0000a = (C0000a) i.b;
        return c0000a == null ? editorPutString.remove("connection") : editorPutString.putString("connection", n(c0000a).toString());
    }

    public final boolean M() {
        g1 g1Var = this.z;
        if (g1Var != null) {
            return g1Var.a(this);
        }
        i1 i1Var = this.w;
        if (i1Var == null) {
            return false;
        }
        try {
            if (i1Var.d(i1.c(this))) {
                a1 a1Var = this.p;
                String str = i1Var.e;
                E e = i1Var.c;
                if (a1Var.e(str, e.f6a, e.e)) {
                    return true;
                }
            }
        } catch (IOException | RuntimeException unused) {
        }
        return false;
    }

    public final void N(C0000a c0000a, String str, String str2, Map map, boolean z) {
        JSONObject jSONObject = new JSONObject();
        H(jSONObject, "connection", n(c0000a));
        H(jSONObject, "profile", str);
        H(jSONObject, "id", str2);
        H(jSONObject, "values", y(map));
        H(jSONObject, "done", Boolean.valueOf(z));
        s("onIndicatorPreview", jSONObject);
    }

    public final void O(C0000a c0000a, C0008e c0008e, LinkedHashMap linkedHashMap, String str, long j) {
        C0008e c0008e2;
        JSONObject jSONObject = new JSONObject();
        if (str != null) {
            H(jSONObject, "groupId", str);
            H(jSONObject, "cycle", Long.valueOf(j));
        }
        H(jSONObject, "connection", n(c0000a));
        H(jSONObject, "profile", c0008e.f48a);
        H(jSONObject, "slots", S(z(c0000a)));
        if (this.Q != c0000a || (c0008e2 = this.R) == null || !c0008e2.a().equals(c0008e.a())) {
            JSONArray jSONArray = new JSONArray();
            for (C0012g c0012g : c0008e.d.values()) {
                JSONObject jSONObject2 = new JSONObject();
                H(jSONObject2, "id", c0012g.b);
                H(jSONObject2, "name", c0012g.c);
                H(jSONObject2, "group", c0012g.d);
                H(jSONObject2, "unit", c0012g.e);
                H(jSONObject2, "selectable", Boolean.valueOf(c0012g.i));
                H(jSONObject2, "period", Long.valueOf(c0012g.h));
                Object obj = c0012g.f54a.get("range");
                if (obj instanceof Map) {
                    H(jSONObject2, "range", new JSONObject((Map) obj));
                }
                JSONArray jSONArray2 = new JSONArray();
                Iterator it = c0012g.f.iterator();
                while (it.hasNext()) {
                    jSONArray2.put(((Integer) it.next()).intValue());
                }
                H(jSONObject2, "registers", jSONArray2);
                jSONArray.put(jSONObject2);
            }
            H(jSONObject, "catalog", jSONArray);
        }
        this.Q = c0000a;
        this.R = c0008e;
        H(jSONObject, "values", y(linkedHashMap));
        s("onIndicators", jSONObject);
    }

    public final void P(String str, String str2) {
        Q(str, str2, this.O, this.o.a(this.O));
    }

    public final void Q(String str, String str2, C0000a c0000a, String str3) {
        if (this.k) {
            return;
        }
        if ("retrying-transport".equals(str) && (B(c0000a) || (this.x != null && "vpn".equals(this.x.c)))) {
            str2 = "Логер не відповів. Перевір IP, порт і доступ VPN до мережі логера.";
        }
        this.K.k(str);
        JSONObject jSONObject = new JSONObject();
        H(jSONObject, "kind", str);
        H(jSONObject, "message", str2);
        H(jSONObject, "attempt", str3);
        H(jSONObject, "connection", c0000a == null ? null : n(c0000a));
        s("onConnectionStatus", jSONObject);
    }

    public final boolean R() {
        return this.d.getBoolean("simpleMode", false);
    }

    public final void T(C0000a c0000a) {
        ScheduledFuture scheduledFuture;
        K0 k0;
        int i;
        long j;
        F0 f0 = this.f;
        if (f0 == null) {
            O0 o0 = this.e;
            String[] strArr = (String[]) Arrays.copyOf(z(c0000a), W(c0000a));
            o0.getClass();
            o0.q = new I(c0000a, strArr);
            O0 o1 = this.e;
            int iG = G(c0000a == null ? "default" : c0000a.b());
            synchronized (o1) {
                try {
                    if (!(iG >= 5 && iG <= 60)) {
                        throw new IllegalArgumentException("interval");
                    }
                    long nanos = TimeUnit.SECONDS.toNanos(iG);
                    if (o1.l && o1.m && !o1.w && o1.n == c0000a) {
                        if (nanos != o1.f20a) {
                            o1.f20a = nanos;
                            if (o1.b != 0 && (scheduledFuture = o1.u) != null) {
                                scheduledFuture.cancel(false);
                                o1.i(o1.k, c0000a, Math.max(0L, nanos - (System.nanoTime() - o1.b)));
                            }
                        }
                        return;
                    }
                    o1.k();
                    o1.f20a = nanos;
                    o1.b = 0L;
                    o1.l = true;
                    o1.m = true;
                    o1.n = c0000a;
                    o1.i(o1.k, c0000a, 0L);
                    return;
                } catch (Throwable th) {
                    throw th;
                }
            }
        }
        MainActivity mainActivity = f0.f;
        C0000a[] c0000aArr = f0.b;
        int iG2 = mainActivity.G(w(c0000aArr[0], c0000aArr[1]));
        K0 k1 = f0.d;
        long jNanoTime = System.nanoTime();
        k1.getClass();
        if (iG2 < 5 || iG2 > 60) {
            throw new IllegalArgumentException("interval");
        }
        long j2 = iG2;
        long nanos2 = TimeUnit.SECONDS.toNanos(j2);
        int i2 = iG2;
        long j3 = k1.d;
        if (nanos2 != j3) {
            if (k1.c) {
                long jMax = (Math.max(0L, jNanoTime - k1.b) / j3) + 1;
                k0 = k1;
                k0.f17a = jMax;
                k0.c = false;
            } else {
                k0 = k1;
            }
            k0.d = nanos2;
        } else {
            k0 = k1;
        }
        if (!k0.c) {
            k0.b = jNanoTime - (k0.f17a * k0.d);
            k0.c = true;
        }
        long j4 = k0.b;
        f0.f.J(f0.b[0]);
        int i3 = 0;
        while (i3 < 2) {
            O0 o2 = f0.c[i3];
            C0000a c0000a2 = f0.b[i3];
            synchronized (o2) {
                i = i2;
                if (!(i >= 5 && i <= 60)) {
                    throw new IllegalArgumentException("interval");
                }
                long nanos3 = TimeUnit.SECONDS.toNanos(j2);
                if (o2.l && o2.n == c0000a2 && o2.w) {
                    j = j2;
                    if (o2.x != j4 || o2.f20a != nanos3) {
                    }
                } else {
                    j = j2;
                }
                o2.k();
                o2.f20a = nanos3;
                o2.w = true;
                o2.x = j4;
                o2.l = true;
                o2.m = true;
                o2.n = c0000a2;
                o2.i(o2.k, c0000a2, Math.max(0L, j4 - System.nanoTime()));
                throw th;
            }
            i3++;
            i2 = i;
            j2 = j;
        }
    }

    public final void U(final long j, final String str) {
        final D d;
        if (this.p.d(j, str) && this.v == null && this.z == null) {
            try {
                ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
                Network activeNetwork = connectivityManager.getActiveNetwork();
                NetworkCapabilities networkCapabilities = activeNetwork == null ? null : connectivityManager.getNetworkCapabilities(activeNetwork);
                if (!this.H && networkCapabilities != null && networkCapabilities.hasTransport(4)) {
                    g1 g1Var = new g1(this, activeNetwork, this.I.j(), this.d.getString("vpnLan", ""), this.G);
                    this.z = g1Var;
                    this.w = g1Var.c;
                    t(g1Var);
                    D d2 = g1Var.e;
                    if (d2 != null) {
                        this.u.execute(new RunnableC0041v(this, d2, g1Var));
                    }
                    D d3 = g1Var.f;
                    if (d3 != null) {
                        this.y.execute(new RunnableC0041v(this, d3, g1Var));
                        return;
                    }
                    return;
                }
                if (X() == 1) {
                    u("error", "Wi-Fi вимкнено", null, null);
                    return;
                }
                final i1 i1VarC = i1.c(this);
                this.w = i1VarC;
                final E e = i1VarC.c;
                a1 a1Var = this.p;
                String str2 = i1VarC.e;
                int i = this.G;
                synchronized (a1Var) {
                    try {
                        if (a1Var.d(j, str) && str2 != null && !str2.isEmpty() && i >= 1 && i <= 65535) {
                            a1Var.c();
                            a1Var.c = str2;
                            a1Var.f = e;
                            a1Var.g = i;
                            ArrayList arrayList = i1VarC.d;
                            C0014h c0014h = new C0014h(this, j, str, i1VarC);
                            if (this.H) {
                                d = new D(e, 8899, Collections.EMPTY_LIST, c0014h);
                                d.v = true;
                            } else {
                                d = new D(e, this.G, arrayList, c0014h);
                            }
                            this.v = d;
                            u("scanning", "Перевіряю IP-адреси…", d, e);
                            this.u.execute(new Runnable() { // from class: a.W
                                @Override // java.lang.Runnable
                                public final void run() throws Throwable {
                                    long j2;
                                    i1 i1Var = i1VarC;
                                    D d4 = d;
                                    long j3 = j;
                                    String str3 = str;
                                    E e2 = e;
                                    MainActivity mainActivity = this.f31a;
                                    Handler handler = mainActivity.f95a;
                                    try {
                                        i1Var.g();
                                        j2 = j3;
                                        try {
                                            try {
                                                C0025m0 c0025m0 = new C0025m0(mainActivity, new AtomicLong(), j2, str3, d4, e2);
                                                j2 = j2;
                                                str3 = str3;
                                                d4.k(c0025m0);
                                                j3 = j2;
                                                handler.post(new Z(mainActivity, j3, str3, d4, e2, 0));
                                            } catch (Exception e3) {
                                                e = e3;
                                                j2 = j2;
                                                str3 = str3;
                                                handler.post(new RunnableC0001a0(mainActivity, j2, str3, e, 0));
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
                u("error", e2 instanceof IOException ? e2.getMessage() : "Не вдалося почати пошук. Перевір дозвіл локальної мережі", null, null);
            }
        }
    }

    public final void V() {
        JSONObject jSONObject = new JSONObject();
        H(jSONObject, "system", Integer.valueOf(Math.round(getResources().getConfiguration().fontScale * 100.0f)));
        H(jSONObject, "custom", Integer.valueOf(this.d.getInt("fontPercent", 0)));
        s("onAppFontSize", jSONObject);
        s("onSystemLanguage", "uk".equals(getResources().getConfiguration().getLocales().get(0).getLanguage()) ? "uk" : "en");
        s("onSystemTheme", Boolean.valueOf((getResources().getConfiguration().uiMode & 48) == 32));
    }

    public final int W(C0000a c0000a) {
        int i;
        StringBuilder sb = new StringBuilder("tiles.");
        sb.append(c0000a == null ? "default" : c0000a.b());
        String string = sb.toString();
        Integer numValueOf = this.d.contains(string) ? Integer.valueOf(this.d.getInt(string, 3)) : null;
        Integer numValueOf2 = this.d.contains("tiles.default") ? Integer.valueOf(this.d.getInt("tiles.default", 3)) : null;
        boolean z = this.J;
        String[] strArrZ = z(c0000a);
        if (numValueOf != null) {
            return numValueOf.intValue();
        }
        int length = strArrZ.length - 1;
        while (true) {
            if (length < 3) {
                i = 3;
                break;
            }
            if (!strArrZ[length].isEmpty()) {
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

    public final void h() {
        int iRound = this.d.getInt("fontPercent", 0);
        WebSettings settings = this.b.getSettings();
        if (iRound == 0) {
            iRound = Math.round(getResources().getConfiguration().fontScale * 100.0f);
        }
        settings.setTextZoom(iRound);
    }

    public final void i() {
        if (this.k || this.l || !this.h || !this.i || !this.j || this.O == null) {
            return;
        }
        if (v()) {
            T(this.O);
        } else {
            P("permission", "Потрібен доступ до локальної мережі");
            C();
        }
    }

    public final void j() {
        this.t++;
        Z0 z0 = this.s;
        this.s = null;
        if (z0 != null) {
            this.K.f(37);
            z0.close();
        }
        Y0 y0 = this.q;
        y0.d = false;
        y0.b = 0;
    }

    public final void k(boolean z) {
        j();
        if (z) {
            l();
        }
        a1 a1Var = this.p;
        synchronized (a1Var) {
            a1Var.f40a++;
            a1Var.d = false;
            a1Var.b = "";
            a1Var.c();
        }
        this.l = false;
        D d = this.v;
        this.v = null;
        if (d != null) {
            d.b();
        }
        g1 g1Var = this.z;
        if (g1Var != null) {
            D d2 = g1Var.e;
            if (d2 != null) {
                d2.b();
            }
            D d3 = g1Var.f;
            if (d3 != null) {
                d3.b();
            }
            this.z = null;
        }
        this.w = null;
        P0 p0 = this.g;
        p0.c = null;
        p0.d = new String[0];
        if (z) {
            C0000a c0000a = (C0000a) this.I.b;
            this.o.c();
            this.x = null;
            if (this.O != c0000a || c0000a == null) {
                this.e.k();
            }
            this.O = c0000a;
            this.P = c0000a;
            this.j = this.O != null;
            i();
        }
    }

    public final void l() {
        F0 f0 = this.f;
        if (f0 == null) {
            return;
        }
        this.f = null;
        for (O0 o0 : f0.c) {
            o0.close();
        }
        this.Q = null;
        this.R = null;
    }

    public final void m() {
        if (this.S && this.i && this.N && X() == 3) {
            this.S = false;
            s("onWifiEnabled", Boolean.TRUE);
        }
    }

    public final boolean o() {
        h1 h1Var = this.x;
        if (h1Var == null) {
            return true;
        }
        try {
            return v() && h1Var.a(this);
        } catch (IOException | RuntimeException unused) {
            return false;
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        WebView webView = this.b;
        if (webView == null) {
            finish();
        } else {
            webView.evaluateJavascript("window.handleBack ? window.handleBack() : false", new S(this));
        }
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        if (this.b != null) {
            h();
        }
        V();
    }

    /* JADX WARN: Type inference failed for: r0v5, types: [a.Q] */
    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        C0000a c0000aE;
        super.onCreate(bundle);
        this.d = getSharedPreferences("monitor", 0);
        if (Build.VERSION.SDK_INT >= 33) {
            setRecentsScreenshotEnabled(false);
        }
        this.K.f(1);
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
            c0000aE = E(new JSONObject(this.d.getString("connection", "")));
        } catch (Exception unused) {
            c0000aE = null;
        }
        try {
            JSONArray jSONArray = new JSONArray(this.d.getString("connections", "[]"));
            for (int i = 0; i < jSONArray.length(); i++) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    try {
                        arrayList.add(E(jSONObjectOptJSONObject));
                    } catch (Exception unused2) {
                    }
                }
            }
        } catch (Exception unused3) {
        }
        I i2 = new I(arrayList, c0000aE);
        this.I = i2;
        if (i2.j().isEmpty() && R()) {
            this.d.edit().remove("simpleScope").remove("simpleMode").apply();
        }
        C0000a c0000a = (C0000a) this.I.b;
        this.O = c0000a;
        this.P = c0000a;
        boolean z = this.O != null;
        this.j = z;
        if (z) {
            this.K.f(6);
        }
        this.e = new O0(new C0015h0(this), new C0015h0(this));
        this.g = new P0(new C0015h0(this));
        ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
        this.A = new C0017i0(this);
        connectivityManager.registerNetworkCallback(new NetworkRequest.Builder().removeCapability(14).addTransportType(1).addCapability(15).build(), this.A, this.f95a);
        this.B = new C0019j0(this);
        boolean zG = g(connectivityManager);
        this.D = zG;
        I i3 = this.K;
        i3.getClass();
        i3.f(zG ? 16 : 17);
        connectivityManager.registerDefaultNetworkCallback(this.B, this.f95a);
        WebView webView = new WebView(this);
        this.b = webView;
        webView.setDefaultFocusHighlightEnabled(false);
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.addView(this.b, new FrameLayout.LayoutParams(-1, -1));
        frameLayout.setBackgroundColor(-16777216);
        int i4 = Build.VERSION.SDK_INT;
        if (i4 < 33) {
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
        h();
        this.b.setBackgroundColor(-16777216);
        this.b.addJavascriptInterface(new C0048y0(this), "Native");
        this.b.setWebViewClient(new C0021k0(this));
        Window window = getWindow();
        if (i4 >= 30) {
            window.setDecorFitsSystemWindows(false);
        } else {
            window.getDecorView().setSystemUiVisibility(1792);
        }
        window.setStatusBarColor(0);
        window.setNavigationBarColor(0);
        if (i4 >= 28) {
            window.setNavigationBarDividerColor(0);
        }
        if (i4 >= 29) {
            window.setStatusBarContrastEnforced(false);
            window.setNavigationBarContrastEnforced(false);
        }
        frameLayout.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: a.T
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view2, WindowInsets windowInsets) {
                int systemWindowInsetLeft;
                int systemWindowInsetTop;
                int systemWindowInsetRight;
                int i5;
                int i6;
                int i7 = MainActivity.T;
                MainActivity mainActivity = this.f26a;
                int i8 = Build.VERSION.SDK_INT;
                if (i8 >= 30) {
                    Insets insets = windowInsets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                    systemWindowInsetLeft = insets.left;
                    systemWindowInsetTop = insets.top;
                    systemWindowInsetRight = insets.right;
                    i6 = insets.bottom;
                    i5 = windowInsets.getInsets(WindowInsets.Type.ime()).bottom;
                } else {
                    systemWindowInsetLeft = windowInsets.getSystemWindowInsetLeft();
                    systemWindowInsetTop = windowInsets.getSystemWindowInsetTop();
                    systemWindowInsetRight = windowInsets.getSystemWindowInsetRight();
                    int systemWindowInsetBottom = windowInsets.getSystemWindowInsetBottom();
                    int iMin = Math.min(systemWindowInsetBottom, windowInsets.getStableInsetBottom());
                    if (systemWindowInsetBottom <= iMin) {
                        systemWindowInsetBottom = 0;
                    }
                    i5 = systemWindowInsetBottom;
                    i6 = iMin;
                }
                boolean z2 = i5 > i6;
                if (!z2) {
                    i5 = 0;
                }
                view2.setPadding(0, 0, 0, i5);
                JSONObject jSONObject = new JSONObject();
                mainActivity.c = jSONObject;
                MainActivity.H(jSONObject, "top", Integer.valueOf(systemWindowInsetTop));
                MainActivity.H(mainActivity.c, "left", Integer.valueOf(systemWindowInsetLeft));
                MainActivity.H(mainActivity.c, "right", Integer.valueOf(systemWindowInsetRight));
                MainActivity.H(mainActivity.c, "bottom", Integer.valueOf(z2 ? 0 : i6));
                mainActivity.s("onSystemInsets", mainActivity.c);
                if (i8 >= 30) {
                    return WindowInsets.CONSUMED;
                }
                WindowInsets windowInsetsConsumeStableInsets = windowInsets.consumeSystemWindowInsets().consumeStableInsets();
                return i8 >= 28 ? windowInsetsConsumeStableInsets.consumeDisplayCutout() : windowInsetsConsumeStableInsets;
            }
        });
        frameLayout.requestApplyInsets();
        if (i4 >= 33) {
            getOnBackInvokedDispatcher().registerOnBackInvokedCallback(0, new OnBackInvokedCallback() { // from class: a.Q
                @Override // android.window.OnBackInvokedCallback
                public final void onBackInvoked() {
                    MainActivity mainActivity = this.f22a;
                    int i5 = MainActivity.T;
                    WebView webView2 = mainActivity.b;
                    if (webView2 == null) {
                        mainActivity.finish();
                    } else {
                        webView2.evaluateJavascript("window.handleBack ? window.handleBack() : false", new S(mainActivity));
                    }
                }
            });
        }
        this.b.loadUrl("https://appassets.androidplatform.net/assets/index.html");
    }

    @Override // android.app.Activity
    public void onDestroy() {
        this.i = false;
        l();
        k(false);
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
        O0 o0 = this.e;
        if (o0 != null) {
            o0.close();
        }
        this.f95a.removeCallbacksAndMessages(null);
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
            P0 p0 = this.g;
            p0.f21a = false;
            Runnable runnable = (Runnable) p0.c;
            p0.c = null;
            if (runnable == null) {
                return;
            }
            for (String str : (String[]) p0.d) {
                if (Arrays.asList((String[]) p0.e).contains(str)) {
                    MainActivity mainActivity = (MainActivity) ((C0015h0) p0.b).f58a;
                    if (mainActivity.checkSelfPermission(str) != 0) {
                        if (mainActivity.f != null) {
                            d(mainActivity);
                            return;
                        } else if (mainActivity.l) {
                            mainActivity.k(false);
                            mainActivity.u("permission-denied", "Android не надав доступ до локальної мережі", null, null);
                            return;
                        } else {
                            mainActivity.j = false;
                            mainActivity.P("permission-denied", "Android не надав доступ до локальної мережі. Повтори підключення");
                            return;
                        }
                    }
                }
            }
            p0.e((String[]) p0.d, runnable);
        }
    }

    @Override // android.app.Activity
    public void onResume() {
        super.onResume();
        this.h = true;
        this.N = true;
        this.K.f(2);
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
            V();
            s("onAppResumed", Long.valueOf(SystemClock.elapsedRealtime()));
            m();
            if (this.g.f21a) {
                return;
            }
            i();
        }
    }

    @Override // android.app.Activity
    public void onStop() {
        this.K.f(3);
        F0 f0 = this.f;
        if (f0 != null) {
            f0.b();
        }
        if (this.l) {
            k(false);
            u("paused", "Пошук призупинено. Натисни «Повторити пошук»", null, null);
        }
        this.h = false;
        j();
        O0 o0 = this.e;
        if (o0 != null) {
            o0.k();
        }
        P0 p0 = this.g;
        if (p0 != null) {
            p0.c = null;
            p0.d = new String[0];
        }
        s("onAppPaused", Boolean.TRUE);
        WebView webView = this.b;
        if (webView != null) {
            webView.onPause();
            this.b.pauseTimers();
        }
        super.onStop();
    }

    public final void p(String str, String str2, boolean z) {
        long j;
        if (!this.h || this.k || R()) {
            return;
        }
        this.K.f(z ? 26 : 25);
        if (str2 == null || !str2.matches("[0-9]{1,15}")) {
            return;
        }
        try {
            int i = Integer.parseInt(str);
            if (i < 1 || i > 65535) {
                throw new NumberFormatException();
            }
            l();
            k(false);
            this.o.c();
            this.x = null;
            C0000a c0000a = (C0000a) this.I.b;
            this.O = c0000a;
            this.P = c0000a;
            this.j = this.O != null;
            this.l = true;
            this.e.k();
            this.m = str2;
            this.G = i;
            this.H = z;
            a1 a1Var = this.p;
            synchronized (a1Var) {
                a1Var.f40a++;
                a1Var.b = str2;
                a1Var.d = true;
                a1Var.c();
                j = a1Var.f40a;
            }
            this.F = j;
            u("scanning", "Визначаю підмережу…", null, null);
            if (v()) {
                U(this.F, str2);
            } else {
                C();
            }
        } catch (Exception unused) {
            k(false);
            this.m = str2;
            this.H = z;
            u("error", "Порт має бути від 1 до 65535", null, null);
        }
    }

    public final void q(String str, String str2) {
        JSONObject jSONObjectR = r();
        H(jSONObjectR, "action", str);
        H(jSONObjectR, "error", str2);
        s("onDisplayPreferences", jSONObjectR);
    }

    public final JSONObject r() {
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
                H(jSONObject2, key.substring(5), next.getValue());
            }
            if (key.startsWith("tiles.")) {
                H(jSONObject3, key.substring(6), next.getValue());
            }
        }
        ArrayList arrayListJ = this.I.j();
        int size = arrayListJ.size();
        int i = 0;
        while (true) {
            String strB = "default";
            if (i >= size) {
                break;
            }
            Object obj = arrayListJ.get(i);
            i++;
            C0000a c0000a = (C0000a) obj;
            if (c0000a != null) {
                strB = c0000a.b();
            }
            H(jSONObject3, strB, Integer.valueOf(W(c0000a)));
        }
        if (!jSONObject3.has("default")) {
            H(jSONObject3, "default", Integer.valueOf(this.J ? 6 : 3));
        }
        H(jSONObject, "poll", jSONObject2);
        H(jSONObject, "counts", jSONObject3);
        H(jSONObject, "simple", Boolean.valueOf(R()));
        return jSONObject;
    }

    public final void s(String str, Object obj) {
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

    public final void t(g1 g1Var) {
        String str;
        String str2;
        int i;
        JSONObject jSONObject = new JSONObject();
        H(jSONObject, "requestId", this.m);
        H(jSONObject, "transport", "v5");
        H(jSONObject, "phase", g1Var.h ? "done" : "scanning");
        i1 i1Var = g1Var.c;
        D d = g1Var.f;
        if (i1Var == null) {
            str = "VPN";
        } else {
            str = d == null ? "Wi-Fi" : "Wi-Fi + VPN";
        }
        H(jSONObject, "network", str);
        int i2 = 0;
        D d2 = g1Var.e;
        H(jSONObject, "checked", Integer.valueOf((d2 == null ? 0 : d2.n.get()) + (d == null ? 0 : d.n.get())));
        H(jSONObject, "total", Integer.valueOf((d2 == null ? 0 : d2.b.size()) + (d == null ? 0 : d.b.size())));
        H(jSONObject, "vpn", Boolean.TRUE);
        H(jSONObject, "subnet", this.d.getString("vpnLan", ""));
        boolean z = g1Var.h;
        P0 p0 = g1Var.d;
        if (!z) {
            str2 = "Шукаю логери…";
        } else if (d == null) {
            str2 = "VPN не надав окремої підмережі.";
        } else {
            str2 = (g1Var.i || p0.f21a) ? "Перевірено частину адрес." : "Пошук завершено";
        }
        H(jSONObject, "text", str2);
        JSONArray jSONArray = new JSONArray();
        ArrayList arrayListB = g1Var.b();
        if (g1Var.h) {
            boolean z2 = g1Var.i || p0.f21a;
            boolean zIsEmpty = arrayListB.isEmpty();
            I i3 = this.K;
            i3.getClass();
            if (z2) {
                i = !zIsEmpty ? 32 : 31;
            } else {
                i = !zIsEmpty ? 30 : 29;
            }
            i3.f(i);
        }
        int size = arrayListB.size();
        while (i2 < size) {
            Object obj = arrayListB.get(i2);
            i2++;
            f1 f1Var = (f1) obj;
            A a2 = f1Var.b;
            JSONObject jSONObject2 = new JSONObject();
            H(jSONObject2, "route", f1Var.f53a);
            H(jSONObject2, "host", a2.f0a);
            H(jSONObject2, "source", a2.e);
            H(jSONObject2, "serial", a2.b);
            H(jSONObject2, "kind", a2.c);
            H(jSONObject2, "name", a2.d);
            H(jSONObject2, "early", Boolean.valueOf(a2.a()));
            jSONArray.put(jSONObject2);
        }
        H(jSONObject, "items", jSONArray);
        s("onLanScan", jSONObject);
    }

    public final void u(String str, String str2, D d, E e) {
        int i;
        int i2 = 0;
        boolean z = "error".equals(str) && this.l && X() == 1 && (this.H || !g((ConnectivityManager) getSystemService("connectivity")));
        if (z) {
            this.K.f(15);
            this.S = true;
            str2 = "Wi-Fi вимкнено";
        }
        if ("error".equals(str)) {
            this.K.f(27);
        } else if ("done".equals(str) && d != null) {
            I i3 = this.K;
            boolean z2 = d.r;
            boolean zIsEmpty = d.j().isEmpty();
            i3.getClass();
            if (z2) {
                i = !zIsEmpty ? 32 : 31;
            } else {
                i = !zIsEmpty ? 30 : 29;
            }
            i3.f(i);
        } else if ("cancelled".equals(str)) {
            this.K.f(28);
        } else {
            this.K.k(str);
        }
        JSONObject jSONObject = new JSONObject();
        H(jSONObject, "requestId", this.m);
        H(jSONObject, "transport", this.H ? "modbus-tcp" : "v5");
        H(jSONObject, "port", Integer.valueOf(this.G));
        H(jSONObject, "phase", str);
        if (z) {
            H(jSONObject, "wifiDisabled", Boolean.TRUE);
        }
        H(jSONObject, "text", str2);
        H(jSONObject, "network", e == null ? "" : e.b);
        H(jSONObject, "checked", Integer.valueOf(d == null ? 0 : d.n.get()));
        H(jSONObject, "total", Integer.valueOf(d == null ? 0 : d.b.size()));
        H(jSONObject, "limited", Boolean.valueOf(e != null && e.f));
        H(jSONObject, "timeLimited", Boolean.valueOf(d != null && d.r));
        JSONArray jSONArray = new JSONArray();
        if (d != null) {
            ArrayList arrayListJ = d.j();
            int size = arrayListJ.size();
            while (i2 < size) {
                Object obj = arrayListJ.get(i2);
                i2++;
                A a2 = (A) obj;
                JSONObject jSONObject2 = new JSONObject();
                H(jSONObject2, "host", a2.f0a);
                H(jSONObject2, "serial", a2.b);
                H(jSONObject2, "kind", a2.c);
                H(jSONObject2, "name", a2.d);
                H(jSONObject2, "source", a2.e);
                if (!this.H && a2.a()) {
                    H(jSONObject2, "early", Boolean.TRUE);
                }
                if (this.H) {
                    H(jSONObject2, "port", Integer.valueOf(a2.f));
                }
                jSONArray.put(jSONObject2);
            }
        }
        H(jSONObject, "items", jSONArray);
        s("onLanScan", jSONObject);
    }

    public final boolean v() {
        for (String str : P0.d(Build.VERSION.SDK_INT, getApplicationInfo().targetSdkVersion)) {
            if (checkSelfPermission(str) != 0) {
                return false;
            }
        }
        return true;
    }

    public final String[] z(C0000a c0000a) {
        if (c0000a == null || !this.d.contains(x(c0000a))) {
            String[] strArr = new String[9];
            Arrays.fill(strArr, "");
            return strArr;
        }
        String[] strArr2 = new String[9];
        Arrays.fill(strArr2, "");
        try {
            JSONArray jSONArray = new JSONArray(this.d.getString(x(c0000a), "[]"));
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
}
