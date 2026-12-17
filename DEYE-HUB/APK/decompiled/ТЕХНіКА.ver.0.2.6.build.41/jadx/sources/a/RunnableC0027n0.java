package a;

import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Build;
import android.view.View;
import android.view.WindowInsetsController;
import android.widget.Toast;
import java.util.ArrayDeque;
import java.util.ArrayList;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.n0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0027n0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f68a;
    public final /* synthetic */ C0040u0 b;
    public final /* synthetic */ boolean c;

    public /* synthetic */ RunnableC0027n0(C0040u0 c0040u0, boolean z, int i) {
        this.f68a = i;
        this.b = c0040u0;
        this.c = z;
    }

    @Override // java.lang.Runnable
    public final void run() {
        final ArrayList arrayList;
        switch (this.f68a) {
            case 0:
                C0040u0 c0040u0 = this.b;
                boolean z = this.c;
                MainActivity mainActivity = c0040u0.f81a;
                if (!mainActivity.h || mainActivity.Q()) {
                    return;
                }
                MainActivity mainActivity2 = c0040u0.f81a;
                if (mainActivity2.k == z) {
                    return;
                }
                mainActivity2.K.c(z ? F.d : F.e);
                mainActivity2.k();
                mainActivity2.j(false);
                mainActivity2.k = z;
                mainActivity2.o.c();
                mainActivity2.e.j();
                M0 m0 = mainActivity2.g;
                m0.c = null;
                m0.d = new String[0];
                if (z) {
                    return;
                }
                mainActivity2.Q = null;
                mainActivity2.x = null;
                C0000a c0000a = mainActivity2.I.f11a;
                mainActivity2.O = c0000a;
                mainActivity2.P = c0000a;
                mainActivity2.j = mainActivity2.O != null;
                mainActivity2.h();
                return;
            case 1:
                C0040u0 c0040u1 = this.b;
                int i = MainActivity.T;
                View decorView = c0040u1.f81a.getWindow().getDecorView();
                int i2 = Build.VERSION.SDK_INT;
                boolean z2 = this.c;
                if (i2 < 30) {
                    decorView.setSystemUiVisibility((z2 ? 8208 : 0) | (decorView.getSystemUiVisibility() & (-8209)));
                    return;
                }
                WindowInsetsController windowInsetsController = decorView.getWindowInsetsController();
                if (windowInsetsController != null) {
                    windowInsetsController.setSystemBarsAppearance(z2 ? 24 : 0, 24);
                    return;
                }
                return;
            default:
                C0040u0 c0040u2 = this.b;
                final boolean z3 = this.c;
                final MainActivity mainActivity3 = c0040u2.f81a;
                if (mainActivity3.i && mainActivity3.h && mainActivity3.N && !mainActivity3.isFinishing() && !mainActivity3.isDestroyed() && !mainActivity3.Q() && mainActivity3.L == null) {
                    G g = mainActivity3.K;
                    synchronized (g) {
                        arrayList = new ArrayList((ArrayDeque) g.f8a);
                    }
                    final String strD = G.d(arrayList);
                    String str = z3 ? "Лише коди подій без адрес, серійних номерів і показників. Одержувача обираєш ти." : "Event codes only. No addresses, serial numbers or readings. You choose the recipient.";
                    AlertDialog alertDialogCreate = new AlertDialog.Builder(mainActivity3).setTitle(z3 ? "Перегляд звіту" : "Report preview").setMessage(str + "\n\n" + strD).setNegativeButton(z3 ? "Скасувати" : "Cancel", (DialogInterface.OnClickListener) null).setPositiveButton(z3 ? "Поділитися…" : "Share…", new DialogInterface.OnClickListener() { // from class: a.V
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i3) {
                            MainActivity mainActivity4 = mainActivity3;
                            if (!mainActivity4.N || !mainActivity4.h || mainActivity4.isFinishing() || mainActivity4.isDestroyed()) {
                                return;
                            }
                            String strD2 = G.d(arrayList);
                            String str2 = strD;
                            if (strD2.equals(str2)) {
                                Intent intentPutExtra = new Intent("android.intent.action.SEND").setType("text/plain").putExtra("android.intent.extra.TEXT", str2);
                                boolean z4 = z3;
                                try {
                                    mainActivity4.startActivity(Intent.createChooser(intentPutExtra, z4 ? "Поділитися звітом" : "Share report"));
                                } catch (ActivityNotFoundException unused) {
                                    Toast.makeText(mainActivity4, z4 ? "Немає доступних застосунків" : "No sharing apps available", 0).show();
                                }
                            }
                        }
                    }).create();
                    mainActivity3.L = alertDialogCreate;
                    alertDialogCreate.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: a.W
                        @Override // android.content.DialogInterface.OnDismissListener
                        public final void onDismiss(DialogInterface dialogInterface) {
                            MainActivity mainActivity4 = mainActivity3;
                            if (mainActivity4.L == dialogInterface) {
                                mainActivity4.L = null;
                            }
                        }
                    });
                    mainActivity3.L.show();
                    return;
                }
                return;
        }
    }
}
