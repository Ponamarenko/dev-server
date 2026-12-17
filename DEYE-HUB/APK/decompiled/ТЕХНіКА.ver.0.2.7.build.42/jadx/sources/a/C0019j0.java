package a;

import android.net.ConnectivityManager;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.j0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0019j0 extends ConnectivityManager.NetworkCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f64a;
    public final /* synthetic */ MainActivity b;

    public C0019j0(MainActivity mainActivity) {
        this.b = mainActivity;
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onAvailable(Network network) {
        MainActivity mainActivity = this.b;
        mainActivity.K.f(18);
        MainActivity.f(mainActivity);
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onCapabilitiesChanged(Network network, NetworkCapabilities networkCapabilities) {
        int i;
        if (networkCapabilities.hasTransport(4)) {
            i = 23;
        } else if (networkCapabilities.hasTransport(1)) {
            i = 21;
        } else {
            i = networkCapabilities.hasTransport(0) ? 22 : 24;
        }
        int i2 = this.f64a;
        MainActivity mainActivity = this.b;
        if (i != i2) {
            this.f64a = i;
            mainActivity.K.f(i);
        }
        MainActivity.f(mainActivity);
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onLinkPropertiesChanged(Network network, LinkProperties linkProperties) {
        MainActivity.f(this.b);
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onLost(Network network) {
        this.f64a = 0;
        MainActivity mainActivity = this.b;
        mainActivity.K.f(19);
        MainActivity.f(mainActivity);
    }
}
