package a;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.DhcpInfo;
import android.net.LinkAddress;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.RouteInfo;
import android.net.wifi.WifiManager;
import java.io.IOException;
import java.net.DatagramSocket;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.InterfaceAddress;
import java.net.NetworkInterface;
import java.net.Socket;
import java.net.SocketAddress;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashSet;

/* JADX INFO: loaded from: classes.dex */
public final class W0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Network f33a;
    public final Network b;
    public final C c;
    public final ArrayList d = new ArrayList();
    public final String e;
    public final boolean f;
    public volatile boolean g;

    public W0(Network network, Network network2, C c, LinkProperties linkProperties, boolean z) {
        this.f = z;
        this.f33a = network;
        this.b = network2;
        this.c = c;
        this.e = String.valueOf(network) + "/" + String.valueOf(network2) + "/" + z;
        if (linkProperties != null) {
            Iterator<InetAddress> it = linkProperties.getDnsServers().iterator();
            while (it.hasNext()) {
                a(it.next());
            }
            for (RouteInfo routeInfo : linkProperties.getRoutes()) {
                if (routeInfo.isDefaultRoute()) {
                    a(routeInfo.getGateway());
                }
            }
        }
    }

    public static C b(Context context, LinkProperties linkProperties) {
        DhcpInfo dhcpInfo;
        int i;
        InetAddress inetAddressF;
        NetworkInterface byInetAddress;
        WifiManager wifiManager = (WifiManager) context.getApplicationContext().getSystemService("wifi");
        if (wifiManager == null) {
            return null;
        }
        try {
            if (wifiManager.isWifiEnabled() && (dhcpInfo = wifiManager.getDhcpInfo()) != null && (i = dhcpInfo.ipAddress) != 0 && dhcpInfo.gateway != 0 && (byInetAddress = NetworkInterface.getByInetAddress((inetAddressF = C.f(i)))) != null && byInetAddress.isUp() && !byInetAddress.isLoopback() && !byInetAddress.isPointToPoint()) {
                String name = byInetAddress.getName();
                if (linkProperties == null || linkProperties.getInterfaceName() == null) {
                    if (!name.startsWith("wlan") && !name.startsWith("wifi") && !name.startsWith("swlan")) {
                        return null;
                    }
                } else if (!name.equals(linkProperties.getInterfaceName())) {
                    return null;
                }
                for (InterfaceAddress interfaceAddress : byInetAddress.getInterfaceAddresses()) {
                    if (inetAddressF.equals(interfaceAddress.getAddress())) {
                        return C.d(dhcpInfo.ipAddress, dhcpInfo.netmask, dhcpInfo.gateway, interfaceAddress.getNetworkPrefixLength());
                    }
                }
                return null;
            }
            return null;
        } catch (IOException | RuntimeException unused) {
            return null;
        }
    }

    public static W0 c(Context context) throws IOException {
        C cB;
        ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
        Network activeNetwork = connectivityManager.getActiveNetwork();
        NetworkCapabilities networkCapabilities = activeNetwork == null ? null : connectivityManager.getNetworkCapabilities(activeNetwork);
        boolean z = networkCapabilities != null && networkCapabilities.hasTransport(4);
        LinkedHashSet<Network> linkedHashSet = new LinkedHashSet();
        if (activeNetwork != null && !z) {
            linkedHashSet.add(activeNetwork);
        }
        Collections.addAll(linkedHashSet, connectivityManager.getAllNetworks());
        boolean z2 = networkCapabilities != null && networkCapabilities.hasTransport(1);
        boolean z3 = z && !z2;
        for (Network network : linkedHashSet) {
            NetworkCapabilities networkCapabilities2 = connectivityManager.getNetworkCapabilities(network);
            if (networkCapabilities2 != null && networkCapabilities2.hasTransport(1) && !networkCapabilities2.hasTransport(4)) {
                LinkProperties linkProperties = connectivityManager.getLinkProperties(network);
                if (linkProperties != null) {
                    for (LinkAddress linkAddress : linkProperties.getLinkAddresses()) {
                        try {
                            return new W0(network, z ? activeNetwork : null, C.c(linkAddress.getAddress(), linkAddress.getPrefixLength()), linkProperties, z3);
                        } catch (IllegalArgumentException unused) {
                        }
                    }
                }
                C cB2 = b(context, linkProperties);
                if (cB2 != null) {
                    return new W0(network, z ? activeNetwork : null, cB2, linkProperties, z3);
                }
                z2 = true;
            }
        }
        if (!z || (cB = b(context, null)) == null) {
            throw new IOException(z2 ? "Wi-Fi підключено. Не вдалося визначити локальну підмережу. Введи IP вручну" : "Wi-Fi не підключено. Підключи телефон до мережі логера");
        }
        return new W0(null, activeNetwork, cB, null, z3);
    }

    public final void a(InetAddress inetAddress) {
        if ((inetAddress instanceof Inet4Address) && this.c.a(inetAddress.getHostAddress())) {
            ArrayList arrayList = this.d;
            if (arrayList.size() >= 3 || arrayList.contains(inetAddress)) {
                return;
            }
            arrayList.add(inetAddress);
        }
    }

    public final boolean d(W0 w0) {
        if (!this.e.equals(w0.e)) {
            return false;
        }
        C c = this.c;
        C c2 = w0.c;
        return c.f3a.equals(c2.f3a) && c.d == c2.d;
    }

    public final Socket e() throws IOException {
        g();
        return this.b == null ? this.f33a.getSocketFactory().createSocket() : new Socket();
    }

    public final DatagramSocket f() throws IOException {
        g();
        DatagramSocket datagramSocket = new DatagramSocket((SocketAddress) null);
        try {
            if (this.b != null) {
                return datagramSocket;
            }
            this.f33a.bindSocket(datagramSocket);
            return datagramSocket;
        } catch (IOException | RuntimeException e) {
            datagramSocket.close();
            throw e;
        }
    }

    public final void g() throws IOException {
        if (!this.f || this.g) {
            return;
        }
        Throwable th = null;
        try {
            DatagramSocket datagramSocket = new DatagramSocket();
            try {
                C c = this.c;
                long j = c.f;
                long j2 = 1 + j;
                if (j2 == c.h) {
                    j2 = 2 + j;
                }
                datagramSocket.connect(new InetSocketAddress(C.b(j2), 8899));
                String hostAddress = datagramSocket.getLocalAddress().getHostAddress();
                String str = this.c.f3a;
                if (str == null || !str.equals(hostAddress)) {
                    throw new IOException("VPN не підтвердив маршрут до локальної Wi-Fi мережі. Перевір доступ до локальної мережі у VPN");
                }
                this.g = true;
            } finally {
                datagramSocket.close();
            }
        } catch (Throwable th2) {
            if (0 == 0) {
                throw th2;
            }
            if (null == th2) {
                throw null;
            }
            try {
                th.addSuppressed(th2);
            } catch (IOException | SecurityException unused) {
            }
        }
    }
}
