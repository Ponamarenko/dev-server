package a;

import android.net.ConnectivityManager;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.Handler;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.d0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0007d0 extends ConnectivityManager.NetworkCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f43a;
    public final /* synthetic */ MainActivity b;

    public /* synthetic */ C0007d0(MainActivity mainActivity, int i) {
        this.f43a = i;
        this.b = mainActivity;
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onAvailable(Network network) throws Throwable {
        switch (this.f43a) {
            case 0:
                this.b.A.add(network);
                MainActivity mainActivity = this.b;
                if (mainActivity.h && mainActivity.i && mainActivity.j && !mainActivity.k && !mainActivity.l && mainActivity.f == null && mainActivity.M != null) {
                    MainActivity mainActivity2 = this.b;
                    mainActivity2.e.f(mainActivity2.M);
                    break;
                }
                break;
            default:
                MainActivity mainActivity3 = this.b;
                Handler handler = mainActivity3.f85a;
                RunnableC0017i0 runnableC0017i0 = mainActivity3.C;
                handler.removeCallbacks(runnableC0017i0);
                handler.postDelayed(runnableC0017i0, 200L);
                break;
        }
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onCapabilitiesChanged(Network network, NetworkCapabilities networkCapabilities) {
        switch (this.f43a) {
            case 0:
                MainActivity.c(this.b, network);
                break;
            default:
                MainActivity mainActivity = this.b;
                Handler handler = mainActivity.f85a;
                RunnableC0017i0 runnableC0017i0 = mainActivity.C;
                handler.removeCallbacks(runnableC0017i0);
                handler.postDelayed(runnableC0017i0, 200L);
                break;
        }
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public void onLinkPropertiesChanged(Network network, LinkProperties linkProperties) {
        switch (this.f43a) {
            case 0:
                MainActivity.c(this.b, network);
                break;
            default:
                super.onLinkPropertiesChanged(network, linkProperties);
                break;
        }
    }

    @Override // android.net.ConnectivityManager.NetworkCallback
    public final void onLost(Network network) {
        switch (this.f43a) {
            case 0:
                MainActivity mainActivity = this.b;
                int i = MainActivity.Q;
                mainActivity.g();
                this.b.A.remove(network);
                if (this.b.w != null && network.equals(this.b.w.f33a)) {
                    this.b.v();
                    break;
                }
                break;
            default:
                MainActivity mainActivity2 = this.b;
                Handler handler = mainActivity2.f85a;
                RunnableC0017i0 runnableC0017i0 = mainActivity2.C;
                handler.removeCallbacks(runnableC0017i0);
                handler.postDelayed(runnableC0017i0, 200L);
                break;
        }
    }
}
