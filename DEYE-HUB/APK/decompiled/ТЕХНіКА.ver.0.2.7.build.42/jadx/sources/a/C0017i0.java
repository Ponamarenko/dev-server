package a;

import android.net.ConnectivityManager;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.i0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0017i0 extends ConnectivityManager.NetworkCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MainActivity f61a;

    public C0017i0(MainActivity mainActivity) {
        this.f61a = mainActivity;
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onAvailable(Network network) throws Throwable {
        this.f61a.C.add(network);
        this.f61a.K.f(13);
        this.f61a.m();
        MainActivity mainActivity = this.f61a;
        if (mainActivity.h && mainActivity.i && mainActivity.j && !mainActivity.k && !mainActivity.l && mainActivity.f == null && mainActivity.O != null) {
            MainActivity mainActivity2 = this.f61a;
            mainActivity2.e.g(mainActivity2.O);
        }
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onCapabilitiesChanged(Network network, NetworkCapabilities networkCapabilities) {
        MainActivity.e(this.f61a, network);
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onLinkPropertiesChanged(Network network, LinkProperties linkProperties) {
        MainActivity.e(this.f61a, network);
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onLost(Network network) {
        MainActivity mainActivity = this.f61a;
        int i = MainActivity.T;
        mainActivity.j();
        this.f61a.C.remove(network);
        this.f61a.K.f(14);
        if (this.f61a.w == null || !network.equals(this.f61a.w.f62a)) {
            return;
        }
        this.f61a.A();
    }
}
