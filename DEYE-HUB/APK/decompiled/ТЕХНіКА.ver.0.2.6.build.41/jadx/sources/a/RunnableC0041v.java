package a;

import java.io.IOException;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.SocketTimeoutException;
import java.nio.charset.StandardCharsets;
import ua.tehnika.monitor.MainActivity;

/* JADX INFO: renamed from: a.v, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0041v implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f82a;
    public final /* synthetic */ Object b;
    public final /* synthetic */ Object c;
    public final /* synthetic */ Object d;

    public /* synthetic */ RunnableC0041v(Object obj, Object obj2, Object obj3, int i) {
        this.f82a = i;
        this.b = obj;
        this.c = obj2;
        this.d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        boolean z = false;
        Object obj = this.d;
        Object obj2 = this.c;
        Object obj3 = this.b;
        switch (this.f82a) {
            case 0:
                B b = (B) obj;
                while (true) {
                    D d = (D) obj3;
                    if (d.m()) {
                        break;
                    } else {
                        DatagramSocket datagramSocket = (DatagramSocket) obj2;
                        if (datagramSocket.isClosed()) {
                            break;
                        } else {
                            try {
                                DatagramPacket datagramPacket = new DatagramPacket(new byte[1024], 1024);
                                datagramSocket.receive(datagramPacket);
                                String hostAddress = datagramPacket.getAddress().getHostAddress();
                                if (d.c.contains(hostAddress)) {
                                    d.t.incrementAndGet();
                                }
                                if (d.a(new String(datagramPacket.getData(), datagramPacket.getOffset(), datagramPacket.getLength(), StandardCharsets.UTF_8), hostAddress)) {
                                    b.b(d.n.get(), d.b.size());
                                }
                            } catch (SocketTimeoutException unused) {
                            } catch (IOException unused2) {
                                return;
                            }
                        }
                    }
                }
                break;
            case 1:
                D d2 = (D) obj3;
                d1 d1Var = (d1) obj;
                int i = MainActivity.T;
                MainActivity mainActivity = (MainActivity) obj2;
                mainActivity.getClass();
                try {
                    d2.k(new C0019j0(mainActivity, d1Var));
                } catch (IOException | RuntimeException unused3) {
                    z = true;
                }
                mainActivity.f92a.post(new r(mainActivity, d1Var, d2, z));
                break;
            default:
                C0040u0 c0040u0 = (C0040u0) obj3;
                c0040u0.getClass();
                int i2 = MainActivity.T;
                c0040u0.f81a.o((String) obj2, (String) obj, false);
                break;
        }
    }

    public /* synthetic */ RunnableC0041v(MainActivity mainActivity, D d, d1 d1Var) {
        this.f82a = 1;
        this.c = mainActivity;
        this.b = d;
        this.d = d1Var;
    }
}
