package a;

import java.io.IOException;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetSocketAddress;
import java.net.SocketAddress;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Set;
import java.util.concurrent.ThreadLocalRandom;
import java.util.concurrent.TimeUnit;

/* JADX INFO: renamed from: a.x, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class RunnableC0045x implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f80a = 1;
    public final /* synthetic */ B b;
    public final /* synthetic */ A c;
    public final /* synthetic */ C0013g0 d;

    public /* synthetic */ RunnableC0045x(B b, A a2, C0013g0 c0013g0) {
        this.b = b;
        this.c = a2;
        this.d = c0013g0;
    }

    /* JADX WARN: Code duplicated, block: B:102:0x018f A[Catch: all -> 0x0060, TRY_LEAVE, TryCatch #1 {all -> 0x0060, blocks: (B:16:0x0047, B:18:0x0059, B:29:0x0076, B:32:0x008c, B:36:0x0095, B:37:0x0098, B:39:0x00b6, B:43:0x00c4, B:48:0x00db, B:52:0x010c, B:56:0x0112, B:58:0x0118, B:100:0x0187, B:102:0x018f, B:28:0x0071), top: B:140:0x0047 }] */
    /* JADX WARN: Code duplicated, block: B:112:0x01dc  */
    /* JADX WARN: Code duplicated, block: B:114:0x01e5  */
    /* JADX WARN: Code duplicated, block: B:116:0x01f1  */
    /* JADX WARN: Code duplicated, block: B:118:0x01f5  */
    /* JADX WARN: Code duplicated, block: B:121:0x020a  */
    /* JADX WARN: Code duplicated, block: B:160:0x0146 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:166:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:167:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:169:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Instruction removed from duplicated block: B:102:0x018f, please report this as an issue */
    /* JADX WARN: Unreachable blocks removed: 1, instructions: 1 */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 3 */
    @Override // java.lang.Runnable
    public final void run() {
        C0013g0 c0013g0;
        B b;
        String strA;
        String str;
        String str2;
        A a2;
        String str3;
        ArrayList arrayList;
        int i;
        switch (this.f80a) {
            case 0:
                B b2 = this.b;
                C0013g0 c0013g1 = this.d;
                A a3 = this.c;
                b2.getClass();
                String str4 = a3.f0a;
                C0014h c0014h = b2.f2a;
                int i2 = b2.e;
                int i3 = b2.i;
                long j = b2.q;
                Set set = b2.l;
                C0047z c0047z = new C0047z(b2);
                String strL = "";
                if (!b2.k()) {
                    try {
                        strL = AbstractC0028o.l(c0014h.b(), str4, i2, i3, j, set, c0047z);
                        break;
                    } catch (IOException | SecurityException unused) {
                    }
                }
                String str5 = strL;
                if (str5.isEmpty()) {
                    b2.k();
                }
                if (str5.isEmpty() || b2.k() || !b2.c(new A(a3.f0a, str5, "logger", "", "tcp", 0))) {
                    return;
                }
                b2.n.get();
                b2.b.size();
                c0013g1.b();
                return;
            default:
                B b3 = this.b;
                A a4 = this.c;
                C0013g0 c0013g2 = this.d;
                if (b3.k()) {
                    return;
                }
                G g = b3.u;
                String str6 = a4.f0a;
                ArrayList arrayList2 = g.b;
                int size = arrayList2.size();
                int i4 = 0;
                while (true) {
                    if (i4 < size) {
                        int i5 = i4 + 1;
                        InetSocketAddress inetSocketAddress = (InetSocketAddress) arrayList2.get(i4);
                        if (!g.f.get() && !Thread.currentThread().isInterrupted()) {
                            DatagramSocket datagramSocket = null;
                            try {
                                try {
                                    int iNextInt = ThreadLocalRandom.current().nextInt(65536);
                                    byte[] bArrE = G.e(str6, iNextInt);
                                    C0014h c0014h2 = g.f9a;
                                    datagramSocket = c0014h2 == null ? new DatagramSocket((SocketAddress) null) : c0014h2.c();
                                    g.d.add(datagramSocket);
                                    if (g.f.get()) {
                                        g.d.remove(datagramSocket);
                                        datagramSocket.close();
                                    } else {
                                        c0013g0 = c0013g2;
                                        arrayList = arrayList2;
                                        try {
                                            try {
                                                datagramSocket.bind(new InetSocketAddress("0.0.0.0", 0));
                                                datagramSocket.connect(inetSocketAddress);
                                                datagramSocket.setSoTimeout(g.c);
                                                datagramSocket.send(new DatagramPacket(bArrE, bArrE.length));
                                                i = size;
                                                try {
                                                    long jNanoTime = System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(g.c);
                                                    int i6 = 0;
                                                    while (true) {
                                                        if (i6 < 4) {
                                                            int i7 = i6;
                                                            long millis = TimeUnit.NANOSECONDS.toMillis(jNanoTime - System.nanoTime());
                                                            if (millis > 0) {
                                                                b = b3;
                                                                try {
                                                                    datagramSocket.setSoTimeout((int) Math.max(1L, millis));
                                                                    byte[] bArr = new byte[4096];
                                                                    DatagramPacket datagramPacket = new DatagramPacket(bArr, 4096);
                                                                    datagramSocket.receive(datagramPacket);
                                                                    byte[] bArrCopyOf = Arrays.copyOf(bArr, datagramPacket.getLength());
                                                                    strA = G.a(bArrCopyOf, str6, iNextInt);
                                                                    if (strA.isEmpty()) {
                                                                        if (bArrCopyOf.length >= 12) {
                                                                            try {
                                                                                if (G.g(bArrCopyOf, 0) == iNextInt) {
                                                                                    g.e.accept("DNS PTR IP=" + str6 + " server=" + inetSocketAddress + " no usable name; rcode=" + (G.g(bArrCopyOf, 2) & 15));
                                                                                    break;
                                                                                }
                                                                            } catch (IOException e) {
                                                                                e = e;
                                                                                if (!g.f.get()) {
                                                                                    g.e.accept("DNS PTR IP=" + str6 + " server=" + inetSocketAddress + " error=" + e.getClass().getSimpleName() + ": " + e.getMessage());
                                                                                }
                                                                                if (datagramSocket != null) {
                                                                                }
                                                                                b3 = b;
                                                                                size = i;
                                                                                i4 = i5;
                                                                                c0013g2 = c0013g0;
                                                                                arrayList2 = arrayList;
                                                                            } catch (IllegalArgumentException e2) {
                                                                                e = e2;
                                                                                if (!g.f.get()) {
                                                                                    g.e.accept("DNS PTR IP=" + str6 + " server=" + inetSocketAddress + " error=" + e.getClass().getSimpleName() + ": " + e.getMessage());
                                                                                }
                                                                                if (datagramSocket != null) {
                                                                                }
                                                                                b3 = b;
                                                                                size = i;
                                                                                i4 = i5;
                                                                                c0013g2 = c0013g0;
                                                                                arrayList2 = arrayList;
                                                                            } catch (SecurityException e3) {
                                                                                e = e3;
                                                                                if (!g.f.get()) {
                                                                                    g.e.accept("DNS PTR IP=" + str6 + " server=" + inetSocketAddress + " error=" + e.getClass().getSimpleName() + ": " + e.getMessage());
                                                                                }
                                                                                if (datagramSocket != null) {
                                                                                }
                                                                                b3 = b;
                                                                                size = i;
                                                                                i4 = i5;
                                                                                c0013g2 = c0013g0;
                                                                                arrayList2 = arrayList;
                                                                            }
                                                                        }
                                                                        i6 = i7 + 1;
                                                                        b3 = b;
                                                                    } else {
                                                                        g.d.remove(datagramSocket);
                                                                        datagramSocket.close();
                                                                    }
                                                                } catch (IOException e4) {
                                                                    e = e4;
                                                                } catch (IllegalArgumentException e5) {
                                                                    e = e5;
                                                                } catch (SecurityException e6) {
                                                                    e = e6;
                                                                }
                                                                if (!g.f.get()) {
                                                                    g.e.accept("DNS PTR IP=" + str6 + " server=" + inetSocketAddress + " error=" + e.getClass().getSimpleName() + ": " + e.getMessage());
                                                                }
                                                                if (datagramSocket != null) {
                                                                }
                                                                b3 = b;
                                                                size = i;
                                                                i4 = i5;
                                                                c0013g2 = c0013g0;
                                                                arrayList2 = arrayList;
                                                            }
                                                            g.d.remove(datagramSocket);
                                                            datagramSocket.close();
                                                            b3 = b;
                                                            size = i;
                                                            i4 = i5;
                                                            c0013g2 = c0013g0;
                                                            arrayList2 = arrayList;
                                                        }
                                                        b = b3;
                                                        g.d.remove(datagramSocket);
                                                        datagramSocket.close();
                                                        b3 = b;
                                                        size = i;
                                                        i4 = i5;
                                                        c0013g2 = c0013g0;
                                                        arrayList2 = arrayList;
                                                    }
                                                } catch (IOException | IllegalArgumentException | SecurityException e7) {
                                                    e = e7;
                                                    b = b3;
                                                }
                                            } catch (IOException | IllegalArgumentException | SecurityException e8) {
                                                e = e8;
                                                b = b3;
                                                i = size;
                                            }
                                        } catch (IOException | IllegalArgumentException | SecurityException e9) {
                                            e = e9;
                                            b = b3;
                                            i = size;
                                        }
                                    }
                                    str = strA;
                                    if (b.k()) {
                                        return;
                                    }
                                    G.f(str);
                                    if (str.isEmpty()) {
                                        return;
                                    }
                                    str2 = a4.f0a;
                                    a2 = (A) b.k.get(str2);
                                    if (a2 == null) {
                                        str3 = "device";
                                    } else {
                                        str3 = a2.c;
                                    }
                                    if (b.c(new A(str2, G.f(str), str3, str, "dns", 0))) {
                                        b.n.get();
                                        b.b.size();
                                        c0013g0.a();
                                        return;
                                    }
                                    return;
                                } catch (Throwable th) {
                                    if (0 != 0) {
                                        g.d.remove(null);
                                        datagramSocket.close();
                                    }
                                    throw th;
                                }
                            } catch (IOException e10) {
                                e = e10;
                                c0013g0 = c0013g2;
                                arrayList = arrayList2;
                                i = size;
                                b = b3;
                            } catch (IllegalArgumentException e11) {
                                e = e11;
                                c0013g0 = c0013g2;
                                arrayList = arrayList2;
                                i = size;
                                b = b3;
                            } catch (SecurityException e12) {
                                e = e12;
                                c0013g0 = c0013g2;
                                arrayList = arrayList2;
                                i = size;
                                b = b3;
                            }
                        }
                    }
                    c0013g0 = c0013g2;
                    b = b3;
                    strA = "";
                    str = strA;
                    if (b.k()) {
                        return;
                    }
                    G.f(str);
                    if (str.isEmpty()) {
                        str2 = a4.f0a;
                        a2 = (A) b.k.get(str2);
                        if (a2 == null) {
                            str3 = "device";
                        } else {
                            str3 = a2.c;
                        }
                        if (b.c(new A(str2, G.f(str), str3, str, "dns", 0))) {
                            b.n.get();
                            b.b.size();
                            c0013g0.a();
                            return;
                        }
                        return;
                    }
                    return;
                }
        }
    }

    public /* synthetic */ RunnableC0045x(B b, C0013g0 c0013g0, A a2) {
        this.b = b;
        this.d = c0013g0;
        this.c = a2;
    }
}
