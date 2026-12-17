package a;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.net.DatagramSocket;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public final class G {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final C0014h f9a;
    public final ArrayList b;
    public final int c;
    public final Set d;
    public volatile Consumer e;
    public final AtomicBoolean f;

    public G(List list, C0014h c0014h) {
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            InetAddress inetAddress = (InetAddress) it.next();
            if ((inetAddress instanceof Inet4Address) && inetAddress.isSiteLocalAddress() && !inetAddress.isLoopbackAddress()) {
                InetSocketAddress inetSocketAddress = new InetSocketAddress(inetAddress, 53);
                if (!arrayList.contains(inetSocketAddress) && arrayList.size() < 3) {
                    arrayList.add(inetSocketAddress);
                }
            }
        }
        this.d = Collections.newSetFromMap(new ConcurrentHashMap());
        this.e = new E();
        this.f = new AtomicBoolean();
        this.b = new ArrayList(arrayList);
        this.c = 450;
        this.f9a = c0014h;
    }

    public static String a(byte[] bArr, String str, int i) {
        try {
            int iG = g(bArr, 2);
            if (bArr.length >= 12) {
                int i2 = 0;
                if (g(bArr, 0) == (i & 65535) && (32768 & iG) != 0 && (iG & 31247) == 0 && g(bArr, 4) == 1) {
                    String strD = d(str);
                    F fC = c(bArr, 12);
                    int i3 = fC.f7a;
                    if (((String) fC.b).equalsIgnoreCase(strD) && g(bArr, i3) == 12 && g(bArr, i3 + 2) == 1) {
                        int i4 = i3 + 4;
                        int iG2 = g(bArr, 6);
                        if (iG2 > 128) {
                            return "";
                        }
                        String str2 = "";
                        while (i2 < iG2) {
                            F fC2 = c(bArr, i4);
                            int i5 = fC2.f7a;
                            int iG3 = g(bArr, i5);
                            int iG4 = g(bArr, i5 + 2);
                            int iG5 = g(bArr, i5 + 8);
                            int i6 = i5 + 10;
                            int i7 = iG5 + i6;
                            if (i7 > bArr.length) {
                                return "";
                            }
                            if (iG3 == 12 && iG4 == 1 && ((String) fC2.b).equalsIgnoreCase(strD)) {
                                F fC3 = c(bArr, i6);
                                String str3 = (String) fC3.b;
                                if (fC3.f7a == i7 && !str3.isEmpty()) {
                                    if (!str2.isEmpty() && !str2.equalsIgnoreCase(str3)) {
                                        return "";
                                    }
                                    str2 = str3;
                                }
                                return "";
                            }
                            i2++;
                            i4 = i7;
                        }
                        return str2;
                    }
                }
            }
        } catch (IOException | IllegalArgumentException unused) {
        }
        return "";
    }

    public static F c(byte[] bArr, int i) throws IOException {
        StringBuilder sb = new StringBuilder();
        boolean[] zArr = new boolean[bArr.length];
        int i2 = -1;
        for (int i3 = 0; i3 < 128; i3++) {
            if (i < 0 || i >= bArr.length || zArr[i]) {
                throw new IOException("DNS name loop");
            }
            zArr[i] = true;
            int i4 = i + 1;
            int i5 = bArr[i];
            int i6 = i5 & 255;
            if (i6 == 0) {
                String string = sb.toString();
                if (i2 < 0) {
                    i2 = i4;
                }
                return new F(string, i2);
            }
            if ((i5 & 192) == 192) {
                if (i4 >= bArr.length) {
                    throw new IOException("Truncated DNS pointer");
                }
                if (i2 < 0) {
                    i2 = i + 2;
                }
                i = ((i5 & 63) << 8) | (bArr[i4] & 255);
            } else {
                if (i6 > 63 || i4 + i6 > bArr.length) {
                    throw new IOException("Invalid DNS label");
                }
                if (sb.length() > 0) {
                    sb.append('.');
                }
                int i7 = 0;
                while (i7 < i6) {
                    int i8 = i4 + 1;
                    char c = (char) (bArr[i4] & 255);
                    if ((c < 'a' || c > 'z') && ((c < 'A' || c > 'Z') && !((c >= '0' && c <= '9') || c == '-' || c == '_'))) {
                        throw new IOException("Invalid hostname");
                    }
                    sb.append(c);
                    i7++;
                    i4 = i8;
                }
                if (sb.length() > 253) {
                    throw new IOException("Hostname too long");
                }
                i = i4;
            }
        }
        throw new IOException("DNS name too deep");
    }

    public static String d(String str) {
        String[] strArrSplit = str.split("\\.", -1);
        if (strArrSplit.length != 4) {
            throw new IllegalArgumentException("IPv4 required");
        }
        for (String str2 : strArrSplit) {
            if (!str2.matches("[0-9]{1,3}") || Integer.parseInt(str2) > 255) {
                throw new IllegalArgumentException("IPv4 required");
            }
        }
        return String.valueOf(Integer.parseInt(strArrSplit[3])) + "." + Integer.parseInt(strArrSplit[2]) + "." + Integer.parseInt(strArrSplit[1]) + "." + Integer.parseInt(strArrSplit[0]) + ".in-addr.arpa";
    }

    public static byte[] e(String str, int i) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream);
        dataOutputStream.writeShort(i);
        dataOutputStream.writeShort(256);
        dataOutputStream.writeShort(1);
        dataOutputStream.writeShort(0);
        dataOutputStream.writeShort(0);
        dataOutputStream.writeShort(0);
        for (String str2 : d(str).split("\\.")) {
            byte[] bytes = str2.getBytes(StandardCharsets.US_ASCII);
            dataOutputStream.writeByte(bytes.length);
            dataOutputStream.write(bytes);
        }
        dataOutputStream.writeByte(0);
        dataOutputStream.writeShort(12);
        dataOutputStream.writeShort(1);
        return byteArrayOutputStream.toByteArray();
    }

    public static String f(String str) {
        String strSubstring = str.split("\\.", 2)[0];
        if (strSubstring.regionMatches(true, 0, "AP_", 0, 3)) {
            strSubstring = strSubstring.substring(3);
        }
        if (!strSubstring.matches("[0-9]{8,10}")) {
            return "";
        }
        try {
            long j = Long.parseLong(strSubstring);
            return (j <= 0 || j > 4294967295L) ? "" : Long.toString(j);
        } catch (NumberFormatException unused) {
            return "";
        }
    }

    public static int g(byte[] bArr, int i) throws IOException {
        if (i < 0 || i + 2 > bArr.length) {
            throw new IOException("Truncated DNS");
        }
        return (bArr[i + 1] & 255) | ((bArr[i] & 255) << 8);
    }

    public final void b() {
        this.f.set(true);
        Iterator it = this.d.iterator();
        while (it.hasNext()) {
            ((DatagramSocket) it.next()).close();
        }
    }
}
