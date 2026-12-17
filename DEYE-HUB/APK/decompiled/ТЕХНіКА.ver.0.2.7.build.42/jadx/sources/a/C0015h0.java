package a;

import android.net.ConnectivityManager;
import android.net.LinkAddress;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.RouteInfo;
import android.os.Handler;
import android.os.SystemClock;
import java.io.IOException;
import java.net.DatagramSocket;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.Socket;
import java.net.SocketAddress;
import java.net.UnknownHostException;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArraySet;
import org.json.JSONObject;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.h0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0015h0 implements L0, J0, C {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f58a;

    public /* synthetic */ C0015h0(Object obj) {
        this.f58a = obj;
    }

    @Override // a.L0
    public void a(long j, C0000a c0000a, C0008e c0008e, LinkedHashMap linkedHashMap) {
        ((MainActivity) this.f58a).f95a.post(new Z(this, j, c0000a, c0008e, linkedHashMap, 2));
    }

    @Override // a.J0
    public boolean b(C0000a c0000a) {
        ConnectivityManager connectivityManager = (ConnectivityManager) ((MainActivity) this.f58a).getSystemService("connectivity");
        if (!c0000a.c && ((MainActivity) this.f58a).O == c0000a) {
            boolean zG = MainActivity.g(connectivityManager);
            boolean z = ((MainActivity) this.f58a).x != null;
            C0000a c0000a2 = ((MainActivity) this.f58a).P;
            if (zG && !z && c0000a == c0000a2) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:60:0x010c  */
    @Override // a.J0
    public Socket c(C0000a c0000a, boolean z) throws UnknownHostException {
        int iMax;
        Socket socket = null;
        if (((MainActivity) this.f58a).O == c0000a) {
            MainActivity mainActivity = (MainActivity) this.f58a;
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

    @Override // a.L0
    public void d(final long j, final C0000a c0000a, final String str, final String str2, final Map map, final boolean z) {
        ((MainActivity) this.f58a).f95a.post(new Runnable() { // from class: a.g0
            @Override // java.lang.Runnable
            public final void run() {
                C0015h0 c0015h0 = this.f55a;
                long j2 = j;
                C0000a c0000a2 = c0000a;
                String str3 = str;
                String str4 = str2;
                Map map2 = map;
                boolean z2 = z;
                if (((MainActivity) c0015h0.f58a).e.b(j2, c0000a2)) {
                    MainActivity mainActivity = (MainActivity) c0015h0.f58a;
                    if (!mainActivity.h || mainActivity.k || mainActivity.l || mainActivity.O != c0000a2) {
                        return;
                    }
                    ((MainActivity) c0015h0.f58a).N(c0000a2, str3, str4, map2, z2);
                }
            }
        });
    }

    @Override // a.L0
    public void e(final long j, final C0000a c0000a, final boolean z) {
        ((MainActivity) this.f58a).f95a.post(new Runnable() { // from class: a.e0
            @Override // java.lang.Runnable
            public final void run() {
                C0015h0 c0015h0 = this.f49a;
                final long j2 = j;
                final C0000a c0000a2 = c0000a;
                boolean z2 = z;
                if (((MainActivity) c0015h0.f58a).e.b(j2, c0000a2) && ((MainActivity) c0015h0.f58a).O == c0000a2) {
                    MainActivity mainActivity = (MainActivity) c0015h0.f58a;
                    if (mainActivity.f != null || mainActivity.l) {
                        return;
                    }
                    if (z2 || !MainActivity.b(mainActivity, c0000a2, null, -1)) {
                        final MainActivity mainActivity2 = (MainActivity) c0015h0.f58a;
                        I i = mainActivity2.K;
                        if (mainActivity2.I(j2, c0000a2)) {
                            long jElapsedRealtime = SystemClock.elapsedRealtime();
                            Y0 y0 = mainActivity2.q;
                            y0.getClass();
                            if (c0000a2 == null || c0000a2.c) {
                                return;
                            }
                            if (!y0.f35a.equals(c0000a2.a())) {
                                y0.f35a = c0000a2.a();
                                y0.b = 0;
                            }
                            int i2 = y0.b + 1;
                            y0.b = i2;
                            if (y0.d || jElapsedRealtime < y0.c) {
                                return;
                            }
                            if (z2 || i2 >= 3) {
                                y0.d = true;
                                y0.c = jElapsedRealtime + 60000;
                                try {
                                    final i1 i1VarC = i1.c(mainActivity2);
                                    Network network = i1VarC.b;
                                    if (network != null || !i1VarC.c.a(c0000a2.f38a)) {
                                        i.f(network != null ? 36 : 35);
                                        y0.d = false;
                                        return;
                                    }
                                    i.f(34);
                                    final long j3 = 1 + mainActivity2.t;
                                    mainActivity2.t = j3;
                                    final Z0 z0 = new Z0(new C0003b0(i1VarC));
                                    mainActivity2.s = z0;
                                    mainActivity2.r.execute(new Runnable() { // from class: a.c0
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            String strA;
                                            boolean z3;
                                            Z0 z1 = z0;
                                            final C0000a c0000a3 = c0000a2;
                                            final i1 i1Var = i1VarC;
                                            int i3 = MainActivity.T;
                                            final MainActivity mainActivity3 = mainActivity2;
                                            try {
                                                strA = z1.a(c0000a3, i1Var.c);
                                                z1.close();
                                                z3 = false;
                                            } catch (IOException | RuntimeException unused) {
                                                z1.close();
                                                strA = null;
                                                z3 = true;
                                            } catch (Throwable th) {
                                                z1.close();
                                                throw th;
                                            }
                                            final String str = strA;
                                            final boolean z4 = z3;
                                            Handler handler = mainActivity3.f95a;
                                            final long j4 = j3;
                                            final long j5 = j2;
                                            handler.post(new Runnable() { // from class: a.d0
                                                /* JADX WARN: Type inference fix 'apply assigned field type' failed
                                                java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
                                                	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                                                	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                                                	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                                                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                                                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                                                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                                                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                                                 */
                                                @Override // java.lang.Runnable
                                                public final void run() {
                                                    i1 i1Var2 = i1Var;
                                                    MainActivity mainActivity4 = mainActivity3;
                                                    if (j4 != mainActivity4.t) {
                                                        return;
                                                    }
                                                    mainActivity4.s = null;
                                                    mainActivity4.q.d = false;
                                                    String str2 = str;
                                                    I i4 = mainActivity4.K;
                                                    if (str2 == null) {
                                                        i4.f(z4 ? 38 : 39);
                                                        return;
                                                    }
                                                    long j6 = j5;
                                                    C0000a c0000a4 = c0000a3;
                                                    if (!mainActivity4.I(j6, c0000a4)) {
                                                        i4.f(37);
                                                        return;
                                                    }
                                                    try {
                                                        if (!i1Var2.d(i1.c(mainActivity4))) {
                                                            i4.f(37);
                                                            return;
                                                        }
                                                        i4.f(40);
                                                        C0000a c0000a5 = new C0000a(str2, c0000a4.d(), c0000a4.e, c0000a4.f, c0000a4.b, false);
                                                        JSONObject jSONObject = new JSONObject();
                                                        MainActivity.H(jSONObject, "previous", MainActivity.n(c0000a4));
                                                        MainActivity.H(jSONObject, "candidate", MainActivity.n(c0000a5));
                                                        mainActivity4.s("onLoggerRecovered", jSONObject);
                                                    } catch (IOException | RuntimeException unused2) {
                                                        i4.f(36);
                                                    }
                                                }
                                            });
                                        }
                                    });
                                } catch (IOException | RuntimeException unused) {
                                    i.f(36);
                                    y0.d = false;
                                }
                            }
                        }
                    }
                }
            }
        });
    }

    @Override // a.L0
    public void f(long j, C0000a c0000a, G g) {
        ((MainActivity) this.f58a).f95a.post(new RunnableC0001a0(this, j, c0000a, g, 1));
    }

    @Override // a.C
    public Socket g() {
        return ((Network) this.f58a).getSocketFactory().createSocket();
    }

    @Override // a.L0
    public void h(long j, C0000a c0000a, String str, String str2) {
        ((MainActivity) this.f58a).f95a.post(new Z(this, j, c0000a, str, str2));
    }

    @Override // a.J0
    public Socket i(F f) {
        MainActivity mainActivity = (MainActivity) this.f58a;
        return MainActivity.a(mainActivity, mainActivity.O, ((MainActivity) this.f58a).P, ((MainActivity) this.f58a).x, f);
    }

    /* JADX WARN: Code duplicated, block: B:37:0x008b  */
    @Override // a.L0
    public void j(final long j, final C0000a c0000a, final T0 t0, final R0 r0, final LinkedHashMap linkedHashMap, final long j2) {
        final boolean z;
        final long jElapsedRealtime = SystemClock.elapsedRealtime();
        MainActivity mainActivity = (MainActivity) this.f58a;
        O0 o0 = mainActivity.e;
        Socket socket = o0.o;
        NetworkCapabilities networkCapabilities = null;
        InetAddress localAddress = (o0.b(j, c0000a) && socket != null && socket.isConnected()) ? socket.getLocalAddress() : null;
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
        ((MainActivity) this.f58a).f95a.post(new Runnable() { // from class: a.f0
            @Override // java.lang.Runnable
            public final void run() {
                C0015h0 c0015h0 = this.f52a;
                long j3 = j;
                C0000a c0000a2 = c0000a;
                T0 t1 = t0;
                R0 r1 = r0;
                LinkedHashMap linkedHashMap2 = linkedHashMap;
                long j4 = j2;
                long j5 = jElapsedRealtime;
                boolean z3 = z;
                if (((MainActivity) c0015h0.f58a).e.b(j3, c0000a2)) {
                    MainActivity mainActivity2 = (MainActivity) c0015h0.f58a;
                    if (mainActivity2.h && !mainActivity2.k && mainActivity2.O == c0000a2) {
                        if (!((MainActivity) c0015h0.f58a).o()) {
                            MainActivity mainActivity3 = (MainActivity) c0015h0.f58a;
                            mainActivity3.K.f(20);
                            mainActivity3.Q("error", "Мережа змінилася. Повтори пошук", c0000a2, mainActivity3.o.a(c0000a2));
                            mainActivity3.k(true);
                            return;
                        }
                        ((MainActivity) c0015h0.f58a).j();
                        MainActivity mainActivity4 = (MainActivity) c0015h0.f58a;
                        mainActivity4.q.b = 0;
                        C0002b c0002b = mainActivity4.o;
                        synchronized (c0002b) {
                            if (c0000a2 == c0002b.b && !c0002b.f41a.isEmpty() && !c0002b.d) {
                                c0002b.c = true;
                            }
                        }
                        JSONObject jSONObjectC = MainActivity.c(c0000a2, t1, r1, linkedHashMap2, j4);
                        MainActivity.H(jSONObjectC, "generation", Long.valueOf(j3));
                        MainActivity mainActivity5 = (MainActivity) c0015h0.f58a;
                        long j6 = mainActivity5.n + 1;
                        mainActivity5.n = j6;
                        MainActivity.H(jSONObjectC, "sequence", Long.valueOf(j6));
                        MainActivity.H(jSONObjectC, "elapsedMs", Long.valueOf(j5));
                        MainActivity.H(jSONObjectC, "ageMs", Long.valueOf(Math.max(0L, SystemClock.elapsedRealtime() - j5)));
                        MainActivity.H(jSONObjectC, "viaVpn", Boolean.valueOf(z3));
                        MainActivity.H(jSONObjectC, "attempt", ((MainActivity) c0015h0.f58a).o.a(c0000a2));
                        ((MainActivity) c0015h0.f58a).s("onTelemetry", jSONObjectC);
                    }
                }
            }
        });
    }

    @Override // a.C
    public DatagramSocket k() {
        DatagramSocket datagramSocket = new DatagramSocket((SocketAddress) null);
        try {
            ((Network) this.f58a).bindSocket(datagramSocket);
            return datagramSocket;
        } catch (IOException | RuntimeException e) {
            datagramSocket.close();
            throw e;
        }
    }
}
