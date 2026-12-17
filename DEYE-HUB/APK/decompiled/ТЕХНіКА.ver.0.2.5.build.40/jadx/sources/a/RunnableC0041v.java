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
    public final /* synthetic */ int f76a;
    public final /* synthetic */ Object b;
    public final /* synthetic */ Object c;
    public final /* synthetic */ Object d;

    public /* synthetic */ RunnableC0041v(Object obj, Object obj2, Object obj3, int i) {
        this.f76a = i;
        this.b = obj;
        this.c = obj2;
        this.d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() throws Throwable {
        Object obj = this.d;
        Object obj2 = this.c;
        Object obj3 = this.b;
        switch (this.f76a) {
            case 0:
                C0013g0 c0013g0 = (C0013g0) obj;
                while (true) {
                    B b = (B) obj3;
                    if (b.k()) {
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
                                if (b.c.contains(hostAddress)) {
                                    b.t.incrementAndGet();
                                }
                                if (b.a(new String(datagramPacket.getData(), datagramPacket.getOffset(), datagramPacket.getLength(), StandardCharsets.UTF_8), hostAddress)) {
                                    b.n.get();
                                    b.b.size();
                                    c0013g0.b();
                                }
                            } catch (SocketTimeoutException unused) {
                            } catch (IOException unused2) {
                                return;
                            }
                        }
                    }
                }
                break;
            default:
                C0034r0 c0034r0 = (C0034r0) obj3;
                c0034r0.getClass();
                int i = MainActivity.Q;
                c0034r0.f70a.l((String) obj2, (String) obj, false);
                break;
        }
    }
}
