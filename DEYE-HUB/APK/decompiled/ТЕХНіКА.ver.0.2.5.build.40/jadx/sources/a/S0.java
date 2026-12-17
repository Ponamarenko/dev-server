package a;

import java.io.IOException;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.SocketTimeoutException;
import java.nio.charset.StandardCharsets;
import java.util.HashSet;

/* JADX INFO: loaded from: classes.dex */
public final class S0 implements AutoCloseable {
    public static final String[] e = {"WIFIKIT-214028-READ", "HF-A11ASSISTHREAD"};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final X f25a;
    public final long b = ((long) 2000) * 1000000;
    public volatile DatagramSocket c;
    public volatile boolean d;

    public S0(X x) {
        this.f25a = x;
    }

    /* JADX WARN: Code duplicated, block: B:49:0x00cd A[DONT_GENERATE] */
    public final String a(C0000a c0000a, C c) throws IOException {
        DatagramSocket datagramSocket;
        if (c0000a != null && !c0000a.c && c.a(c0000a.f37a) && !this.d) {
            DatagramSocket datagramSocketF = this.f25a.f34a.f();
            this.c = datagramSocketF;
            try {
                if (!this.d) {
                    int i = 1;
                    datagramSocketF.setBroadcast(true);
                    datagramSocketF.setSoTimeout(200);
                    int i2 = 0;
                    if (!datagramSocketF.isBound()) {
                        datagramSocketF.bind(new InetSocketAddress(0));
                    }
                    String[] strArr = {c.c, c0000a.f37a};
                    for (int i3 = 0; i3 < 2; i3++) {
                        String str = strArr[i3];
                        String[] strArr2 = e;
                        int i4 = i2;
                        while (i4 < 2) {
                            String str2 = strArr2[i4];
                            if (!this.d) {
                                byte[] bytes = str2.getBytes(StandardCharsets.US_ASCII);
                                datagramSocketF.send(new DatagramPacket(bytes, bytes.length, InetAddress.getByName(str), 48899));
                                i4++;
                                i = 1;
                                i2 = 0;
                            } else if (datagramSocket == datagramSocketF) {
                                return null;
                            }
                        }
                    }
                    long jNanoTime = System.nanoTime() + this.b;
                    HashSet hashSet = new HashSet();
                    while (!this.d && System.nanoTime() < jNanoTime) {
                        DatagramPacket datagramPacket = new DatagramPacket(new byte[1024], 1024);
                        try {
                            datagramSocketF.receive(datagramPacket);
                            String hostAddress = datagramPacket.getAddress().getHostAddress();
                            if (datagramPacket.getPort() == 48899 && c.a(hostAddress)) {
                                String[] strArrS = AbstractC0028o.s(new String(datagramPacket.getData(), datagramPacket.getOffset(), datagramPacket.getLength(), StandardCharsets.US_ASCII), hostAddress);
                                if (strArrS != null && strArrS[i].equals(c0000a.d())) {
                                    hashSet.add(hostAddress);
                                }
                                if (hashSet.size() > i) {
                                }
                            }
                        } catch (SocketTimeoutException unused) {
                        }
                    }
                    if (!this.d && hashSet.size() == i) {
                        String str3 = (String) hashSet.iterator().next();
                        if (str3.equals(c0000a.f37a)) {
                            str3 = null;
                        }
                        return str3;
                    }
                } else if (datagramSocket == datagramSocketF) {
                    return null;
                }
            } finally {
                datagramSocketF.close();
                if (this.c == datagramSocketF) {
                    this.c = null;
                }
            }
        }
        return null;
    }

    @Override // java.lang.AutoCloseable
    public final void close() {
        this.d = true;
        DatagramSocket datagramSocket = this.c;
        if (datagramSocket != null) {
            datagramSocket.close();
        }
    }
}
