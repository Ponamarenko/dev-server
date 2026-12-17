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
    public final /* synthetic */ int f89a = 1;
    public final /* synthetic */ D b;
    public final /* synthetic */ A c;
    public final /* synthetic */ B d;

    public /* synthetic */ RunnableC0045x(D d, A a2, B b) {
        this.b = d;
        this.c = a2;
        this.d = b;
    }

    /* JADX WARN: Code duplicated, block: B:102:0x018f A[Catch: all -> 0x0060, TRY_LEAVE, TryCatch #1 {all -> 0x0060, blocks: (B:16:0x0047, B:18:0x0059, B:29:0x0076, B:32:0x008c, B:36:0x0095, B:37:0x0098, B:39:0x00b6, B:43:0x00c4, B:48:0x00db, B:52:0x010c, B:56:0x0112, B:58:0x0118, B:100:0x0187, B:102:0x018f, B:28:0x0071), top: B:141:0x0047 }] */
    /* JADX WARN: Code duplicated, block: B:112:0x01dc  */
    /* JADX WARN: Code duplicated, block: B:114:0x01e5  */
    /* JADX WARN: Code duplicated, block: B:116:0x01f1  */
    /* JADX WARN: Code duplicated, block: B:118:0x01f5  */
    /* JADX WARN: Code duplicated, block: B:121:0x020a  */
    /* JADX WARN: Code duplicated, block: B:161:0x0146 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:167:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:168:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:170:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Instruction removed from duplicated block: B:102:0x018f, please report this as an issue */
    /* JADX WARN: Unreachable blocks removed: 1, instructions: 1 */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 3 */
    @Override // java.lang.Runnable
    public final void run() {
        String strL;
        B b;
        D d;
        String strA;
        String str;
        String str2;
        A a2;
        String str3;
        ArrayList arrayList;
        int i;
        switch (this.f89a) {
            case 0:
                D d2 = this.b;
                B b2 = this.d;
                A a3 = this.c;
                d2.getClass();
                String str4 = a3.f0a;
                C c = d2.f4a;
                int i2 = d2.e;
                int i3 = d2.i;
                long j = d2.q;
                Set set = d2.l;
                C0049z c0049z = new C0049z(d2);
                if (!c0049z.getAsBoolean()) {
                    try {
                        strL = AbstractC0028o.l(c.g(), str4, i2, i3, 5500, j, set, c0049z);
                    } catch (IOException | SecurityException unused) {
                        strL = "";
                    }
                    break;
                } else {
                    strL = "";
                }
                String str5 = strL;
                if (str5.isEmpty()) {
                    d2.m();
                }
                if (str5.isEmpty() || d2.m() || !d2.e(new A(a3.f0a, str5, "logger", "", "tcp", 0))) {
                    return;
                }
                b2.b(d2.n.get(), d2.b.size());
                return;
            default:
                D d3 = this.b;
                A a4 = this.c;
                B b3 = this.d;
                if (d3.m()) {
                    return;
                }
                K k = d3.u;
                String str6 = a4.f0a;
                ArrayList arrayList2 = k.b;
                int size = arrayList2.size();
                int i4 = 0;
                while (true) {
                    if (i4 < size) {
                        int i5 = i4 + 1;
                        InetSocketAddress inetSocketAddress = (InetSocketAddress) arrayList2.get(i4);
                        if (!k.f.get() && !Thread.currentThread().isInterrupted()) {
                            DatagramSocket datagramSocket = null;
                            try {
                                try {
                                    int iNextInt = ThreadLocalRandom.current().nextInt(65536);
                                    byte[] bArrE = K.e(str6, iNextInt);
                                    C c2 = k.f16a;
                                    datagramSocket = c2 == null ? new DatagramSocket((SocketAddress) null) : c2.k();
                                    k.d.add(datagramSocket);
                                    if (k.f.get()) {
                                        k.d.remove(datagramSocket);
                                        datagramSocket.close();
                                    } else {
                                        b = b3;
                                        arrayList = arrayList2;
                                        try {
                                            try {
                                                datagramSocket.bind(new InetSocketAddress("0.0.0.0", 0));
                                                datagramSocket.connect(inetSocketAddress);
                                                datagramSocket.setSoTimeout(k.c);
                                                datagramSocket.send(new DatagramPacket(bArrE, bArrE.length));
                                                i = size;
                                                try {
                                                    long jNanoTime = System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(k.c);
                                                    int i6 = 0;
                                                    while (true) {
                                                        if (i6 < 4) {
                                                            int i7 = i6;
                                                            long millis = TimeUnit.NANOSECONDS.toMillis(jNanoTime - System.nanoTime());
                                                            if (millis > 0) {
                                                                d = d3;
                                                                try {
                                                                    datagramSocket.setSoTimeout((int) Math.max(1L, millis));
                                                                    byte[] bArr = new byte[4096];
                                                                    DatagramPacket datagramPacket = new DatagramPacket(bArr, 4096);
                                                                    datagramSocket.receive(datagramPacket);
                                                                    byte[] bArrCopyOf = Arrays.copyOf(bArr, datagramPacket.getLength());
                                                                    strA = K.a(bArrCopyOf, str6, iNextInt);
                                                                    if (strA.isEmpty()) {
                                                                        if (bArrCopyOf.length >= 12) {
                                                                            try {
                                                                                if (K.g(bArrCopyOf, 0) == iNextInt) {
                                                                                    k.e.accept("DNS PTR IP=" + str6 + " server=" + inetSocketAddress + " no usable name; rcode=" + (K.g(bArrCopyOf, 2) & 15));
                                                                                    break;
                                                                                }
                                                                            } catch (IOException e) {
                                                                                e = e;
                                                                                if (!k.f.get()) {
                                                                                    k.e.accept("DNS PTR IP=" + str6 + " server=" + inetSocketAddress + " error=" + e.getClass().getSimpleName() + ": " + e.getMessage());
                                                                                }
                                                                                if (datagramSocket != null) {
                                                                                }
                                                                                d3 = d;
                                                                                size = i;
                                                                                i4 = i5;
                                                                                b3 = b;
                                                                                arrayList2 = arrayList;
                                                                            } catch (IllegalArgumentException e2) {
                                                                                e = e2;
                                                                                if (!k.f.get()) {
                                                                                    k.e.accept("DNS PTR IP=" + str6 + " server=" + inetSocketAddress + " error=" + e.getClass().getSimpleName() + ": " + e.getMessage());
                                                                                }
                                                                                if (datagramSocket != null) {
                                                                                }
                                                                                d3 = d;
                                                                                size = i;
                                                                                i4 = i5;
                                                                                b3 = b;
                                                                                arrayList2 = arrayList;
                                                                            } catch (SecurityException e3) {
                                                                                e = e3;
                                                                                if (!k.f.get()) {
                                                                                    k.e.accept("DNS PTR IP=" + str6 + " server=" + inetSocketAddress + " error=" + e.getClass().getSimpleName() + ": " + e.getMessage());
                                                                                }
                                                                                if (datagramSocket != null) {
                                                                                }
                                                                                d3 = d;
                                                                                size = i;
                                                                                i4 = i5;
                                                                                b3 = b;
                                                                                arrayList2 = arrayList;
                                                                            }
                                                                        }
                                                                        i6 = i7 + 1;
                                                                        d3 = d;
                                                                    } else {
                                                                        k.d.remove(datagramSocket);
                                                                        datagramSocket.close();
                                                                    }
                                                                } catch (IOException e4) {
                                                                    e = e4;
                                                                } catch (IllegalArgumentException e5) {
                                                                    e = e5;
                                                                } catch (SecurityException e6) {
                                                                    e = e6;
                                                                }
                                                                if (!k.f.get()) {
                                                                    k.e.accept("DNS PTR IP=" + str6 + " server=" + inetSocketAddress + " error=" + e.getClass().getSimpleName() + ": " + e.getMessage());
                                                                }
                                                                if (datagramSocket != null) {
                                                                }
                                                                d3 = d;
                                                                size = i;
                                                                i4 = i5;
                                                                b3 = b;
                                                                arrayList2 = arrayList;
                                                            }
                                                            k.d.remove(datagramSocket);
                                                            datagramSocket.close();
                                                            d3 = d;
                                                            size = i;
                                                            i4 = i5;
                                                            b3 = b;
                                                            arrayList2 = arrayList;
                                                        }
                                                        d = d3;
                                                        k.d.remove(datagramSocket);
                                                        datagramSocket.close();
                                                        d3 = d;
                                                        size = i;
                                                        i4 = i5;
                                                        b3 = b;
                                                        arrayList2 = arrayList;
                                                    }
                                                } catch (IOException | IllegalArgumentException | SecurityException e7) {
                                                    e = e7;
                                                    d = d3;
                                                }
                                            } catch (IOException | IllegalArgumentException | SecurityException e8) {
                                                e = e8;
                                                d = d3;
                                                i = size;
                                            }
                                        } catch (IOException | IllegalArgumentException | SecurityException e9) {
                                            e = e9;
                                            d = d3;
                                            i = size;
                                        }
                                    }
                                    str = strA;
                                    if (d.m()) {
                                        return;
                                    }
                                    K.f(str);
                                    if (str.isEmpty()) {
                                        return;
                                    }
                                    str2 = a4.f0a;
                                    a2 = (A) d.k.get(str2);
                                    if (a2 == null) {
                                        str3 = "device";
                                    } else {
                                        str3 = a2.c;
                                    }
                                    if (d.e(new A(str2, K.f(str), str3, str, "dns", 0))) {
                                        d.n.get();
                                        d.b.size();
                                        b.a();
                                        return;
                                    }
                                    return;
                                } catch (Throwable th) {
                                    if (0 != 0) {
                                        k.d.remove(null);
                                        datagramSocket.close();
                                    }
                                    throw th;
                                }
                            } catch (IOException e10) {
                                e = e10;
                                b = b3;
                                arrayList = arrayList2;
                                i = size;
                                d = d3;
                            } catch (IllegalArgumentException e11) {
                                e = e11;
                                b = b3;
                                arrayList = arrayList2;
                                i = size;
                                d = d3;
                            } catch (SecurityException e12) {
                                e = e12;
                                b = b3;
                                arrayList = arrayList2;
                                i = size;
                                d = d3;
                            }
                        }
                    }
                    b = b3;
                    d = d3;
                    strA = "";
                    str = strA;
                    if (d.m()) {
                        return;
                    }
                    K.f(str);
                    if (str.isEmpty()) {
                        str2 = a4.f0a;
                        a2 = (A) d.k.get(str2);
                        if (a2 == null) {
                            str3 = "device";
                        } else {
                            str3 = a2.c;
                        }
                        if (d.e(new A(str2, K.f(str), str3, str, "dns", 0))) {
                            d.n.get();
                            d.b.size();
                            b.a();
                            return;
                        }
                        return;
                    }
                    return;
                }
        }
    }

    public /* synthetic */ RunnableC0045x(D d, B b, A a2) {
        this.b = d;
        this.d = b;
        this.c = a2;
    }
}
