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

/* JADX INFO: renamed from: a.r0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0034r0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f79a;
    public final /* synthetic */ C0048y0 b;
    public final /* synthetic */ boolean c;

    public /* synthetic */ RunnableC0034r0(C0048y0 c0048y0, boolean z, int i) {
        this.f79a = i;
        this.b = c0048y0;
        this.c = z;
    }

    @Override // java.lang.Runnable
    public final void run() {
        final ArrayList arrayList;
        switch (this.f79a) {
            case 0:
                C0048y0 c0048y0 = this.b;
                boolean z = this.c;
                MainActivity mainActivity = c0048y0.f92a;
                if (!mainActivity.h || mainActivity.R()) {
                    return;
                }
                MainActivity mainActivity2 = c0048y0.f92a;
                if (mainActivity2.k == z) {
                    return;
                }
                mainActivity2.K.f(z ? 4 : 5);
                mainActivity2.l();
                mainActivity2.k(false);
                mainActivity2.k = z;
                mainActivity2.o.c();
                mainActivity2.e.k();
                P0 p0 = mainActivity2.g;
                p0.c = null;
                p0.d = new String[0];
                if (z) {
                    return;
                }
                mainActivity2.Q = null;
                mainActivity2.x = null;
                C0000a c0000a = (C0000a) mainActivity2.I.b;
                mainActivity2.O = c0000a;
                mainActivity2.P = c0000a;
                mainActivity2.j = mainActivity2.O != null;
                mainActivity2.i();
                return;
            case 1:
                C0048y0 c0048y1 = this.b;
                int i = MainActivity.T;
                View decorView = c0048y1.f92a.getWindow().getDecorView();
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
                C0048y0 c0048y2 = this.b;
                final boolean z3 = this.c;
                final MainActivity mainActivity3 = c0048y2.f92a;
                if (mainActivity3.i && mainActivity3.h && mainActivity3.N && !mainActivity3.isFinishing() && !mainActivity3.isDestroyed() && !mainActivity3.R() && mainActivity3.L == null) {
                    I i3 = mainActivity3.K;
                    synchronized (i3) {
                        arrayList = new ArrayList((ArrayDeque) i3.f13a);
                    }
                    final String strH = I.h(arrayList);
                    String str = z3 ? "До 100 останніх подій за цей сеанс. Видно місцевий час, тип з’єднання та причини помилок. Без IP, назв мереж, серійних номерів і показників. Одержувача обираєш ти." : "Up to 100 recent events from this session with local times, connection types and errors. No IPs, network names, serial numbers or readings. You choose the recipient.";
                    AlertDialog alertDialogCreate = new AlertDialog.Builder(mainActivity3).setTitle(z3 ? "Перегляд звіту" : "Report preview").setMessage(str + "\n\n" + strH).setNegativeButton(z3 ? "Скасувати" : "Cancel", (DialogInterface.OnClickListener) null).setPositiveButton(z3 ? "Поділитися…" : "Share…", new DialogInterface.OnClickListener() { // from class: a.X
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i4) {
                            MainActivity mainActivity4 = mainActivity3;
                            if (!mainActivity4.N || !mainActivity4.h || mainActivity4.isFinishing() || mainActivity4.isDestroyed()) {
                                return;
                            }
                            String strH2 = I.h(arrayList);
                            String str2 = strH;
                            if (strH2.equals(str2)) {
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
                    alertDialogCreate.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: a.Y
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
