package a;

import android.net.ConnectivityManager;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.f0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0011f0 extends ConnectivityManager.NetworkCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f52a;
    public final /* synthetic */ MainActivity b;

    public /* synthetic */ C0011f0(MainActivity mainActivity, int i) {
        this.f52a = i;
        this.b = mainActivity;
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onAvailable(Network network) throws Throwable {
        switch (this.f52a) {
            case 0:
                this.b.C.add(network);
                this.b.l();
                MainActivity mainActivity = this.b;
                if (mainActivity.h && mainActivity.i && mainActivity.j && !mainActivity.k && !mainActivity.l && mainActivity.f == null && mainActivity.O != null) {
                    MainActivity mainActivity2 = this.b;
                    mainActivity2.e.f(mainActivity2.O);
                    break;
                }
                break;
            default:
                MainActivity.e(this.b);
                break;
        }
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onCapabilitiesChanged(Network network, NetworkCapabilities networkCapabilities) {
        switch (this.f52a) {
            case 0:
                MainActivity.d(this.b, network);
                break;
            default:
                MainActivity.e(this.b);
                break;
        }
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onLinkPropertiesChanged(Network network, LinkProperties linkProperties) {
        switch (this.f52a) {
            case 0:
                MainActivity.d(this.b, network);
                break;
            default:
                MainActivity.e(this.b);
                break;
        }
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onLost(Network network) {
        switch (this.f52a) {
            case 0:
                MainActivity mainActivity = this.b;
                int i = MainActivity.T;
                mainActivity.i();
                this.b.C.remove(network);
                if (this.b.w != null && network.equals(this.b.w.f53a)) {
                    this.b.z();
                    break;
                }
                break;
            default:
                MainActivity.e(this.b);
                break;
        }
    }
}
