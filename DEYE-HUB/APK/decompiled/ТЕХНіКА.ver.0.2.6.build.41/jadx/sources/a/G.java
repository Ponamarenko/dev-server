package a;

import android.net.Network;
import java.io.IOException;
import java.net.DatagramSocket;
import java.net.Socket;
import java.net.SocketAddress;
import java.util.ArrayDeque;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class G implements C {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f8a;

    public G() {
        this.f8a = new ArrayDeque();
    }

    public static String d(ArrayList arrayList) {
        if (arrayList.size() > 100) {
            throw new IllegalArgumentException();
        }
        StringBuilder sb = new StringBuilder("TEHNIKA Android 0.2.6");
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            Object obj = arrayList.get(i);
            i++;
            sb.append('\n');
            sb.append(((F) obj).name());
        }
        return sb.toString();
    }

    @Override // a.C
    public Socket a() {
        return ((Network) this.f8a).getSocketFactory().createSocket();
    }

    @Override // a.C
    public DatagramSocket b() {
        DatagramSocket datagramSocket = new DatagramSocket((SocketAddress) null);
        try {
            ((Network) this.f8a).bindSocket(datagramSocket);
            return datagramSocket;
        } catch (IOException | RuntimeException e) {
            datagramSocket.close();
            throw e;
        }
    }

    public synchronized void c(F f) {
        if (f != null) {
            try {
                if (((ArrayDeque) this.f8a).peekLast() != f) {
                    if (((ArrayDeque) this.f8a).size() == 100) {
                        ((ArrayDeque) this.f8a).removeFirst();
                    }
                    ((ArrayDeque) this.f8a).addLast(f);
                }
            } catch (Throwable th) {
                throw th;
            }
        }
    }

    public G(Network network) {
        this.f8a = network;
    }
}
