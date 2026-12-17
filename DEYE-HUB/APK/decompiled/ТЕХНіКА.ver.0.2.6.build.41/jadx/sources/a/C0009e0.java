package a;

import android.net.ConnectivityManager;
import android.net.LinkAddress;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.RouteInfo;
import android.os.SystemClock;
import java.io.IOException;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.Socket;
import java.net.UnknownHostException;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArraySet;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.e0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0009e0 implements I0, F0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MainActivity f49a;

    public /* synthetic */ C0009e0(MainActivity mainActivity) {
        this.f49a = mainActivity;
    }

    @Override // a.I0
    public void a(long j, C0000a c0000a, C0008e c0008e, LinkedHashMap linkedHashMap) {
        this.f49a.f92a.post(new X(this, j, c0000a, c0008e, linkedHashMap, 2));
    }

    @Override // a.F0
    public boolean b(C0000a c0000a) {
        ConnectivityManager connectivityManager = (ConnectivityManager) this.f49a.getSystemService("connectivity");
        if (!c0000a.c && this.f49a.O == c0000a) {
            boolean zF = MainActivity.f(connectivityManager);
            boolean z = this.f49a.x != null;
            C0000a c0000a2 = this.f49a.P;
            if (zF && !z && c0000a == c0000a2) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:60:0x0108  */
    @Override // a.F0
    public Socket c(C0000a c0000a, boolean z) throws UnknownHostException {
        int iMax;
        Socket socket = null;
        if (this.f49a.O == c0000a) {
            MainActivity mainActivity = this.f49a;
            ConnectivityManager connectivityManager = (ConnectivityManager) mainActivity.getSystemService("connectivity");
            InetAddress byName = InetAddress.getByName(c0000a.f38a);
            CopyOnWriteArraySet copyOnWriteArraySet = mainActivity.C;
            LinkedHashSet<Network> linkedHashSet = new LinkedHashSet(copyOnWriteArraySet);
            Collections.addAll(linkedHashSet, connectivityManager.getAllNetworks());
            int i = z ? -1 : 0;
            Network network = null;
            for (Network network2 : linkedHashSet) {
                NetworkCapabilities networkCapabilities = connectivityManager.getNetworkCapabilities(network2);
                int i2 = 4;
                if (networkCapabilities != null ? !(networkCapabilities.hasTransport(4) || !networkCapabilities.hasTransport(1)) : copyOnWriteArraySet.contains(network2)) {
                    LinkProperties linkProperties = connectivityManager.getLinkProperties(network2);
                    if (linkProperties != null) {
                        iMax = 0;
                        for (LinkAddress linkAddress : linkProperties.getLinkAddresses()) {
                            InetAddress address = linkAddress.getAddress();
                            int prefixLength = linkAddress.getPrefixLength();
                            if ((byName instanceof Inet4Address) && (address instanceof Inet4Address) && prefixLength > 0 && prefixLength <= 32) {
                                byte[] address2 = byName.getAddress();
                                byte[] address3 = address.getAddress();
                                int i3 = 0;
                                while (true) {
                                    if (i3 >= i2 || prefixLength <= 0) {
                                        iMax = Math.max(iMax, linkAddress.getPrefixLength());
                                        break;
                                    }
                                    if (((address2[i3] ^ address3[i3]) & (255 << (8 - Math.min(8, prefixLength)))) != 0) {
                                        break;
                                    }
                                    i3++;
                                    prefixLength -= 8;
                                    i2 = 4;
                                }
                            }
                            i2 = 4;
                        }
                        for (RouteInfo routeInfo : linkProperties.getRoutes()) {
                            if (routeInfo.matches(byName)) {
                                iMax = Math.max(iMax, routeInfo.getDestination().getPrefixLength());
                            }
                        }
                    } else {
                        iMax = 0;
                    }
                    if (iMax > i) {
                        network = network2;
                        i = iMax;
                    }
                }
                socket = null;
            }
            if (network != null) {
                return network.getSocketFactory().createSocket();
            }
        }
        return socket;
    }

    @Override // a.I0
    public void d(final long j, final C0000a c0000a, final String str, final String str2, final Map map, final boolean z) {
        this.f49a.f92a.post(new Runnable() { // from class: a.d0
            @Override // java.lang.Runnable
            public final void run() {
                C0009e0 c0009e0 = this.f46a;
                long j2 = j;
                C0000a c0000a2 = c0000a;
                String str3 = str;
                String str4 = str2;
                Map map2 = map;
                boolean z2 = z;
                if (c0009e0.f49a.e.b(j2, c0000a2)) {
                    MainActivity mainActivity = c0009e0.f49a;
                    if (!mainActivity.h || mainActivity.k || mainActivity.l || mainActivity.O != c0000a2) {
                        return;
                    }
                    c0009e0.f49a.M(c0000a2, str3, str4, map2, z2);
                }
            }
        });
    }

    @Override // a.I0
    public void e(final long j, final C0000a c0000a, final boolean z) {
        this.f49a.f92a.post(new Runnable() { // from class: a.b0
            @Override // java.lang.Runnable
            public final void run() {
                C0009e0 c0009e0 = this.f41a;
                long j2 = j;
                C0000a c0000a2 = c0000a;
                boolean z2 = z;
                if (c0009e0.f49a.e.b(j2, c0000a2) && c0009e0.f49a.O == c0000a2) {
                    MainActivity mainActivity = c0009e0.f49a;
                    if (mainActivity.f != null || mainActivity.l) {
                        return;
                    }
                    if (z2 || !MainActivity.a(mainActivity, c0000a2, null, -1)) {
                        MainActivity mainActivity2 = c0009e0.f49a;
                        if (mainActivity2.H(j2, c0000a2)) {
                            long jElapsedRealtime = SystemClock.elapsedRealtime();
                            V0 v0 = mainActivity2.q;
                            v0.getClass();
                            if (c0000a2 == null || c0000a2.c) {
                                return;
                            }
                            if (!v0.f29a.equals(c0000a2.a())) {
                                v0.f29a = c0000a2.a();
                                v0.b = 0;
                            }
                            int i = v0.b + 1;
                            v0.b = i;
                            if (v0.d || jElapsedRealtime < v0.c) {
                                return;
                            }
                            if (z2 || i >= 3) {
                                v0.d = true;
                                v0.c = jElapsedRealtime + 60000;
                                try {
                                    f1 f1VarC = f1.c(mainActivity2);
                                    if (f1VarC.b != null || !f1VarC.c.a(c0000a2.f38a)) {
                                        v0.d = false;
                                        return;
                                    }
                                    long j3 = 1 + mainActivity2.t;
                                    mainActivity2.t = j3;
                                    W0 w0 = new W0(new Z(f1VarC));
                                    mainActivity2.s = w0;
                                    mainActivity2.r.execute(new RunnableC0001a0(mainActivity2, w0, c0000a2, f1VarC, j3, j2));
                                } catch (IOException | RuntimeException unused) {
                                    v0.d = false;
                                }
                            }
                        }
                    }
                }
            }
        });
    }

    @Override // a.I0
    public void f(long j, C0000a c0000a, String str, String str2) {
        this.f49a.f92a.post(new X(this, j, c0000a, str, str2));
    }

    /* JADX WARN: Code duplicated, block: B:37:0x0089  */
    @Override // a.I0
    public void g(final long j, final C0000a c0000a, final Q0 q0, final O0 o0, final LinkedHashMap linkedHashMap, final long j2) {
        final boolean z;
        final long jElapsedRealtime = SystemClock.elapsedRealtime();
        MainActivity mainActivity = this.f49a;
        L0 l0 = mainActivity.e;
        Socket socket = l0.k;
        NetworkCapabilities networkCapabilities = null;
        InetAddress localAddress = (l0.b(j, c0000a) && socket != null && socket.isConnected()) ? socket.getLocalAddress() : null;
        if (localAddress == null || localAddress.isAnyLocalAddress()) {
            z = false;
        } else {
            try {
                ConnectivityManager connectivityManager = (ConnectivityManager) mainActivity.getSystemService("connectivity");
                Network activeNetwork = connectivityManager.getActiveNetwork();
                if (activeNetwork != null) {
                    networkCapabilities = connectivityManager.getNetworkCapabilities(activeNetwork);
                }
                if (networkCapabilities == null || !networkCapabilities.hasTransport(4)) {
                    z = false;
                } else {
                    Network[] allNetworks = connectivityManager.getAllNetworks();
                    int length = allNetworks.length;
                    int i = 0;
                    boolean z2 = false;
                    loop0: while (true) {
                        if (i < length) {
                            Network network = allNetworks[i];
                            LinkProperties linkProperties = connectivityManager.getLinkProperties(network);
                            if (linkProperties != null) {
                                Iterator<LinkAddress> it = linkProperties.getLinkAddresses().iterator();
                                while (it.hasNext()) {
                                    if (localAddress.equals(it.next().getAddress())) {
                                        if (!network.equals(activeNetwork)) {
                                            break loop0;
                                        } else {
                                            z2 = true;
                                        }
                                    }
                                }
                            }
                            i++;
                        } else {
                            z = z2;
                        }
                    }
                    z = false;
                }
            } catch (RuntimeException unused) {
            }
        }
        this.f49a.f92a.post(new Runnable() { // from class: a.c0
            @Override // java.lang.Runnable
            public final void run() {
                C0009e0 c0009e0 = this.f43a;
                long j3 = j;
                C0000a c0000a2 = c0000a;
                Q0 q1 = q0;
                O0 o1 = o0;
                LinkedHashMap linkedHashMap2 = linkedHashMap;
                long j4 = j2;
                long j5 = jElapsedRealtime;
                boolean z3 = z;
                if (c0009e0.f49a.e.b(j3, c0000a2)) {
                    MainActivity mainActivity2 = c0009e0.f49a;
                    if (mainActivity2.h && !mainActivity2.k && mainActivity2.O == c0000a2) {
                        if (!c0009e0.f49a.n()) {
                            MainActivity mainActivity3 = c0009e0.f49a;
                            mainActivity3.P("error", "Мережа змінилася. Повтори пошук", c0000a2, mainActivity3.o.a(c0000a2));
                            mainActivity3.j(true);
                            return;
                        }
                        c0009e0.f49a.i();
                        MainActivity mainActivity4 = c0009e0.f49a;
                        mainActivity4.q.b = 0;
                        C0002b c0002b = mainActivity4.o;
                        synchronized (c0002b) {
                            if (c0000a2 == c0002b.b && !c0002b.f40a.isEmpty() && !c0002b.d) {
                                c0002b.c = true;
                            }
                        }
                        JSONObject jSONObjectB = MainActivity.b(c0000a2, q1, o1, linkedHashMap2, j4);
                        MainActivity.G(jSONObjectB, "generation", Long.valueOf(j3));
                        MainActivity mainActivity5 = c0009e0.f49a;
                        long j6 = mainActivity5.n + 1;
                        mainActivity5.n = j6;
                        MainActivity.G(jSONObjectB, "sequence", Long.valueOf(j6));
                        MainActivity.G(jSONObjectB, "elapsedMs", Long.valueOf(j5));
                        MainActivity.G(jSONObjectB, "ageMs", Long.valueOf(Math.max(0L, SystemClock.elapsedRealtime() - j5)));
                        MainActivity.G(jSONObjectB, "viaVpn", Boolean.valueOf(z3));
                        MainActivity.G(jSONObjectB, "attempt", c0009e0.f49a.o.a(c0000a2));
                        c0009e0.f49a.r("onTelemetry", jSONObjectB);
                    }
                }
            }
        });
    }

    @Override // a.F0
    public Socket h() {
        MainActivity mainActivity = this.f49a;
        return mainActivity.W(mainActivity.O, mainActivity.P, mainActivity.x);
    }
}
