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

/* JADX INFO: renamed from: a.k0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0021k0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f57a;
    public final /* synthetic */ C0034r0 b;
    public final /* synthetic */ boolean c;

    public /* synthetic */ RunnableC0021k0(C0034r0 c0034r0, boolean z, int i) {
        this.f57a = i;
        this.b = c0034r0;
        this.c = z;
    }

    @Override // java.lang.Runnable
    public final void run() {
        final ArrayList arrayList;
        switch (this.f57a) {
            case 0:
                C0034r0 c0034r0 = this.b;
                boolean z = this.c;
                MainActivity mainActivity = c0034r0.f70a;
                if (!mainActivity.h || mainActivity.L()) {
                    return;
                }
                MainActivity mainActivity2 = c0034r0.f70a;
                if (mainActivity2.k == z) {
                    return;
                }
                mainActivity2.I.i(z ? D.d : D.e);
                mainActivity2.i();
                mainActivity2.h(false);
                mainActivity2.k = z;
                mainActivity2.o.c();
                mainActivity2.e.j();
                I0 i0 = mainActivity2.g;
                i0.b = null;
                i0.c = new String[0];
                if (z) {
                    return;
                }
                mainActivity2.O = null;
                mainActivity2.x = null;
                C0000a c0000a = mainActivity2.G.f6a;
                mainActivity2.M = c0000a;
                mainActivity2.N = c0000a;
                mainActivity2.j = mainActivity2.M != null;
                mainActivity2.f();
                return;
            case 1:
                C0034r0 c0034r1 = this.b;
                int i = MainActivity.Q;
                View decorView = c0034r1.f70a.getWindow().getDecorView();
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
                C0034r0 c0034r2 = this.b;
                final boolean z3 = this.c;
                final MainActivity mainActivity3 = c0034r2.f70a;
                if (mainActivity3.i && mainActivity3.h && mainActivity3.L && !mainActivity3.isFinishing() && !mainActivity3.isDestroyed() && !mainActivity3.L() && mainActivity3.J == null) {
                    C0005c0 c0005c0 = mainActivity3.I;
                    synchronized (c0005c0) {
                        arrayList = new ArrayList((ArrayDeque) c0005c0.f41a);
                    }
                    final String strJ = C0005c0.j(arrayList);
                    String str = z3 ? "Лише коди подій без адрес, серійних номерів і показників. Одержувача обираєш ти." : "Event codes only. No addresses, serial numbers or readings. You choose the recipient.";
                    AlertDialog alertDialogCreate = new AlertDialog.Builder(mainActivity3).setTitle(z3 ? "Перегляд звіту" : "Report preview").setMessage(str + "\n\n" + strJ).setNegativeButton(z3 ? "Скасувати" : "Cancel", (DialogInterface.OnClickListener) null).setPositiveButton(z3 ? "Поділитися…" : "Share…", new DialogInterface.OnClickListener() { // from class: a.T
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i3) {
                            MainActivity mainActivity4 = mainActivity3;
                            if (!mainActivity4.L || !mainActivity4.h || mainActivity4.isFinishing() || mainActivity4.isDestroyed()) {
                                return;
                            }
                            String strJ2 = C0005c0.j(arrayList);
                            String str2 = strJ;
                            if (strJ2.equals(str2)) {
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
                    mainActivity3.J = alertDialogCreate;
                    alertDialogCreate.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: a.U
                        @Override // android.content.DialogInterface.OnDismissListener
                        public final void onDismiss(DialogInterface dialogInterface) {
                            MainActivity mainActivity4 = mainActivity3;
                            if (mainActivity4.J == dialogInterface) {
                                mainActivity4.J = null;
                            }
                        }
                    });
                    mainActivity3.J.show();
                    return;
                }
                return;
        }
    }
}
