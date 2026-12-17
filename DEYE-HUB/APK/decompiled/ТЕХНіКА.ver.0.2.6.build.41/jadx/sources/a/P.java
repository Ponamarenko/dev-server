package a;

import android.webkit.ValueCallback;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class P implements ValueCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MainActivity f20a;

    @Override // android.webkit.ValueCallback
    public final void onReceiveValue(Object obj) {
        int i = MainActivity.T;
        MainActivity mainActivity = this.f20a;
        mainActivity.getClass();
        if ("true".equals((String) obj)) {
            return;
        }
        mainActivity.finish();
    }
}
