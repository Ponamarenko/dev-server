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
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArraySet;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.c0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0005c0 implements E0, B0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f41a;

    public /* synthetic */ C0005c0(MainActivity mainActivity) {
        this.f41a = mainActivity;
    }

    public static String j(ArrayList arrayList) {
        if (arrayList.size() > 100) {
            throw new IllegalArgumentException();
        }
        StringBuilder sb = new StringBuilder("TEHNIKA Android 0.2.5");
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            Object obj = arrayList.get(i);
            i++;
            sb.append('\n');
            sb.append(((D) obj).name());
        }
        return sb.toString();
    }

    @Override // a.E0
    public void a(long j, C0000a c0000a, C0008e c0008e, LinkedHashMap linkedHashMap) {
        ((MainActivity) this.f41a).f85a.post(new V(this, j, c0000a, c0008e, linkedHashMap, 2));
    }

    @Override // a.B0
    public boolean b(C0000a c0000a) {
        ConnectivityManager connectivityManager = (ConnectivityManager) ((MainActivity) this.f41a).getSystemService("connectivity");
        if (!c0000a.c && ((MainActivity) this.f41a).M == c0000a) {
            boolean zD = MainActivity.d(connectivityManager);
            boolean z = ((MainActivity) this.f41a).x != null;
            C0000a c0000a2 = ((MainActivity) this.f41a).N;
            if (zD && !z && c0000a == c0000a2) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:60:0x010c  */
    @Override // a.B0
    public Socket c(C0000a c0000a, boolean z) throws UnknownHostException {
        int iMax;
        Socket socket = null;
        if (((MainActivity) this.f41a).M == c0000a) {
            MainActivity mainActivity = (MainActivity) this.f41a;
            ConnectivityManager connectivityManager = (ConnectivityManager) mainActivity.getSystemService("connectivity");
            InetAddress byName = InetAddress.getByName(c0000a.f37a);
            CopyOnWriteArraySet copyOnWriteArraySet = mainActivity.A;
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

    @Override // a.E0
    public void d(final long j, final C0000a c0000a, final String str, final String str2, final Map map, final boolean z) {
        ((MainActivity) this.f41a).f85a.post(new Runnable() { // from class: a.b0
            @Override // java.lang.Runnable
            public final void run() {
                C0005c0 c0005c0 = this.f40a;
                long j2 = j;
                C0000a c0000a2 = c0000a;
                String str3 = str;
                String str4 = str2;
                Map map2 = map;
                boolean z2 = z;
                if (((MainActivity) c0005c0.f41a).e.b(j2, c0000a2)) {
                    MainActivity mainActivity = (MainActivity) c0005c0.f41a;
                    if (!mainActivity.h || mainActivity.k || mainActivity.l || mainActivity.M != c0000a2) {
                        return;
                    }
                    ((MainActivity) c0005c0.f41a).H(c0000a2, str3, str4, map2, z2);
                }
            }
        });
    }

    @Override // a.E0
    public void e(final long j, final C0000a c0000a, final boolean z) {
        ((MainActivity) this.f41a).f85a.post(new Runnable() { // from class: a.Z
            @Override // java.lang.Runnable
            public final void run() {
                C0005c0 c0005c0 = this.f36a;
                c0005c0.getClass();
                int i = MainActivity.Q;
                MainActivity mainActivity = (MainActivity) c0005c0.f41a;
                long j2 = j;
                C0000a c0000a2 = c0000a;
                if (mainActivity.C(j2, c0000a2)) {
                    long jElapsedRealtime = SystemClock.elapsedRealtime();
                    R0 r0 = mainActivity.q;
                    r0.getClass();
                    if (c0000a2 == null || c0000a2.c) {
                        return;
                    }
                    if (!r0.f23a.equals(c0000a2.a())) {
                        r0.f23a = c0000a2.a();
                        r0.b = 0;
                    }
                    int i2 = r0.b + 1;
                    r0.b = i2;
                    if (r0.d || jElapsedRealtime < r0.c) {
                        return;
                    }
                    if (z || i2 >= 3) {
                        r0.d = true;
                        r0.c = jElapsedRealtime + 60000;
                        try {
                            W0 w0C = W0.c(mainActivity);
                            if (w0C.b != null || !w0C.c.a(c0000a2.f37a)) {
                                r0.d = false;
                                return;
                            }
                            long j3 = 1 + mainActivity.t;
                            mainActivity.t = j3;
                            S0 s0 = new S0(new X(w0C));
                            mainActivity.s = s0;
                            mainActivity.r.execute(new Y(mainActivity, s0, c0000a2, w0C, j3, j2));
                        } catch (IOException | RuntimeException unused) {
                            r0.d = false;
                        }
                    }
                }
            }
        });
    }

    @Override // a.E0
    public void f(long j, C0000a c0000a, String str, String str2) {
        ((MainActivity) this.f41a).f85a.post(new V(this, j, c0000a, str, str2));
    }

    /* JADX WARN: Code duplicated, block: B:37:0x008b  */
    @Override // a.E0
    public void g(final long j, final C0000a c0000a, final M0 m0, final K0 k0, final LinkedHashMap linkedHashMap, final long j2) {
        final boolean z;
        final long jElapsedRealtime = SystemClock.elapsedRealtime();
        MainActivity mainActivity = (MainActivity) this.f41a;
        H0 h0 = mainActivity.e;
        Socket socket = h0.k;
        NetworkCapabilities networkCapabilities = null;
        InetAddress localAddress = (h0.b(j, c0000a) && socket != null && socket.isConnected()) ? socket.getLocalAddress() : null;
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
        ((MainActivity) this.f41a).f85a.post(new Runnable() { // from class: a.a0
            @Override // java.lang.Runnable
            public final void run() {
                C0005c0 c0005c0 = this.f38a;
                long j3 = j;
                C0000a c0000a2 = c0000a;
                M0 m1 = m0;
                K0 k1 = k0;
                LinkedHashMap linkedHashMap2 = linkedHashMap;
                long j4 = j2;
                long j5 = jElapsedRealtime;
                boolean z3 = z;
                if (((MainActivity) c0005c0.f41a).e.b(j3, c0000a2)) {
                    MainActivity mainActivity2 = (MainActivity) c0005c0.f41a;
                    if (mainActivity2.h && !mainActivity2.k && mainActivity2.M == c0000a2) {
                        if (!((MainActivity) c0005c0.f41a).k()) {
                            MainActivity mainActivity3 = (MainActivity) c0005c0.f41a;
                            mainActivity3.K("error", "Мережа змінилася. Повтори пошук", c0000a2, mainActivity3.o.a(c0000a2));
                            mainActivity3.h(true);
                            return;
                        }
                        ((MainActivity) c0005c0.f41a).g();
                        MainActivity mainActivity4 = (MainActivity) c0005c0.f41a;
                        mainActivity4.q.b = 0;
                        C0002b c0002b = mainActivity4.o;
                        synchronized (c0002b) {
                            if (c0000a2 == c0002b.b && !c0002b.f39a.isEmpty() && !c0002b.d) {
                                c0002b.c = true;
                            }
                        }
                        JSONObject jSONObjectA = MainActivity.a(c0000a2, m1, k1, linkedHashMap2, j4);
                        MainActivity.B(jSONObjectA, "generation", Long.valueOf(j3));
                        MainActivity mainActivity5 = (MainActivity) c0005c0.f41a;
                        long j6 = mainActivity5.n + 1;
                        mainActivity5.n = j6;
                        MainActivity.B(jSONObjectA, "sequence", Long.valueOf(j6));
                        MainActivity.B(jSONObjectA, "elapsedMs", Long.valueOf(j5));
                        MainActivity.B(jSONObjectA, "ageMs", Long.valueOf(Math.max(0L, SystemClock.elapsedRealtime() - j5)));
                        MainActivity.B(jSONObjectA, "viaVpn", Boolean.valueOf(z3));
                        MainActivity.B(jSONObjectA, "attempt", ((MainActivity) c0005c0.f41a).o.a(c0000a2));
                        ((MainActivity) c0005c0.f41a).o("onTelemetry", jSONObjectA);
                    }
                }
            }
        });
    }

    @Override // a.B0
    public Socket h() {
        MainActivity mainActivity = (MainActivity) this.f41a;
        return mainActivity.R(mainActivity.M, mainActivity.N, mainActivity.x);
    }

    public synchronized void i(D d) {
        if (d != null) {
            try {
                if (((ArrayDeque) this.f41a).peekLast() != d) {
                    if (((ArrayDeque) this.f41a).size() == 100) {
                        ((ArrayDeque) this.f41a).removeFirst();
                    }
                    ((ArrayDeque) this.f41a).addLast(d);
                }
            } catch (Throwable th) {
                throw th;
            }
        }
    }

    public C0005c0() {
        this.f41a = new ArrayDeque();
    }
}
