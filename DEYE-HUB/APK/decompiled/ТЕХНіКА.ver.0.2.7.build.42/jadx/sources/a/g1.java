package a;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.IpPrefix;
import android.net.LinkAddress;
import android.net.LinkProperties;
import android.net.Network;
import android.net.RouteInfo;
import android.os.Build;
import java.io.IOException;
import java.net.Inet4Address;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Objects;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class g1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Network f56a;
    public final LinkProperties b;
    public final i1 c;
    public final P0 d;
    public final D e;
    public final D f;
    public final int g;
    public boolean h;
    public boolean i;
    public int j;

    public g1(MainActivity mainActivity, Network network, ArrayList arrayList, String str, int i) {
        i1 i1VarC;
        this.g = i;
        this.f56a = network;
        this.b = ((ConnectivityManager) mainActivity.getSystemService("connectivity")).getLinkProperties(network);
        D d = null;
        try {
            i1VarC = i1.c(mainActivity);
        } catch (IOException unused) {
            i1VarC = null;
        }
        this.c = (i1VarC == null || i1VarC.f62a == null || !this.f56a.equals(i1VarC.b)) ? null : i1VarC;
        ArrayList arrayList2 = new ArrayList();
        HashSet hashSet = new HashSet();
        LinkProperties linkProperties = this.b;
        if (linkProperties != null) {
            Iterator<LinkAddress> it = linkProperties.getLinkAddresses().iterator();
            while (it.hasNext()) {
                hashSet.add(it.next().getAddress().getHostAddress());
            }
            for (RouteInfo routeInfo : this.b.getRoutes()) {
                IpPrefix destination = routeInfo.getDestination();
                if (destination.getAddress() instanceof Inet4Address) {
                    arrayList2.add(new e1(destination.getAddress().getHostAddress(), destination.getPrefixLength(), Build.VERSION.SDK_INT < 33 || routeInfo.getType() == 1));
                }
            }
        }
        i1 i1Var = this.c;
        P0 p0 = new P0(arrayList2, hashSet, arrayList, str, i1Var == null ? null : i1Var.c);
        this.d = p0;
        i1 i1Var2 = this.c;
        D d2 = i1Var2 == null ? null : new D(i1Var2.c, i, i1Var2.d, d("wifi"));
        this.e = d2;
        LinkedHashSet linkedHashSet = (LinkedHashSet) p0.c;
        if (!linkedHashSet.isEmpty()) {
            C0015h0 c0015h0D = d("vpn");
            d = new D(new ArrayList(linkedHashSet), null, i, 0, 0, 0, 0, new K(Collections.EMPTY_LIST, c0015h0D), c0015h0D);
            d.w = p0;
        }
        this.f = d;
        int i2 = (d2 == null ? 0 : 1) + (d == null ? 0 : 1);
        this.j = i2;
        this.h = i2 == 0;
    }

    public final boolean a(Context context) {
        Network network = this.f56a;
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            if (network.equals(connectivityManager.getActiveNetwork()) && Objects.equals(this.b, connectivityManager.getLinkProperties(network))) {
                i1 i1Var = this.c;
                if (i1Var != null) {
                    return i1Var.d(i1.c(context));
                }
                return true;
            }
        } catch (IOException | RuntimeException unused) {
        }
        return false;
    }

    public final ArrayList b() {
        D d = this.e;
        List<A> listJ = d == null ? Collections.EMPTY_LIST : d.j();
        D d2 = this.f;
        List<A> listJ2 = d2 == null ? Collections.EMPTY_LIST : d2.j();
        ArrayList arrayList = new ArrayList();
        HashSet hashSet = new HashSet();
        for (A a2 : listJ) {
            if (!a2.a() || hashSet.add(a2.b)) {
                arrayList.add(new f1("wifi", a2));
            }
        }
        for (A a3 : listJ2) {
            if (a3.a() && hashSet.add(a3.b)) {
                arrayList.add(new f1("vpn", a3));
            }
        }
        return arrayList;
    }

    public final h1 c(String str, C0000a c0000a) {
        D d;
        if ("wifi".equals(str)) {
            d = this.e;
        } else {
            d = "vpn".equals(str) ? this.f : null;
        }
        if (d != null) {
            ArrayList arrayList = new ArrayList();
            ArrayList arrayListJ = d.j();
            int size = arrayListJ.size();
            int i = 0;
            int i2 = 0;
            while (i2 < size) {
                Object obj = arrayListJ.get(i2);
                i2++;
                arrayList.add(new f1(str, (A) obj));
            }
            boolean z = this.h;
            if (!c0000a.c && c0000a.e == this.g) {
                int size2 = arrayList.size();
                while (i < size2) {
                    Object obj2 = arrayList.get(i);
                    i++;
                    f1 f1Var = (f1) obj2;
                    A a2 = f1Var.b;
                    if (f1Var.f53a.equals(str)) {
                        String str2 = a2.f0a;
                        String str3 = c0000a.f38a;
                        if (str2.equals(str3)) {
                            boolean zA = a2.a();
                            String str4 = a2.b;
                            if (zA) {
                                if (str4.equals(c0000a.d())) {
                                    return new h1(this, str, str3);
                                }
                            } else if (z && str.equals("wifi") && (str4.isEmpty() || str4.equals(c0000a.d()))) {
                                return new h1(this, str, str3);
                            }
                        } else {
                            continue;
                        }
                    }
                }
            }
        }
        return null;
    }

    public final C0015h0 d(String str) {
        return new C0015h0("vpn".equals(str) ? this.f56a : this.c.f62a);
    }
}
